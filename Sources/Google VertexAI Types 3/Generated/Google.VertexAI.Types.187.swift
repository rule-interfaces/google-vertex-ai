import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SpeechConfig: Hashable, Sendable, JSON.Coded {
        @Named("languageCode")
        public var languageCode: String?
        @Named("multiSpeakerVoiceConfig")
        public var multiSpeakerVoiceConfig: Google.VertexAI.GoogleCloudAiplatformV1MultiSpeakerVoiceConfig?
        @Named("textNormalization")
        public var textNormalization: Google.VertexAI.GoogleCloudAiplatformV1SpeechConfig.TextNormalization?
        @Named("voiceConfig")
        public var voiceConfig: Google.VertexAI.GoogleCloudAiplatformV1VoiceConfig?

        public init(
            languageCode: String? = nil,
            multiSpeakerVoiceConfig: Google.VertexAI.GoogleCloudAiplatformV1MultiSpeakerVoiceConfig? = nil,
            textNormalization: Google.VertexAI.GoogleCloudAiplatformV1SpeechConfig.TextNormalization? = nil,
            voiceConfig: Google.VertexAI.GoogleCloudAiplatformV1VoiceConfig? = nil
        ) {
            self.languageCode = languageCode
            self.multiSpeakerVoiceConfig = multiSpeakerVoiceConfig
            self.textNormalization = textNormalization
            self.voiceConfig = voiceConfig
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SpeechConfig.TextNormalization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TEXT_NORMALIZATION_UNSPECIFIED": .textNormalizationUnspecified
            case "AUTO": .auto
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .textNormalizationUnspecified: "TEXT_NORMALIZATION_UNSPECIFIED"
        case .auto: "AUTO"
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SpeechConfig {
    public enum TextNormalization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case textNormalizationUnspecified
        case auto
        case enabled
        case disabled
        case other(String)
    }
}
