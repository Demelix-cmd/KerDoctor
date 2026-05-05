const String apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'https://kerdoctor-production-83d3.up.railway.app/api/v1',
);

const bool useMockApi = bool.fromEnvironment('USE_MOCK_API');
