import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Candidate: Hashable, Sendable, JSON.Coded {
        @Named("avgLogprobs")
        public var avgLogprobs: Google.ProtocolBuffers.Floating?
        @Named("citationMetadata")
        public var citationMetadata: Google.VertexAI.GoogleCloudAiplatformV1CitationMetadata?
        public var content: Google.VertexAI.GoogleCloudAiplatformV1Content?
        @Named("continuationToken")
        public var continuationToken: IETF.RFC.`4648`.Base64.Bytes?
        @Named("finishMessage")
        public var finishMessage: String?
        @Named("finishReason")
        public var finishReason: Google.VertexAI.GoogleCloudAiplatformV1Candidate.FinishReason?
        @Named("groundingMetadata")
        public var groundingMetadata: Google.VertexAI.GoogleCloudAiplatformV1GroundingMetadata?
        public var index: Int32?
        @Named("logprobsResult")
        public var logprobsResult: Google.VertexAI.GoogleCloudAiplatformV1LogprobsResult?
        @Named("safetyRatings")
        public var safetyRatings: [Google.VertexAI.GoogleCloudAiplatformV1SafetyRating]?
        @Named("urlContextMetadata")
        public var urlContextMetadata: Google.VertexAI.GoogleCloudAiplatformV1UrlContextMetadata?

        public init(
            avgLogprobs: Google.ProtocolBuffers.Floating? = nil,
            citationMetadata: Google.VertexAI.GoogleCloudAiplatformV1CitationMetadata? = nil,
            content: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
            continuationToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
            finishMessage: String? = nil,
            finishReason: Google.VertexAI.GoogleCloudAiplatformV1Candidate.FinishReason? = nil,
            groundingMetadata: Google.VertexAI.GoogleCloudAiplatformV1GroundingMetadata? = nil,
            index: Int32? = nil,
            logprobsResult: Google.VertexAI.GoogleCloudAiplatformV1LogprobsResult? = nil,
            safetyRatings: [Google.VertexAI.GoogleCloudAiplatformV1SafetyRating]? = nil,
            urlContextMetadata: Google.VertexAI.GoogleCloudAiplatformV1UrlContextMetadata? = nil
        ) {
            self.avgLogprobs = avgLogprobs
            self.citationMetadata = citationMetadata
            self.content = content
            self.continuationToken = continuationToken
            self.finishMessage = finishMessage
            self.finishReason = finishReason
            self.groundingMetadata = groundingMetadata
            self.index = index
            self.logprobsResult = logprobsResult
            self.safetyRatings = safetyRatings
            self.urlContextMetadata = urlContextMetadata
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Candidate.FinishReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FINISH_REASON_UNSPECIFIED": .finishReasonUnspecified
            case "STOP": .stop
            case "MAX_TOKENS": .maxTokens
            case "SAFETY": .safety
            case "RECITATION": .recitation
            case "OTHER": .other
            case "BLOCKLIST": .blocklist
            case "PROHIBITED_CONTENT": .prohibitedContent
            case "SPII": .spii
            case "MALFORMED_FUNCTION_CALL": .malformedFunctionCall
            case "MODEL_ARMOR": .modelArmor
            case "IMAGE_SAFETY": .imageSafety
            case "IMAGE_PROHIBITED_CONTENT": .imageProhibitedContent
            case "IMAGE_RECITATION": .imageRecitation
            case "IMAGE_OTHER": .imageOther
            case "UNEXPECTED_TOOL_CALL": .unexpectedToolCall
            case "NO_IMAGE": .noImage
            case "MALFORMED_RESPONSE": .malformedResponse
            case "CONTINUATION": .continuation
            case "TOO_MANY_TOOL_CALLS": .tooManyToolCalls
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .finishReasonUnspecified: "FINISH_REASON_UNSPECIFIED"
        case .stop: "STOP"
        case .maxTokens: "MAX_TOKENS"
        case .safety: "SAFETY"
        case .recitation: "RECITATION"
        case .other: "OTHER"
        case .blocklist: "BLOCKLIST"
        case .prohibitedContent: "PROHIBITED_CONTENT"
        case .spii: "SPII"
        case .malformedFunctionCall: "MALFORMED_FUNCTION_CALL"
        case .modelArmor: "MODEL_ARMOR"
        case .imageSafety: "IMAGE_SAFETY"
        case .imageProhibitedContent: "IMAGE_PROHIBITED_CONTENT"
        case .imageRecitation: "IMAGE_RECITATION"
        case .imageOther: "IMAGE_OTHER"
        case .unexpectedToolCall: "UNEXPECTED_TOOL_CALL"
        case .noImage: "NO_IMAGE"
        case .malformedResponse: "MALFORMED_RESPONSE"
        case .continuation: "CONTINUATION"
        case .tooManyToolCalls: "TOO_MANY_TOOL_CALLS"
        case .otherValue(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Candidate {
    public enum FinishReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case finishReasonUnspecified
        case stop
        case maxTokens
        case safety
        case recitation
        case other
        case blocklist
        case prohibitedContent
        case spii
        case malformedFunctionCall
        case modelArmor
        case imageSafety
        case imageProhibitedContent
        case imageRecitation
        case imageOther
        case unexpectedToolCall
        case noImage
        case malformedResponse
        case continuation
        case tooManyToolCalls
        case otherValue(String)
    }
}
