import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1TranscriptionConfig: Hashable, Sendable, JSON.Coded {
        @Named("adaptationPhrases")
        public var adaptationPhrases: [String]?
        @Named("customVocabulary")
        public var customVocabulary: [String]?
        @Named("diarizationMode")
        public var diarizationMode: String?
        @Named("languageCodes")
        public var languageCodes: [String]?
        @Named("modeConfig")
        public var modeConfig: Google.VertexAI.GenaiVertexV1TranscriptionMode?
        @Named("modeEnum")
        public var modeEnum: Google.VertexAI.GenaiVertexV1TranscriptionConfig.ModeEnum?
        @Named("timestampGranularities")
        public var timestampGranularities: [String]?

        public init(
            adaptationPhrases: [String]? = nil,
            customVocabulary: [String]? = nil,
            diarizationMode: String? = nil,
            languageCodes: [String]? = nil,
            modeConfig: Google.VertexAI.GenaiVertexV1TranscriptionMode? = nil,
            modeEnum: Google.VertexAI.GenaiVertexV1TranscriptionConfig.ModeEnum? = nil,
            timestampGranularities: [String]? = nil
        ) {
            self.adaptationPhrases = adaptationPhrases
            self.customVocabulary = customVocabulary
            self.diarizationMode = diarizationMode
            self.languageCodes = languageCodes
            self.modeConfig = modeConfig
            self.modeEnum = modeEnum
            self.timestampGranularities = timestampGranularities
        }
    }
}

extension Google.VertexAI.GenaiVertexV1TranscriptionConfig.ModeEnum {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODE_UNSPECIFIED": .modeUnspecified
            case "VERBATIM": .verbatim
            case "SMART": .smart
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modeUnspecified: "MODE_UNSPECIFIED"
        case .verbatim: "VERBATIM"
        case .smart: "SMART"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1TranscriptionConfig {
    public enum ModeEnum: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modeUnspecified
        case verbatim
        case smart
        case other(String)
    }
}
