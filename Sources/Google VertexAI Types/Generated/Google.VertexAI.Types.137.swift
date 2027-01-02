import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListSchedulesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var schedules: [Google.VertexAI.GoogleCloudAiplatformV1Schedule]?

        public init(nextPageToken: String? = nil, schedules: [Google.VertexAI.GoogleCloudAiplatformV1Schedule]? = nil) {
            self.nextPageToken = nextPageToken
            self.schedules = schedules
        }
    }
}
