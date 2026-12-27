public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MetadataStoreDataplexConfig: Hashable, Sendable, JSON.Coded {
        @Named("enabledPipelinesLineage")
        public var enabledPipelinesLineage: Bool?

        public init(enabledPipelinesLineage: Bool? = nil) {
            self.enabledPipelinesLineage = enabledPipelinesLineage
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MetadataStoreMetadataStoreState: Hashable, Sendable, JSON.Coded {
        @Named("diskUtilizationBytes")
        public var diskUtilizationBytes: Coder::Coder.Text<Int64>?

        public init(diskUtilizationBytes: Coder::Coder.Text<Int64>? = nil) {
            self.diskUtilizationBytes = diskUtilizationBytes
        }
    }
}
