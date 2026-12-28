import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ToolExaAiSearch: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String?
        @Named("customConfigs")
        public var customConfigs: [String: JSON]?

        public init(apiKey: String? = nil, customConfigs: [String: JSON]? = nil) {
            self.apiKey = apiKey
            self.customConfigs = customConfigs
        }
    }
}
