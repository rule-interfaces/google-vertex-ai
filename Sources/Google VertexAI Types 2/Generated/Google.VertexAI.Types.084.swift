import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListExecutionsResponse: Hashable, Sendable, JSON.Coded {
        public var executions: [Google.VertexAI.GoogleCloudAiplatformV1Execution]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(executions: [Google.VertexAI.GoogleCloudAiplatformV1Execution]? = nil, nextPageToken: String? = nil) {
            self.executions = executions
            self.nextPageToken = nextPageToken
        }
    }
}
