import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SupervisedTuningSpec: Hashable, Sendable, JSON.Coded {
        @Named("evaluationConfig")
        public var evaluationConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationConfig?
        @Named("exportLastCheckpointOnly")
        public var exportLastCheckpointOnly: Bool?
        @Named("hyperParameters")
        public var hyperParameters: Google.VertexAI.GoogleCloudAiplatformV1SupervisedHyperParameters?
        @Named("trainingDatasetUri")
        public var trainingDatasetUri: String?
        @Named("validationDatasetUri")
        public var validationDatasetUri: String?

        @inline(never)
        public init(
            evaluationConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationConfig? = nil,
            exportLastCheckpointOnly: Bool? = nil,
            hyperParameters: Google.VertexAI.GoogleCloudAiplatformV1SupervisedHyperParameters? = nil,
            trainingDatasetUri: String? = nil,
            validationDatasetUri: String? = nil
        ) {
            self.evaluationConfig = evaluationConfig
            self.exportLastCheckpointOnly = exportLastCheckpointOnly
            self.hyperParameters = hyperParameters
            self.trainingDatasetUri = trainingDatasetUri
            self.validationDatasetUri = validationDatasetUri
        }
    }
}
