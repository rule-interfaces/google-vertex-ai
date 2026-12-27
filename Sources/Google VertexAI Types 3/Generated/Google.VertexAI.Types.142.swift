import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListServingProfilesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("servingProfiles")
        public var servingProfiles: [Google.VertexAI.GoogleCloudAiplatformV1ServingProfile]?

        public init(nextPageToken: String? = nil, servingProfiles: [Google.VertexAI.GoogleCloudAiplatformV1ServingProfile]? = nil) {
            self.nextPageToken = nextPageToken
            self.servingProfiles = servingProfiles
        }
    }
}
