import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListNasTrialDetailsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nasTrialDetails")
        public var nasTrialDetails: [Google.VertexAI.GoogleCloudAiplatformV1NasTrialDetail]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(nasTrialDetails: [Google.VertexAI.GoogleCloudAiplatformV1NasTrialDetail]? = nil, nextPageToken: String? = nil) {
            self.nasTrialDetails = nasTrialDetails
            self.nextPageToken = nextPageToken
        }
    }
}
