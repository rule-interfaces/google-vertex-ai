import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MigrateResourceRequestMigrateAutomlDatasetConfig: Hashable, Sendable, JSON.Coded {
        public var dataset: String?
        @Named("datasetDisplayName")
        public var datasetDisplayName: String?

        public init(dataset: String? = nil, datasetDisplayName: String? = nil) {
            self.dataset = dataset
            self.datasetDisplayName = datasetDisplayName
        }
    }
}
