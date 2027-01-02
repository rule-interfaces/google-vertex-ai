import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MigrateResourceRequest: Hashable, Sendable, JSON.Coded {
        @Named("migrateAutomlDatasetConfig")
        public var migrateAutomlDatasetConfig: Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequestMigrateAutomlDatasetConfig?
        @Named("migrateAutomlModelConfig")
        public var migrateAutomlModelConfig: Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequestMigrateAutomlModelConfig?
        @Named("migrateDataLabelingDatasetConfig")
        public var migrateDataLabelingDatasetConfig: Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequestMigrateDataLabelingDatasetConfig?
        @Named("migrateMlEngineModelVersionConfig")
        public var migrateMlEngineModelVersionConfig: Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequestMigrateMlEngineModelVersionConfig?

        public init(
            migrateAutomlDatasetConfig: Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequestMigrateAutomlDatasetConfig? = nil,
            migrateAutomlModelConfig: Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequestMigrateAutomlModelConfig? = nil,
            migrateDataLabelingDatasetConfig: Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequestMigrateDataLabelingDatasetConfig? = nil,
            migrateMlEngineModelVersionConfig: Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequestMigrateMlEngineModelVersionConfig? = nil
        ) {
            self.migrateAutomlDatasetConfig = migrateAutomlDatasetConfig
            self.migrateAutomlModelConfig = migrateAutomlModelConfig
            self.migrateDataLabelingDatasetConfig = migrateDataLabelingDatasetConfig
            self.migrateMlEngineModelVersionConfig = migrateMlEngineModelVersionConfig
        }
    }
}
