import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerateInstanceRubricsResponse: Hashable, Sendable, JSON.Coded {
        @Named("generatedRubrics")
        public var generatedRubrics: [Google.VertexAI.GoogleCloudAiplatformV1Rubric]?

        public init(generatedRubrics: [Google.VertexAI.GoogleCloudAiplatformV1Rubric]? = nil) {
            self.generatedRubrics = generatedRubrics
        }
    }
}
