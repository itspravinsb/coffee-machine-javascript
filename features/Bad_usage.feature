Feature: Bad usage
    As a lazy coffee user
    I can ignore the message displayed by the machine
    So I can have coffee and let other people have to clean after me

  Scenario: Message "Fill beans" is displayed after 38 coffees are taken (1)
    When I take "38" coffees
    Then message "Fill beans" should be displayed

  Scenario: It is possible to take 40 coffees before there is really no more beans (1)
    Given I take "40" coffees
    Then coffee should be served
    When I take a coffee
    Then coffee should not be served
    And message "Fill beans" should be displayed

  Scenario: After adding beans, the message "Fill beans" disappears (1)
    Given I take "40" coffees
    When I fill the beans tank
    Then message "Ready" should be displayed

  Scenario: Message "Empty grounds" is displayed after 30 coffees are taken (1)
    When I take "30" coffees
    Then message "Empty grounds" should be displayed

  Scenario: When the grounds are emptied, message is removed (1)
    Given I take "30" coffees
    When I empty the coffee grounds
    Then message "Ready" should be displayed

  Scenario: Full grounds does not block coffee (1)
    Given the coffee machine is started
    And I handle everything except the grounds
    When I take "50" coffees
    Then message "Empty grounds" should be displayed
    And coffee should be served with Water
