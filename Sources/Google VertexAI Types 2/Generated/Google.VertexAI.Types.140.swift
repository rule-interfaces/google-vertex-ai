public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1Voice: Hashable, Sendable, JSON.Coded {
        public var accent: String?
        public var context: String?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var gender: String?
        public var id: String?
        public var key: String?
        @Named("languageCode")
        public var languageCode: String?
        public var model: String?
        public var persona: String?
        public var pitch: Google.VertexAI.GenaiVertexV1Voice.Pitch?
        public var prompted: Google.VertexAI.GenaiVertexV1VoicePromptedVoice?
        @Named("regionCode")
        public var regionCode: String?
        public var replicated: Google.VertexAI.GenaiVertexV1VoiceReplicatedVoice?
        @Named("sampleAudio")
        public var sampleAudio: Google.VertexAI.GenaiVertexV1AudioData?
        public var type: Google.VertexAI.GenaiVertexV1Voice.TypeValue?
        public var usage: Google.VertexAI.GenaiVertexV1InteractionUsage?

        public init(
            accent: String? = nil,
            context: String? = nil,
            description: String? = nil,
            displayName: String? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            gender: String? = nil,
            id: String? = nil,
            key: String? = nil,
            languageCode: String? = nil,
            model: String? = nil,
            persona: String? = nil,
            pitch: Google.VertexAI.GenaiVertexV1Voice.Pitch? = nil,
            prompted: Google.VertexAI.GenaiVertexV1VoicePromptedVoice? = nil,
            regionCode: String? = nil,
            replicated: Google.VertexAI.GenaiVertexV1VoiceReplicatedVoice? = nil,
            sampleAudio: Google.VertexAI.GenaiVertexV1AudioData? = nil,
            type: Google.VertexAI.GenaiVertexV1Voice.TypeValue? = nil,
            usage: Google.VertexAI.GenaiVertexV1InteractionUsage? = nil
        ) {
            self.accent = accent
            self.context = context
            self.description = description
            self.displayName = displayName
            self.expireTime = expireTime
            self.gender = gender
            self.id = id
            self.key = key
            self.languageCode = languageCode
            self.model = model
            self.persona = persona
            self.pitch = pitch
            self.prompted = prompted
            self.regionCode = regionCode
            self.replicated = replicated
            self.sampleAudio = sampleAudio
            self.type = type
            self.usage = usage
        }
    }
}

extension Google.VertexAI.GenaiVertexV1Voice.Pitch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PITCH_UNSPECIFIED": .pitchUnspecified
            case "PITCH_LOW": .pitchLow
            case "PITCH_MEDIUM": .pitchMedium
            case "PITCH_HIGH": .pitchHigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pitchUnspecified: "PITCH_UNSPECIFIED"
        case .pitchLow: "PITCH_LOW"
        case .pitchMedium: "PITCH_MEDIUM"
        case .pitchHigh: "PITCH_HIGH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1Voice.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VOICE_TYPE_UNSPECIFIED": .voiceTypeUnspecified
            case "VOICE_TYPE_REPLICATED": .voiceTypeReplicated
            case "VOICE_TYPE_PROMPTED": .voiceTypePrompted
            case "VOICE_TYPE_PREBUILT": .voiceTypePrebuilt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voiceTypeUnspecified: "VOICE_TYPE_UNSPECIFIED"
        case .voiceTypeReplicated: "VOICE_TYPE_REPLICATED"
        case .voiceTypePrompted: "VOICE_TYPE_PROMPTED"
        case .voiceTypePrebuilt: "VOICE_TYPE_PREBUILT"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1Voice {
    public enum Pitch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pitchUnspecified
        case pitchLow
        case pitchMedium
        case pitchHigh
        case other(String)
    }
}

extension Google.VertexAI.GenaiVertexV1Voice {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voiceTypeUnspecified
        case voiceTypeReplicated
        case voiceTypePrompted
        case voiceTypePrebuilt
        case other(String)
    }
}
