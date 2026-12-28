import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListMonitoredAgentsResponse: Hashable, Sendable, JSON.Coded {
        @Named("monitoredAgents")
        public var monitoredAgents: [Google.VertexAI.GoogleCloudAiplatformV1MonitoredAgent]?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("totalSize")
        public var totalSize: Int32?

        public init(monitoredAgents: [Google.VertexAI.GoogleCloudAiplatformV1MonitoredAgent]? = nil, nextPageToken: String? = nil, totalSize: Int32? = nil) {
            self.monitoredAgents = monitoredAgents
            self.nextPageToken = nextPageToken
            self.totalSize = totalSize
        }
    }
}
