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
    public struct GoogleCloudAiplatformV1ModelEvaluation: Hashable, Sendable, JSON.Coded {
        @Named("annotationSchemaUri")
        public var annotationSchemaUri: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataItemSchemaUri")
        public var dataItemSchemaUri: String?
        @Named("displayName")
        public var displayName: String?
        @Named("explanationSpecs")
        public var explanationSpecs: [Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationModelEvaluationExplanationSpec]?
        public var metadata: JSON?
        public var metrics: JSON?
        @Named("metricsSchemaUri")
        public var metricsSchemaUri: String?
        @Named("modelExplanation")
        public var modelExplanation: Google.VertexAI.GoogleCloudAiplatformV1ModelExplanation?
        public var name: String?
        @Named("sliceDimensions")
        public var sliceDimensions: [String]?

        public init(
            annotationSchemaUri: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataItemSchemaUri: String? = nil,
            displayName: String? = nil,
            explanationSpecs: [Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationModelEvaluationExplanationSpec]? = nil,
            metadata: JSON? = nil,
            metrics: JSON? = nil,
            metricsSchemaUri: String? = nil,
            modelExplanation: Google.VertexAI.GoogleCloudAiplatformV1ModelExplanation? = nil,
            name: String? = nil,
            sliceDimensions: [String]? = nil
        ) {
            self.annotationSchemaUri = annotationSchemaUri
            self.createTime = createTime
            self.dataItemSchemaUri = dataItemSchemaUri
            self.displayName = displayName
            self.explanationSpecs = explanationSpecs
            self.metadata = metadata
            self.metrics = metrics
            self.metricsSchemaUri = metricsSchemaUri
            self.modelExplanation = modelExplanation
            self.name = name
            self.sliceDimensions = sliceDimensions
        }
    }
}
