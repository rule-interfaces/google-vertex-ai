import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagFileParsingConfigLlmParser: Hashable, Sendable, JSON.Coded {
        @Named("customParsingPrompt")
        public var customParsingPrompt: String?
        @Named("maxParsingRequestsPerMin")
        public var maxParsingRequestsPerMin: Int32?
        @Named("modelName")
        public var modelName: String?

        public init(customParsingPrompt: String? = nil, maxParsingRequestsPerMin: Int32? = nil, modelName: String? = nil) {
            self.customParsingPrompt = customParsingPrompt
            self.maxParsingRequestsPerMin = maxParsingRequestsPerMin
            self.modelName = modelName
        }
    }
}
