public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DetectContentResponseC2paResult: Hashable, Sendable, JSON.Coded {
        public var manifest: Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResultManifest?
        public var outcome: Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResult.Outcome?

        public init(
            manifest: Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResultManifest? = nil,
            outcome: Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResult.Outcome? = nil
        ) {
            self.manifest = manifest
            self.outcome = outcome
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResult.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OUTCOME_UNSPECIFIED": .outcomeUnspecified
            case "VALID_MANIFEST": .validManifest
            case "NOT_DETECTED": .notDetected
            case "INVALID_MANIFEST": .invalidManifest
            case "UNSUPPORTED_FORMAT": .unsupportedFormat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .outcomeUnspecified: "OUTCOME_UNSPECIFIED"
        case .validManifest: "VALID_MANIFEST"
        case .notDetected: "NOT_DETECTED"
        case .invalidManifest: "INVALID_MANIFEST"
        case .unsupportedFormat: "UNSUPPORTED_FORMAT"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResult {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case outcomeUnspecified
        case validManifest
        case notDetected
        case invalidManifest
        case unsupportedFormat
        case other(String)
    }
}
