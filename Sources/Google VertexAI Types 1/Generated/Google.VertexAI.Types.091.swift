import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EnterpriseWebSearch: Hashable, Sendable, JSON.Coded {
        @Named("blockingConfidence")
        public var blockingConfidence: Google.VertexAI.GoogleCloudAiplatformV1EnterpriseWebSearch.BlockingConfidence?
        @Named("excludeDomains")
        public var excludeDomains: [String]?

        public init(blockingConfidence: Google.VertexAI.GoogleCloudAiplatformV1EnterpriseWebSearch.BlockingConfidence? = nil, excludeDomains: [String]? = nil) {
            self.blockingConfidence = blockingConfidence
            self.excludeDomains = excludeDomains
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1EnterpriseWebSearch.BlockingConfidence {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PHISH_BLOCK_THRESHOLD_UNSPECIFIED": .phishBlockThresholdUnspecified
            case "BLOCK_LOW_AND_ABOVE": .blockLowAndAbove
            case "BLOCK_MEDIUM_AND_ABOVE": .blockMediumAndAbove
            case "BLOCK_HIGH_AND_ABOVE": .blockHighAndAbove
            case "BLOCK_HIGHER_AND_ABOVE": .blockHigherAndAbove
            case "BLOCK_VERY_HIGH_AND_ABOVE": .blockVeryHighAndAbove
            case "BLOCK_ONLY_EXTREMELY_HIGH": .blockOnlyExtremelyHigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .phishBlockThresholdUnspecified: "PHISH_BLOCK_THRESHOLD_UNSPECIFIED"
        case .blockLowAndAbove: "BLOCK_LOW_AND_ABOVE"
        case .blockMediumAndAbove: "BLOCK_MEDIUM_AND_ABOVE"
        case .blockHighAndAbove: "BLOCK_HIGH_AND_ABOVE"
        case .blockHigherAndAbove: "BLOCK_HIGHER_AND_ABOVE"
        case .blockVeryHighAndAbove: "BLOCK_VERY_HIGH_AND_ABOVE"
        case .blockOnlyExtremelyHigh: "BLOCK_ONLY_EXTREMELY_HIGH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1EnterpriseWebSearch {
    public enum BlockingConfidence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phishBlockThresholdUnspecified
        case blockLowAndAbove
        case blockMediumAndAbove
        case blockHighAndAbove
        case blockHigherAndAbove
        case blockVeryHighAndAbove
        case blockOnlyExtremelyHigh
        case other(String)
    }
}
