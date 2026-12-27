import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListDatasetVersionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("datasetVersions")
        public var datasetVersions: [Google.VertexAI.GoogleCloudAiplatformV1DatasetVersion]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(datasetVersions: [Google.VertexAI.GoogleCloudAiplatformV1DatasetVersion]? = nil, nextPageToken: String? = nil) {
            self.datasetVersions = datasetVersions
            self.nextPageToken = nextPageToken
        }
    }
}
