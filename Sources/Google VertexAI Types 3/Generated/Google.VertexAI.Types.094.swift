public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelEvaluationSlice: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metrics: JSON?
        @Named("metricsSchemaUri")
        public var metricsSchemaUri: String?
        @Named("modelExplanation")
        public var modelExplanation: Google.VertexAI.GoogleCloudAiplatformV1ModelExplanation?
        public var name: String?
        public var slice: Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSliceSlice?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metrics: JSON? = nil,
            metricsSchemaUri: String? = nil,
            modelExplanation: Google.VertexAI.GoogleCloudAiplatformV1ModelExplanation? = nil,
            name: String? = nil,
            slice: Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSliceSlice? = nil
        ) {
            self.createTime = createTime
            self.metrics = metrics
            self.metricsSchemaUri = metricsSchemaUri
            self.modelExplanation = modelExplanation
            self.name = name
            self.slice = slice
        }
    }
}
