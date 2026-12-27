import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AugmentPromptRequestModel: Hashable, Sendable, JSON.Coded {
        public var model: String?
        @Named("modelVersion")
        public var modelVersion: String?

        public init(model: String? = nil, modelVersion: String? = nil) {
            self.model = model
            self.modelVersion = modelVersion
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CorroborateContentRequestParameters: Hashable, Sendable, JSON.Coded {
        @Named("citationThreshold")
        public var citationThreshold: Double?

        public init(citationThreshold: Double? = nil) {
            self.citationThreshold = citationThreshold
        }
    }
}
