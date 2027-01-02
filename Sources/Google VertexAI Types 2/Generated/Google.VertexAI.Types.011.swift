import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListAgentAnomalyDetectionScopesResponse: Hashable, Sendable, JSON.Coded {
        @Named("agentAnomalyDetectionScopes")
        public var agentAnomalyDetectionScopes: [Google.VertexAI.GoogleCloudAiplatformV1AgentAnomalyDetectionScope]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(agentAnomalyDetectionScopes: [Google.VertexAI.GoogleCloudAiplatformV1AgentAnomalyDetectionScope]? = nil, nextPageToken: String? = nil) {
            self.agentAnomalyDetectionScopes = agentAnomalyDetectionScopes
            self.nextPageToken = nextPageToken
        }
    }
}
