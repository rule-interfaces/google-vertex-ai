import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PreferenceOptimizationSpec: Hashable, Sendable, JSON.Coded {
        @Named("exportLastCheckpointOnly")
        public var exportLastCheckpointOnly: Bool?
        @Named("hyperParameters")
        public var hyperParameters: Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationHyperParameters?
        @Named("trainingDatasetUri")
        public var trainingDatasetUri: String?
        @Named("validationDatasetUri")
        public var validationDatasetUri: String?

        public init(
            exportLastCheckpointOnly: Bool? = nil,
            hyperParameters: Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationHyperParameters? = nil,
            trainingDatasetUri: String? = nil,
            validationDatasetUri: String? = nil
        ) {
            self.exportLastCheckpointOnly = exportLastCheckpointOnly
            self.hyperParameters = hyperParameters
            self.trainingDatasetUri = trainingDatasetUri
            self.validationDatasetUri = validationDatasetUri
        }
    }
}
