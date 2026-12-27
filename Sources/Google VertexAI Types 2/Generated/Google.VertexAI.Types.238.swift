import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MigrateResourceRequestMigrateDataLabelingDatasetConfig: Hashable, Sendable, JSON.Coded {
        public var dataset: String?
        @Named("datasetDisplayName")
        public var datasetDisplayName: String?
        @Named("migrateDataLabelingAnnotatedDatasetConfigs")
        public var migrateDataLabelingAnnotatedDatasetConfigs: [Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequestMigrateDataLabelingDatasetConfigMigrateDataLabelingAnnotatedDatasetConfig]?

        public init(
            dataset: String? = nil,
            datasetDisplayName: String? = nil,
            migrateDataLabelingAnnotatedDatasetConfigs: [Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequestMigrateDataLabelingDatasetConfigMigrateDataLabelingAnnotatedDatasetConfig]? = nil
        ) {
            self.dataset = dataset
            self.datasetDisplayName = datasetDisplayName
            self.migrateDataLabelingAnnotatedDatasetConfigs = migrateDataLabelingAnnotatedDatasetConfigs
        }
    }
}
