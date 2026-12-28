import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MigratableResourceDataLabelingDatasetDataLabelingAnnotatedDataset: Hashable, Sendable, JSON.Coded {
        @Named("annotatedDataset")
        public var annotatedDataset: String?
        @Named("annotatedDatasetDisplayName")
        public var annotatedDatasetDisplayName: String?

        public init(annotatedDataset: String? = nil, annotatedDatasetDisplayName: String? = nil) {
            self.annotatedDataset = annotatedDataset
            self.annotatedDatasetDisplayName = annotatedDatasetDisplayName
        }
    }
}
