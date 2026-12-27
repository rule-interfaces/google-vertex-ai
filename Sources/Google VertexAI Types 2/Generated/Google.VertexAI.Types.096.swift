import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("agentAggregates")
        public var agentAggregates: [Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponseAgentAggregate]?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var summary: Google.VertexAI.GoogleCloudAiplatformV1ListAnalyzedSessionsResponseViewSummary?

        public init(
            agentAggregates: [Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponseAgentAggregate]? = nil,
            nextPageToken: String? = nil,
            summary: Google.VertexAI.GoogleCloudAiplatformV1ListAnalyzedSessionsResponseViewSummary? = nil
        ) {
            self.agentAggregates = agentAggregates
            self.nextPageToken = nextPageToken
            self.summary = summary
        }
    }
}
