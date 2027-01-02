import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AnalyzedSessionSeveritySummary: Hashable, Sendable, JSON.Coded {
        @Named("detectorDisplayNames")
        public var detectorDisplayNames: [String: String]?
        @Named("detectorIds")
        public var detectorIds: [String]?
        @Named("sessionsCount")
        public var sessionsCount: Int32?
        @Named("severityLevel")
        public var severityLevel: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSessionSeveritySummary.SeverityLevel?

        public init(
            detectorDisplayNames: [String: String]? = nil,
            detectorIds: [String]? = nil,
            sessionsCount: Int32? = nil,
            severityLevel: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSessionSeveritySummary.SeverityLevel? = nil
        ) {
            self.detectorDisplayNames = detectorDisplayNames
            self.detectorIds = detectorIds
            self.sessionsCount = sessionsCount
            self.severityLevel = severityLevel
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSessionSeveritySummary.SeverityLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SEVERITY_UNSPECIFIED": .severityUnspecified
            case "SEVERITY_LOW": .severityLow
            case "SEVERITY_MEDIUM": .severityMedium
            case "SEVERITY_HIGH": .severityHigh
            case "SEVERITY_CRITICAL": .severityCritical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .severityUnspecified: "SEVERITY_UNSPECIFIED"
        case .severityLow: "SEVERITY_LOW"
        case .severityMedium: "SEVERITY_MEDIUM"
        case .severityHigh: "SEVERITY_HIGH"
        case .severityCritical: "SEVERITY_CRITICAL"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSessionSeveritySummary {
    public enum SeverityLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case severityUnspecified
        case severityLow
        case severityMedium
        case severityHigh
        case severityCritical
        case other(String)
    }
}
