import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpecSliceConfig: Hashable, Sendable, JSON.Coded {
        @Named("allValues")
        public var allValues: Bool?
        public var range: Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpecRange?
        public var value: Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpecValue?

        public init(
            allValues: Bool? = nil,
            range: Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpecRange? = nil,
            value: Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpecValue? = nil
        ) {
            self.allValues = allValues
            self.range = range
            self.value = value
        }
    }
}
