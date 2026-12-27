import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListStudiesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var studies: [Google.VertexAI.GoogleCloudAiplatformV1Study]?

        public init(nextPageToken: String? = nil, studies: [Google.VertexAI.GoogleCloudAiplatformV1Study]? = nil) {
            self.nextPageToken = nextPageToken
            self.studies = studies
        }
    }
}
