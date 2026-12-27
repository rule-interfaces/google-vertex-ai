import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerateContentResponsePromptFeedback: Hashable, Sendable, JSON.Coded {
        @Named("blockReason")
        public var blockReason: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponsePromptFeedback.BlockReason?
        @Named("blockReasonMessage")
        public var blockReasonMessage: String?
        @Named("safetyRatings")
        public var safetyRatings: [Google.VertexAI.GoogleCloudAiplatformV1SafetyRating]?

        public init(
            blockReason: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponsePromptFeedback.BlockReason? = nil,
            blockReasonMessage: String? = nil,
            safetyRatings: [Google.VertexAI.GoogleCloudAiplatformV1SafetyRating]? = nil
        ) {
            self.blockReason = blockReason
            self.blockReasonMessage = blockReasonMessage
            self.safetyRatings = safetyRatings
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponsePromptFeedback.BlockReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED_REASON_UNSPECIFIED": .blockedReasonUnspecified
            case "SAFETY": .safety
            case "OTHER": .other
            case "BLOCKLIST": .blocklist
            case "PROHIBITED_CONTENT": .prohibitedContent
            case "MODEL_ARMOR": .modelArmor
            case "IMAGE_SAFETY": .imageSafety
            case "JAILBREAK": .jailbreak
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blockedReasonUnspecified: "BLOCKED_REASON_UNSPECIFIED"
        case .safety: "SAFETY"
        case .other: "OTHER"
        case .blocklist: "BLOCKLIST"
        case .prohibitedContent: "PROHIBITED_CONTENT"
        case .modelArmor: "MODEL_ARMOR"
        case .imageSafety: "IMAGE_SAFETY"
        case .jailbreak: "JAILBREAK"
        case .otherValue(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponsePromptFeedback {
    public enum BlockReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blockedReasonUnspecified
        case safety
        case other
        case blocklist
        case prohibitedContent
        case modelArmor
        case imageSafety
        case jailbreak
        case otherValue(String)
    }
}
