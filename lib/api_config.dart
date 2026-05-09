const String apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://192.168.1.13:8001/api/v1',
);

const bool useMockApi = bool.fromEnvironment('USE_MOCK_API');
