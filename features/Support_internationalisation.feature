Feature: Water
    As a coffee lover
    I have to handle the water tank
    So I can have coffee when I need it

  Background:
    Given the coffee machine is started
    And I handle everything except the water tank

  Scenario: Full grounds does not block coffee (1)
    Given the coffee machine is started
    And I handle everything except the grounds
    When I take "50" coffees
    Then message "Empty grounds" should be displayed
    And coffee should be served

  Scenario: Message "Fill water tank" is displayed after 50 coffees are taken (2)
    When I take "50" coffees
    Then message "Fill tank" should be displayed

  Scenario: It is possible to take 10 coffees after the message "Fill water tank" is displayed (2)
    Given I take "60" coffees
    Then coffee should be served
    When I take a coffee
    Then coffee should not be served

  Scenario: When the water tank is filled, the message disappears (2)
    Given I take "55" coffees
    When I fill the water tank
    Then message "Ready" should be displayed
