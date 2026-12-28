import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AudioTranscriptionConfig: Hashable, Sendable, JSON.Coded {
        @Named("adaptationPhrases")
        public var adaptationPhrases: [String]?
        @Named("customVocabulary")
        public var customVocabulary: [String]?
        public var diarization: Bool?
        @Named("languageAuto")
        public var languageAuto: JSON?
        @Named("languageCodes")
        public var languageCodes: [String]?
        @Named("languageHints")
        public var languageHints: Google.VertexAI.GoogleCloudAiplatformV1AudioTranscriptionConfigLanguageHints?
        public var mode: Google.VertexAI.GoogleCloudAiplatformV1AudioTranscriptionConfig.Mode?
        @Named("sourceText")
        public var sourceText: String?
        @Named("wordTimestamp")
        public var wordTimestamp: Bool?

        public init(
            adaptationPhrases: [String]? = nil,
            customVocabulary: [String]? = nil,
            diarization: Bool? = nil,
            languageAuto: JSON? = nil,
            languageCodes: [String]? = nil,
            languageHints: Google.VertexAI.GoogleCloudAiplatformV1AudioTranscriptionConfigLanguageHints? = nil,
            mode: Google.VertexAI.GoogleCloudAiplatformV1AudioTranscriptionConfig.Mode? = nil,
            sourceText: String? = nil,
            wordTimestamp: Bool? = nil
        ) {
            self.adaptationPhrases = adaptationPhrases
            self.customVocabulary = customVocabulary
            self.diarization = diarization
            self.languageAuto = languageAuto
            self.languageCodes = languageCodes
            self.languageHints = languageHints
            self.mode = mode
            self.sourceText = sourceText
            self.wordTimestamp = wordTimestamp
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AudioTranscriptionConfig.Mode {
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

extension Google.VertexAI.GoogleCloudAiplatformV1AudioTranscriptionConfig {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modeUnspecified
        case verbatim
        case smart
        case other(String)
    }
}
