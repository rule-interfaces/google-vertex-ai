import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SearchAgentsResponse: Hashable, Sendable, JSON.Coded {
        public var agents: [Google.VertexAI.GoogleCloudAiplatformV1Agent]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(agents: [Google.VertexAI.GoogleCloudAiplatformV1Agent]? = nil, nextPageToken: String? = nil) {
            self.agents = agents
            self.nextPageToken = nextPageToken
        }
    }
}
