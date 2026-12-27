import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ParallelAISearchConfig: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String?
        @Named("customConfig")
        public var customConfig: [String: JSON]?

        public init(apiKey: String? = nil, customConfig: [String: JSON]? = nil) {
            self.apiKey = apiKey
            self.customConfig = customConfig
        }
    }
}
