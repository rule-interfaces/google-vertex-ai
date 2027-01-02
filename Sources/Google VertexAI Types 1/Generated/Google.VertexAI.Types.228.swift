import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualityResult: Hashable, Sendable, JSON.Coded {
        public var confidence: Google.ProtocolBuffers.Floating?
        public var explanation: String?
        @Named("pairwiseChoice")
        public var pairwiseChoice: Google.VertexAI.GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualityResult.PairwiseChoice?

        public init(
            confidence: Google.ProtocolBuffers.Floating? = nil,
            explanation: String? = nil,
            pairwiseChoice: Google.VertexAI.GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualityResult.PairwiseChoice? = nil
        ) {
            self.confidence = confidence
            self.explanation = explanation
            self.pairwiseChoice = pairwiseChoice
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualityResult.PairwiseChoice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAIRWISE_CHOICE_UNSPECIFIED": .pairwiseChoiceUnspecified
            case "BASELINE": .baseline
            case "CANDIDATE": .candidate
            case "TIE": .tie
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pairwiseChoiceUnspecified: "PAIRWISE_CHOICE_UNSPECIFIED"
        case .baseline: "BASELINE"
        case .candidate: "CANDIDATE"
        case .tie: "TIE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualityResult {
    public enum PairwiseChoice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pairwiseChoiceUnspecified
        case baseline
        case candidate
        case tie
        case other(String)
    }
}
