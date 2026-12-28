import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BatchCreateTensorboardRunsResponse: Hashable, Sendable, JSON.Coded {
        @Named("tensorboardRuns")
        public var tensorboardRuns: [Google.VertexAI.GoogleCloudAiplatformV1TensorboardRun]?

        public init(tensorboardRuns: [Google.VertexAI.GoogleCloudAiplatformV1TensorboardRun]? = nil) {
            self.tensorboardRuns = tensorboardRuns
        }
    }
}
