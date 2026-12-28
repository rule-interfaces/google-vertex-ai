import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListTrialsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var trials: [Google.VertexAI.GoogleCloudAiplatformV1Trial]?

        public init(nextPageToken: String? = nil, trials: [Google.VertexAI.GoogleCloudAiplatformV1Trial]? = nil) {
            self.nextPageToken = nextPageToken
            self.trials = trials
        }
    }
}
