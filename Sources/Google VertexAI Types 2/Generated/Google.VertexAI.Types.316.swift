import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationParserConfig: Hashable, Sendable, JSON.Coded {
        @Named("customCodeParserConfig")
        public var customCodeParserConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationParserConfigCustomCodeParserConfig?

        public init(customCodeParserConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationParserConfigCustomCodeParserConfig? = nil) {
            self.customCodeParserConfig = customCodeParserConfig
        }
    }
}
