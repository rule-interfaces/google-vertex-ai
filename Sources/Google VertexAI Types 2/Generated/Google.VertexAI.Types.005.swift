import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DetectContentResponse: Hashable, Sendable, JSON.Coded {
        @Named("aiGeneratedLikelihood")
        public var aiGeneratedLikelihood: Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponse.AiGeneratedLikelihood?
        public var c2pa: [Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResult]?
        @Named("modelVersion")
        public var modelVersion: String?
        @Named("responseId")
        public var responseId: String?

        public init(
            aiGeneratedLikelihood: Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponse.AiGeneratedLikelihood? = nil,
            c2pa: [Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResult]? = nil,
            modelVersion: String? = nil,
            responseId: String? = nil
        ) {
            self.aiGeneratedLikelihood = aiGeneratedLikelihood
            self.c2pa = c2pa
            self.modelVersion = modelVersion
            self.responseId = responseId
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponse.AiGeneratedLikelihood {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AI_GENERATED_LIKELIHOOD_UNSPECIFIED": .aiGeneratedLikelihoodUnspecified
            case "VERY_LOW": .veryLow
            case "LOW": .low
            case "MEDIUM": .medium
            case "HIGH": .high
            case "VERY_HIGH": .veryHigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aiGeneratedLikelihoodUnspecified: "AI_GENERATED_LIKELIHOOD_UNSPECIFIED"
        case .veryLow: "VERY_LOW"
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .veryHigh: "VERY_HIGH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponse {
    public enum AiGeneratedLikelihood: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aiGeneratedLikelihoodUnspecified
        case veryLow
        case low
        case medium
        case high
        case veryHigh
        case other(String)
    }
}
