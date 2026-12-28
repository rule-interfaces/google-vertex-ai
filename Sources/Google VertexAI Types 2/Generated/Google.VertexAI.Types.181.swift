import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ApiAuth: Hashable, Sendable, JSON.Coded {
        @Named("apiKeyConfig")
        public var apiKeyConfig: Google.VertexAI.GoogleCloudAiplatformV1ApiAuthApiKeyConfig?

        public init(apiKeyConfig: Google.VertexAI.GoogleCloudAiplatformV1ApiAuthApiKeyConfig? = nil) {
            self.apiKeyConfig = apiKeyConfig
        }
    }
}
