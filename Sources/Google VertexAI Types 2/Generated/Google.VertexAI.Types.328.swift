public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpec: Hashable, Sendable, JSON.Coded {
        public var configs: [String: Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpecSliceConfig]?

        public init(configs: [String: Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpecSliceConfig]? = nil) {
            self.configs = configs
        }
    }
}
