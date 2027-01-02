import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListSpecialistPoolsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("specialistPools")
        public var specialistPools: [Google.VertexAI.GoogleCloudAiplatformV1SpecialistPool]?

        public init(nextPageToken: String? = nil, specialistPools: [Google.VertexAI.GoogleCloudAiplatformV1SpecialistPool]? = nil) {
            self.nextPageToken = nextPageToken
            self.specialistPools = specialistPools
        }
    }
}
