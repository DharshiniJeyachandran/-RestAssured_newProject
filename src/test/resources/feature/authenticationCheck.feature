Feature: Validate authentication login
@valid
Background:
  Given the user accesses the authentiation endpoint "/api/auth/login"
Scenario Outline:
  Successfully authenticate with valid credentials
  When the user enters login credentials:
  |username | <username>|
  |username | <password>|
Then the authentication response should be 200

Examples:
  |username| password|
  |admin   | password|

@invalid
Scenario Outline:Validate login with invalid credentials
  When the user enters login credentials:
    |username | <username>|
    |username | <password>|
  Then the authentication response should be 401

Examples:
  |username| password | expected error|
  |admin   |admin123  |Invalid credentials|