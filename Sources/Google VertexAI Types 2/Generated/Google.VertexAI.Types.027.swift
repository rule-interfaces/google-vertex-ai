import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListDatasetsResponse: Hashable, Sendable, JSON.Coded {
        public var datasets: [Google.VertexAI.GoogleCloudAiplatformV1Dataset]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(datasets: [Google.VertexAI.GoogleCloudAiplatformV1Dataset]? = nil, nextPageToken: String? = nil) {
            self.datasets = datasets
            self.nextPageToken = nextPageToken
        }
    }
}
