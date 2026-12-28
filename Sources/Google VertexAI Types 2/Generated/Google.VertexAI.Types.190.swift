import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TranslationConfig: Hashable, Sendable, JSON.Coded {
        @Named("echoTargetLanguage")
        public var echoTargetLanguage: Bool?
        @Named("targetLanguageCode")
        public var targetLanguageCode: String?

        public init(echoTargetLanguage: Bool? = nil, targetLanguageCode: String? = nil) {
            self.echoTargetLanguage = echoTargetLanguage
            self.targetLanguageCode = targetLanguageCode
        }
    }
}
