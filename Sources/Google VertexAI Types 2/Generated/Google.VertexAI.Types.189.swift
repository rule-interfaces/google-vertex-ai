import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ToolParallelAiSearch: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String?
        @Named("customConfigs")
        public var customConfigs: [String: JSON]?
        @Named("enableDataRetention")
        public var enableDataRetention: Bool?
        @Named("enableZeroDataRetention")
        public var enableZeroDataRetention: Bool?

        public init(apiKey: String? = nil, customConfigs: [String: JSON]? = nil, enableDataRetention: Bool? = nil, enableZeroDataRetention: Bool? = nil) {
            self.apiKey = apiKey
            self.customConfigs = customConfigs
            self.enableDataRetention = enableDataRetention
            self.enableZeroDataRetention = enableZeroDataRetention
        }
    }
}
