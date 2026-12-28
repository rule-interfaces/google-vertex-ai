import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MigratableResourceDataLabelingDataset: Hashable, Sendable, JSON.Coded {
        @Named("dataLabelingAnnotatedDatasets")
        public var dataLabelingAnnotatedDatasets: [Google.VertexAI.GoogleCloudAiplatformV1MigratableResourceDataLabelingDatasetDataLabelingAnnotatedDataset]?
        public var dataset: String?
        @Named("datasetDisplayName")
        public var datasetDisplayName: String?

        public init(
            dataLabelingAnnotatedDatasets: [Google.VertexAI.GoogleCloudAiplatformV1MigratableResourceDataLabelingDatasetDataLabelingAnnotatedDataset]? = nil,
            dataset: String? = nil,
            datasetDisplayName: String? = nil
        ) {
            self.dataLabelingAnnotatedDatasets = dataLabelingAnnotatedDatasets
            self.dataset = dataset
            self.datasetDisplayName = datasetDisplayName
        }
    }
}
