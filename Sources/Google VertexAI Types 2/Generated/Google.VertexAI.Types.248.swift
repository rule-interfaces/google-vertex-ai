import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListAnalyzedSessionsResponseViewSummary: Hashable, Sendable, JSON.Coded {
        @Named("anomalousAgentsCount")
        public var anomalousAgentsCount: Int32?
        @Named("anomalousSessionsCount")
        public var anomalousSessionsCount: Int32?
        @Named("llmScannedSessionsCount")
        public var llmScannedSessionsCount: Int32?
        public var severities: [String: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSessionSeveritySummary]?
        @Named("totalSessionsCount")
        public var totalSessionsCount: Int32?

        public init(
            anomalousAgentsCount: Int32? = nil,
            anomalousSessionsCount: Int32? = nil,
            llmScannedSessionsCount: Int32? = nil,
            severities: [String: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSessionSeveritySummary]? = nil,
            totalSessionsCount: Int32? = nil
        ) {
            self.anomalousAgentsCount = anomalousAgentsCount
            self.anomalousSessionsCount = anomalousSessionsCount
            self.llmScannedSessionsCount = llmScannedSessionsCount
            self.severities = severities
            self.totalSessionsCount = totalSessionsCount
        }
    }
}
