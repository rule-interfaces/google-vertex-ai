import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelEvaluationSliceSlice: Hashable, Sendable, JSON.Coded {
        public var dimension: String?
        @Named("sliceSpec")
        public var sliceSpec: Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpec?
        public var value: String?

        public init(dimension: String? = nil, sliceSpec: Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpec? = nil, value: String? = nil) {
            self.dimension = dimension
            self.sliceSpec = sliceSpec
            self.value = value
        }
    }
}
