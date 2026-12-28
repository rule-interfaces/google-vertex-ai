import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MigrateResourceRequestMigrateDataLabelingDatasetConfigMigrateDataLabelingAnnotatedDatasetConfig: Hashable, Sendable, JSON.Coded {
        @Named("annotatedDataset")
        public var annotatedDataset: String?

        public init(annotatedDataset: String? = nil) {
            self.annotatedDataset = annotatedDataset
        }
    }
}
