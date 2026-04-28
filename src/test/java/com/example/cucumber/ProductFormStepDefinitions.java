package com.example.cucumber;

import com.fasterxml.jackson.databind.ObjectMapper;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.Before;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.Map;
import java.util.UUID;
import java.util.stream.Collectors;

import static org.junit.jupiter.api.Assertions.*;

public class ProductFormStepDefinitions {

    private static final String BASE_URL = "http://localhost:8080/SpringMvcHelloWorld";
    private final String TEST_EMAIL = "testuser_" + UUID.randomUUID() + "@example.com";
    private static final String TEST_PASSWORD = "testpass123";

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper();

    private String jwtToken;
    private HttpResponse<String> lastResponse;
    private Map<String, Object> lastResponseBody;

    @Before
    public void setUp() throws IOException, InterruptedException {
        if (jwtToken != null) return;

        // Register
        String registerPayload = objectMapper.writeValueAsString(
            Map.of("email", TEST_EMAIL, "password", TEST_PASSWORD, "username", "Cucumber User")
        );
        HttpRequest registerRequest = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/user/api/register"))
                .header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(registerPayload))
                .build();
        httpClient.send(registerRequest, HttpResponse.BodyHandlers.ofString());

        // Login
        String loginPayload = objectMapper.writeValueAsString(
            Map.of("email", TEST_EMAIL, "password", TEST_PASSWORD)
        );
        HttpRequest loginRequest = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/user/api/login"))
                .header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(loginPayload))
                .build();
        HttpResponse<String> loginResponse = httpClient.send(loginRequest, HttpResponse.BodyHandlers.ofString());

        Map<String, Object> loginBody = objectMapper.readValue(loginResponse.body(),
                objectMapper.getTypeFactory().constructMapType(Map.class, String.class, Object.class));
        jwtToken = (String) loginBody.get("token");
        assertNotNull(jwtToken, "Failed to obtain JWT token.");
    }

    @Given("the product API is available")
    public void theProductApiIsAvailable() {
        assertNotNull(jwtToken, "JWT token should be available after setup");
    }

    @When("I fill in the product form with the following data:")
    public void iFillInTheProductFormWithTheFollowingData(DataTable dataTable) throws IOException, InterruptedException {
        Map<String, String> formData = dataTable.asMaps().get(0);

        String formBody = formData.entrySet().stream()
            .map(e -> URLEncoder.encode(e.getKey(), StandardCharsets.UTF_8) + "=" + URLEncoder.encode(e.getValue() != null ? e.getValue() : "", StandardCharsets.UTF_8))
            .collect(Collectors.joining("&"));

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/product/add"))
                .header("Content-Type", "application/x-www-form-urlencoded")
                .header("Authorization", "Bearer " + jwtToken)
                .POST(HttpRequest.BodyPublishers.ofString(formBody))
                .build();

        lastResponse = httpClient.send(request, HttpResponse.BodyHandlers.ofString());

        lastResponseBody = objectMapper.readValue(lastResponse.body(),
                objectMapper.getTypeFactory().constructMapType(Map.class, String.class, Object.class));
    }

    @Then("the product should be added successfully")
    public void theProductShouldBeAddedSuccessfully() {
        assertEquals(200, lastResponse.statusCode(), "Expected HTTP 200 OK");
        assertEquals("success", lastResponseBody.get("status"));
    }

    @And("the response should contain the product name {string}")
    public void theResponseShouldContainTheProductName(String expectedName) {
        @SuppressWarnings("unchecked")
        Map<String, Object> product = (Map<String, Object>) lastResponseBody.get("product");
        assertNotNull(product);
        assertEquals(expectedName, product.get("name"));
    }
}
