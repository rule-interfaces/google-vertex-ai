public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MigratableResource: Hashable, Sendable, JSON.Coded {
        @Named("automlDataset")
        public var automlDataset: Google.VertexAI.GoogleCloudAiplatformV1MigratableResourceAutomlDataset?
        @Named("automlModel")
        public var automlModel: Google.VertexAI.GoogleCloudAiplatformV1MigratableResourceAutomlModel?
        @Named("dataLabelingDataset")
        public var dataLabelingDataset: Google.VertexAI.GoogleCloudAiplatformV1MigratableResourceDataLabelingDataset?
        @Named("lastMigrateTime")
        public var lastMigrateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdateTime")
        public var lastUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("mlEngineModelVersion")
        public var mlEngineModelVersion: Google.VertexAI.GoogleCloudAiplatformV1MigratableResourceMlEngineModelVersion?

        public init(
            automlDataset: Google.VertexAI.GoogleCloudAiplatformV1MigratableResourceAutomlDataset? = nil,
            automlModel: Google.VertexAI.GoogleCloudAiplatformV1MigratableResourceAutomlModel? = nil,
            dataLabelingDataset: Google.VertexAI.GoogleCloudAiplatformV1MigratableResourceDataLabelingDataset? = nil,
            lastMigrateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mlEngineModelVersion: Google.VertexAI.GoogleCloudAiplatformV1MigratableResourceMlEngineModelVersion? = nil
        ) {
            self.automlDataset = automlDataset
            self.automlModel = automlModel
            self.dataLabelingDataset = dataLabelingDataset
            self.lastMigrateTime = lastMigrateTime
            self.lastUpdateTime = lastUpdateTime
            self.mlEngineModelVersion = mlEngineModelVersion
        }
    }
}
