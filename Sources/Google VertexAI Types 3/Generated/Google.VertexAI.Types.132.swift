import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListReasoningEnginesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("reasoningEngines")
        public var reasoningEngines: [Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngine]?

        public init(nextPageToken: String? = nil, reasoningEngines: [Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngine]? = nil) {
            self.nextPageToken = nextPageToken
            self.reasoningEngines = reasoningEngines
        }
    }
}
