import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AudioTranscription: Hashable, Sendable, JSON.Coded {
        @Named("languageCode")
        public var languageCode: String?
        @Named("speakerLabel")
        public var speakerLabel: String?
        public var text: String?
        public var words: [Google.VertexAI.GoogleCloudAiplatformV1AudioTranscriptionWordInfo]?

        public init(languageCode: String? = nil, speakerLabel: String? = nil, text: String? = nil, words: [Google.VertexAI.GoogleCloudAiplatformV1AudioTranscriptionWordInfo]? = nil) {
            self.languageCode = languageCode
            self.speakerLabel = speakerLabel
            self.text = text
            self.words = words
        }
    }
}
