import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListOnlineEvaluatorsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("onlineEvaluators")
        public var onlineEvaluators: [Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluator]?
        public var unreachable: [String]?

        public init(nextPageToken: String? = nil, onlineEvaluators: [Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluator]? = nil, unreachable: [String]? = nil) {
            self.nextPageToken = nextPageToken
            self.onlineEvaluators = onlineEvaluators
            self.unreachable = unreachable
        }
    }
}
