package com.example.gatling;

import java.util.Iterator;
import java.util.Map;
import java.util.UUID;

import io.gatling.javaapi.core.*;
import io.gatling.javaapi.http.*;

import static io.gatling.javaapi.core.CoreDsl.*;
import static io.gatling.javaapi.http.HttpDsl.*;

public class ProductFormSimulation extends Simulation {

    private static final String[][] PRODUCT_DATA = {
            {"Lipstick", "Red lipstick", "15.0", "Lips"},
            {"Foundation", "Liquid foundation", "25.0", "Face"},
            {"Mascara", "Volumizing mascara", "12.0", "Eyes"},
            {"Eyeliner", "Liquid eyeliner", "10.0", "Eyes"},
            {"Blush", "Powder blush", "18.0", "Face"}
    };

    HttpProtocolBuilder httpProtocol = http
            .baseUrl("http://localhost:8080/SpringMvcHelloWorld")
            .acceptHeader("application/json");

    Iterator<Map<String, Object>> productFeeder = new Iterator<>() {
        private int index = 0;
        @Override
        public boolean hasNext() { return true; }
        @Override
        public Map<String, Object> next() {
            String[] row = PRODUCT_DATA[index % PRODUCT_DATA.length];
            index++;
            return Map.of(
                    "name", row[0],
                    "description", row[1],
                    "price", row[2],
                    "category", row[3],
                    "uniqueId", UUID.randomUUID().toString()
            );
        }
    };

    ScenarioBuilder registerProductScenario = scenario("Register Product")
            .feed(productFeeder)
            .exec(
                    http("Register User")
                            .post("/user/api/register")
                            .header("Content-Type", "application/json")
                            .body(StringBody("{ \"email\": \"user_#{uniqueId}@test.com\", \"password\": \"testpass\", \"username\": \"User #{uniqueId}\" }"))
                            .check(status().in(200, 302))
            )
            .exec(
                    http("Login to Get JWT")
                            .post("/user/api/login")
                            .header("Content-Type", "application/json")
                            .body(StringBody("{ \"email\": \"user_#{uniqueId}@test.com\", \"password\": \"testpass\" }"))
                            .check(status().is(200))
                            .check(jsonPath("$.token").saveAs("jwtToken"))
            )
            .exec(
                    http("Add Product")
                            .post("/api/product/add")
                            .header("Authorization", "Bearer #{jwtToken}")
                            .formParam("name", "#{name}")
                            .formParam("description", "#{description}")
                            .formParam("price", "#{price}")
                            .formParam("category", "#{category}")
                            .check(status().is(200))
                            .check(jsonPath("$.status").is("success"))
            );

    {
        setUp(
                registerProductScenario.injectOpen(
                        rampUsers(10).during(10)
                )
        ).protocols(httpProtocol)
         .assertions(
                 global().responseTime().max().lt(5000),
                 global().successfulRequests().percent().gt(95.0)
         );
    }
}
