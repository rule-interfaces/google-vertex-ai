import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ApiAuthApiKeyConfig: Hashable, Sendable, JSON.Coded {
        @Named("apiKeySecretVersion")
        public var apiKeySecretVersion: String?
        @Named("apiKeyString")
        public var apiKeyString: String?

        public init(apiKeySecretVersion: String? = nil, apiKeyString: String? = nil) {
            self.apiKeySecretVersion = apiKeySecretVersion
            self.apiKeyString = apiKeyString
        }
    }
}
