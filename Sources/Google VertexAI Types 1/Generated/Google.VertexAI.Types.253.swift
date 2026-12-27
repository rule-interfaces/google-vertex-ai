import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AudioTranscriptionConfigLanguageHints: Hashable, Sendable, JSON.Coded {
        @Named("languageCodes")
        public var languageCodes: [String]?

        public init(languageCodes: [String]? = nil) {
            self.languageCodes = languageCodes
        }
    }
}
