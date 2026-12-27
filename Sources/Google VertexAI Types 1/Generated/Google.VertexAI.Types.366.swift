import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationParserConfigCustomCodeParserConfig: Hashable, Sendable, JSON.Coded {
        @Named("parsingFunction")
        public var parsingFunction: String?

        public init(parsingFunction: String? = nil) {
            self.parsingFunction = parsingFunction
        }
    }
}
