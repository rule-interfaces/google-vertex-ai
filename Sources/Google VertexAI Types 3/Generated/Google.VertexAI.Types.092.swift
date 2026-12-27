import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SearchModelDeploymentMonitoringStatsAnomaliesResponse: Hashable, Sendable, JSON.Coded {
        @Named("monitoringStats")
        public var monitoringStats: [Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringStatsAnomalies]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(monitoringStats: [Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringStatsAnomalies]? = nil, nextPageToken: String? = nil) {
            self.monitoringStats = monitoringStats
            self.nextPageToken = nextPageToken
        }
    }
}
