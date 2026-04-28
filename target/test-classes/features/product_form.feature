Feature: Product Registration Form Workflow
  As a store manager
  I want to add new products via the API
  So that they appear in the catalog

  Background:
    Given the product API is available

  Scenario: Successfully add a product
    When I fill in the product form with the following data:
      | name     | description     | price | category |
      | Lipstick | Matte Red Lips  | 25.0  | Lips     |
    Then the product should be added successfully
    And the response should contain the product name "Lipstick"
