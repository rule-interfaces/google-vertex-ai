import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CreateTensorboardRunRequest: Hashable, Sendable, JSON.Coded {
        public var parent: String?
        @Named("tensorboardRun")
        public var tensorboardRun: Google.VertexAI.GoogleCloudAiplatformV1TensorboardRun?
        @Named("tensorboardRunId")
        public var tensorboardRunId: String?

        public init(parent: String? = nil, tensorboardRun: Google.VertexAI.GoogleCloudAiplatformV1TensorboardRun? = nil, tensorboardRunId: String? = nil) {
            self.parent = parent
            self.tensorboardRun = tensorboardRun
            self.tensorboardRunId = tensorboardRunId
        }
    }
}
