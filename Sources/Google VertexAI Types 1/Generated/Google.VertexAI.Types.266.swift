import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SafetyRating: Hashable, Sendable, JSON.Coded {
        public var blocked: Bool?
        public var category: Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.Category?
        @Named("overwrittenThreshold")
        public var overwrittenThreshold: Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.OverwrittenThreshold?
        public var probability: Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.Probability?
        @Named("probabilityScore")
        public var probabilityScore: Google.ProtocolBuffers.Floating?
        public var severity: Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.Severity?
        @Named("severityScore")
        public var severityScore: Google.ProtocolBuffers.Floating?

        public init(
            blocked: Bool? = nil,
            category: Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.Category? = nil,
            overwrittenThreshold: Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.OverwrittenThreshold? = nil,
            probability: Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.Probability? = nil,
            probabilityScore: Google.ProtocolBuffers.Floating? = nil,
            severity: Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.Severity? = nil,
            severityScore: Google.ProtocolBuffers.Floating? = nil
        ) {
            self.blocked = blocked
            self.category = category
            self.overwrittenThreshold = overwrittenThreshold
            self.probability = probability
            self.probabilityScore = probabilityScore
            self.severity = severity
            self.severityScore = severityScore
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HARM_CATEGORY_UNSPECIFIED": .harmCategoryUnspecified
            case "HARM_CATEGORY_HATE_SPEECH": .harmCategoryHateSpeech
            case "HARM_CATEGORY_DANGEROUS_CONTENT": .harmCategoryDangerousContent
            case "HARM_CATEGORY_HARASSMENT": .harmCategoryHarassment
            case "HARM_CATEGORY_SEXUALLY_EXPLICIT": .harmCategorySexuallyExplicit
            case "HARM_CATEGORY_CIVIC_INTEGRITY": .harmCategoryCivicIntegrity
            case "HARM_CATEGORY_IMAGE_HATE": .harmCategoryImageHate
            case "HARM_CATEGORY_IMAGE_DANGEROUS_CONTENT": .harmCategoryImageDangerousContent
            case "HARM_CATEGORY_IMAGE_HARASSMENT": .harmCategoryImageHarassment
            case "HARM_CATEGORY_IMAGE_SEXUALLY_EXPLICIT": .harmCategoryImageSexuallyExplicit
            case "HARM_CATEGORY_JAILBREAK": .harmCategoryJailbreak
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .harmCategoryUnspecified: "HARM_CATEGORY_UNSPECIFIED"
        case .harmCategoryHateSpeech: "HARM_CATEGORY_HATE_SPEECH"
        case .harmCategoryDangerousContent: "HARM_CATEGORY_DANGEROUS_CONTENT"
        case .harmCategoryHarassment: "HARM_CATEGORY_HARASSMENT"
        case .harmCategorySexuallyExplicit: "HARM_CATEGORY_SEXUALLY_EXPLICIT"
        case .harmCategoryCivicIntegrity: "HARM_CATEGORY_CIVIC_INTEGRITY"
        case .harmCategoryImageHate: "HARM_CATEGORY_IMAGE_HATE"
        case .harmCategoryImageDangerousContent: "HARM_CATEGORY_IMAGE_DANGEROUS_CONTENT"
        case .harmCategoryImageHarassment: "HARM_CATEGORY_IMAGE_HARASSMENT"
        case .harmCategoryImageSexuallyExplicit: "HARM_CATEGORY_IMAGE_SEXUALLY_EXPLICIT"
        case .harmCategoryJailbreak: "HARM_CATEGORY_JAILBREAK"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.OverwrittenThreshold {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HARM_BLOCK_THRESHOLD_UNSPECIFIED": .harmBlockThresholdUnspecified
            case "BLOCK_LOW_AND_ABOVE": .blockLowAndAbove
            case "BLOCK_MEDIUM_AND_ABOVE": .blockMediumAndAbove
            case "BLOCK_ONLY_HIGH": .blockOnlyHigh
            case "BLOCK_NONE": .blockNone
            case "OFF": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .harmBlockThresholdUnspecified: "HARM_BLOCK_THRESHOLD_UNSPECIFIED"
        case .blockLowAndAbove: "BLOCK_LOW_AND_ABOVE"
        case .blockMediumAndAbove: "BLOCK_MEDIUM_AND_ABOVE"
        case .blockOnlyHigh: "BLOCK_ONLY_HIGH"
        case .blockNone: "BLOCK_NONE"
        case .off: "OFF"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.Probability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HARM_PROBABILITY_UNSPECIFIED": .harmProbabilityUnspecified
            case "NEGLIGIBLE": .negligible
            case "LOW": .low
            case "MEDIUM": .medium
            case "HIGH": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .harmProbabilityUnspecified: "HARM_PROBABILITY_UNSPECIFIED"
        case .negligible: "NEGLIGIBLE"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HARM_SEVERITY_UNSPECIFIED": .harmSeverityUnspecified
            case "HARM_SEVERITY_NEGLIGIBLE": .harmSeverityNegligible
            case "HARM_SEVERITY_LOW": .harmSeverityLow
            case "HARM_SEVERITY_MEDIUM": .harmSeverityMedium
            case "HARM_SEVERITY_HIGH": .harmSeverityHigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .harmSeverityUnspecified: "HARM_SEVERITY_UNSPECIFIED"
        case .harmSeverityNegligible: "HARM_SEVERITY_NEGLIGIBLE"
        case .harmSeverityLow: "HARM_SEVERITY_LOW"
        case .harmSeverityMedium: "HARM_SEVERITY_MEDIUM"
        case .harmSeverityHigh: "HARM_SEVERITY_HIGH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SafetyRating {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case harmCategoryUnspecified
        case harmCategoryHateSpeech
        case harmCategoryDangerousContent
        case harmCategoryHarassment
        case harmCategorySexuallyExplicit
        case harmCategoryCivicIntegrity
        case harmCategoryImageHate
        case harmCategoryImageDangerousContent
        case harmCategoryImageHarassment
        case harmCategoryImageSexuallyExplicit
        case harmCategoryJailbreak
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SafetyRating {
    public enum OverwrittenThreshold: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case harmBlockThresholdUnspecified
        case blockLowAndAbove
        case blockMediumAndAbove
        case blockOnlyHigh
        case blockNone
        case off
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SafetyRating {
    public enum Probability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case harmProbabilityUnspecified
        case negligible
        case low
        case medium
        case high
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SafetyRating {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case harmSeverityUnspecified
        case harmSeverityNegligible
        case harmSeverityLow
        case harmSeverityMedium
        case harmSeverityHigh
        case other(String)
    }
}
