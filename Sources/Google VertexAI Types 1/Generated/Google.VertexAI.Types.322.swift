import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AssessmentDetectorFinding: Hashable, Sendable, JSON.Coded {
        @Named("detectorId")
        public var detectorId: String?
        @Named("displayName")
        public var displayName: String?
        public var explanation: String?
        public var probability: Google.ProtocolBuffers.Floating?
        public var recommendations: [String]?
        public var severity: Google.VertexAI.GoogleCloudAiplatformV1AssessmentDetectorFinding.Severity?

        public init(
            detectorId: String? = nil,
            displayName: String? = nil,
            explanation: String? = nil,
            probability: Google.ProtocolBuffers.Floating? = nil,
            recommendations: [String]? = nil,
            severity: Google.VertexAI.GoogleCloudAiplatformV1AssessmentDetectorFinding.Severity? = nil
        ) {
            self.detectorId = detectorId
            self.displayName = displayName
            self.explanation = explanation
            self.probability = probability
            self.recommendations = recommendations
            self.severity = severity
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AssessmentDetectorFinding.Severity {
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

extension Google.VertexAI.GoogleCloudAiplatformV1AssessmentDetectorFinding {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case severityUnspecified
        case severityLow
        case severityMedium
        case severityHigh
        case severityCritical
        case other(String)
    }
}
