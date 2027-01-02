import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerationConfig: Hashable, Sendable, JSON.Coded {
        @Named("audioTimestamp")
        public var audioTimestamp: Bool?
        @Named("audioTranscriptionConfig")
        public var audioTranscriptionConfig: Google.VertexAI.GoogleCloudAiplatformV1AudioTranscriptionConfig?
        @Named("candidateCount")
        public var candidateCount: Int32?
        @Named("enableAffectiveDialog")
        public var enableAffectiveDialog: Bool?
        @Named("frequencyPenalty")
        public var frequencyPenalty: Google.ProtocolBuffers.Floating?
        @Named("imageConfig")
        public var imageConfig: Google.VertexAI.GoogleCloudAiplatformV1ImageConfig?
        public var logprobs: Int32?
        @Named("maxOutputTokens")
        public var maxOutputTokens: Int32?
        @Named("mediaResolution")
        public var mediaResolution: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig.MediaResolution?
        @Named("presencePenalty")
        public var presencePenalty: Google.ProtocolBuffers.Floating?
        @Named("responseFormat")
        public var responseFormat: [Google.VertexAI.GoogleCloudAiplatformV1ResponseFormat]?
        @Named("responseJsonSchema")
        public var responseJsonSchema: JSON?
        @Named("responseLogprobs")
        public var responseLogprobs: Bool?
        @Named("responseMimeType")
        public var responseMimeType: String?
        @Named("responseModalities")
        public var responseModalities: [Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig.ResponseModalities]?
        @Named("responseSchema")
        public var responseSchema: Google.VertexAI.GoogleCloudAiplatformV1Schema?
        @Named("routingConfig")
        public var routingConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigRoutingConfig?
        public var seed: Int32?
        @Named("speechConfig")
        public var speechConfig: Google.VertexAI.GoogleCloudAiplatformV1SpeechConfig?
        @Named("stopSequences")
        public var stopSequences: [String]?
        public var temperature: Google.ProtocolBuffers.Floating?
        @Named("thinkingConfig")
        public var thinkingConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigThinkingConfig?
        @Named("topK")
        public var topK: Google.ProtocolBuffers.Floating?
        @Named("topP")
        public var topP: Google.ProtocolBuffers.Floating?
        @Named("translationConfig")
        public var translationConfig: Google.VertexAI.GoogleCloudAiplatformV1TranslationConfig?

        @inline(never)
        public init(
            audioTimestamp: Bool? = nil,
            audioTranscriptionConfig: Google.VertexAI.GoogleCloudAiplatformV1AudioTranscriptionConfig? = nil,
            candidateCount: Int32? = nil,
            enableAffectiveDialog: Bool? = nil,
            frequencyPenalty: Google.ProtocolBuffers.Floating? = nil,
            imageConfig: Google.VertexAI.GoogleCloudAiplatformV1ImageConfig? = nil,
            logprobs: Int32? = nil,
            maxOutputTokens: Int32? = nil,
            mediaResolution: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig.MediaResolution? = nil,
            presencePenalty: Google.ProtocolBuffers.Floating? = nil,
            responseFormat: [Google.VertexAI.GoogleCloudAiplatformV1ResponseFormat]? = nil,
            responseJsonSchema: JSON? = nil,
            responseLogprobs: Bool? = nil,
            responseMimeType: String? = nil,
            responseModalities: [Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig.ResponseModalities]? = nil,
            responseSchema: Google.VertexAI.GoogleCloudAiplatformV1Schema? = nil,
            routingConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigRoutingConfig? = nil,
            seed: Int32? = nil,
            speechConfig: Google.VertexAI.GoogleCloudAiplatformV1SpeechConfig? = nil,
            stopSequences: [String]? = nil,
            temperature: Google.ProtocolBuffers.Floating? = nil,
            thinkingConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigThinkingConfig? = nil,
            topK: Google.ProtocolBuffers.Floating? = nil,
            topP: Google.ProtocolBuffers.Floating? = nil,
            translationConfig: Google.VertexAI.GoogleCloudAiplatformV1TranslationConfig? = nil
        ) {
            self.audioTimestamp = audioTimestamp
            self.audioTranscriptionConfig = audioTranscriptionConfig
            self.candidateCount = candidateCount
            self.enableAffectiveDialog = enableAffectiveDialog
            self.frequencyPenalty = frequencyPenalty
            self.imageConfig = imageConfig
            self.logprobs = logprobs
            self.maxOutputTokens = maxOutputTokens
            self.mediaResolution = mediaResolution
            self.presencePenalty = presencePenalty
            self.responseFormat = responseFormat
            self.responseJsonSchema = responseJsonSchema
            self.responseLogprobs = responseLogprobs
            self.responseMimeType = responseMimeType
            self.responseModalities = responseModalities
            self.responseSchema = responseSchema
            self.routingConfig = routingConfig
            self.seed = seed
            self.speechConfig = speechConfig
            self.stopSequences = stopSequences
            self.temperature = temperature
            self.thinkingConfig = thinkingConfig
            self.topK = topK
            self.topP = topP
            self.translationConfig = translationConfig
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig.MediaResolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MEDIA_RESOLUTION_UNSPECIFIED": .mediaResolutionUnspecified
            case "MEDIA_RESOLUTION_LOW": .mediaResolutionLow
            case "MEDIA_RESOLUTION_MEDIUM": .mediaResolutionMedium
            case "MEDIA_RESOLUTION_HIGH": .mediaResolutionHigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mediaResolutionUnspecified: "MEDIA_RESOLUTION_UNSPECIFIED"
        case .mediaResolutionLow: "MEDIA_RESOLUTION_LOW"
        case .mediaResolutionMedium: "MEDIA_RESOLUTION_MEDIUM"
        case .mediaResolutionHigh: "MEDIA_RESOLUTION_HIGH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig.ResponseModalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODALITY_UNSPECIFIED": .modalityUnspecified
            case "TEXT": .text
            case "IMAGE": .image
            case "AUDIO": .audio
            case "VIDEO": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modalityUnspecified: "MODALITY_UNSPECIFIED"
        case .text: "TEXT"
        case .image: "IMAGE"
        case .audio: "AUDIO"
        case .video: "VIDEO"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig {
    public enum MediaResolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mediaResolutionUnspecified
        case mediaResolutionLow
        case mediaResolutionMedium
        case mediaResolutionHigh
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig {
    public enum ResponseModalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modalityUnspecified
        case text
        case image
        case audio
        case video
        case other(String)
    }
}
