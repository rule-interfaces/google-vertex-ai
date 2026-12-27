import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerateSyntheticDataResponse: Hashable, Sendable, JSON.Coded {
        @Named("syntheticExamples")
        public var syntheticExamples: [Google.VertexAI.GoogleCloudAiplatformV1SyntheticExample]?

        public init(syntheticExamples: [Google.VertexAI.GoogleCloudAiplatformV1SyntheticExample]? = nil) {
            self.syntheticExamples = syntheticExamples
        }
    }
}
