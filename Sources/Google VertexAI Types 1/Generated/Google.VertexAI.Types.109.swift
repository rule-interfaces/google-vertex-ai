import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CreateDecisionResponsePromptFeedback: Hashable, Sendable, JSON.Coded {
        @Named("blockReason")
        public var blockReason: Google.VertexAI.GenaiVertexV1CreateDecisionResponsePromptFeedback.BlockReason?
        @Named("blockReasonMessage")
        public var blockReasonMessage: String?

        public init(blockReason: Google.VertexAI.GenaiVertexV1CreateDecisionResponsePromptFeedback.BlockReason? = nil, blockReasonMessage: String? = nil) {
            self.blockReason = blockReason
            self.blockReasonMessage = blockReasonMessage
        }
    }
}

extension Google.VertexAI.GenaiVertexV1CreateDecisionResponsePromptFeedback.BlockReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCK_REASON_UNSPECIFIED": .blockReasonUnspecified
            case "SAFETY": .safety
            case "OTHER": .other
            case "BLOCKLIST": .blocklist
            case "PROHIBITED_CONTENT": .prohibitedContent
            case "IMAGE_SAFETY": .imageSafety
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blockReasonUnspecified: "BLOCK_REASON_UNSPECIFIED"
        case .safety: "SAFETY"
        case .other: "OTHER"
        case .blocklist: "BLOCKLIST"
        case .prohibitedContent: "PROHIBITED_CONTENT"
        case .imageSafety: "IMAGE_SAFETY"
        case .otherValue(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1CreateDecisionResponsePromptFeedback {
    public enum BlockReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blockReasonUnspecified
        case safety
        case other
        case blocklist
        case prohibitedContent
        case imageSafety
        case otherValue(String)
    }
}
