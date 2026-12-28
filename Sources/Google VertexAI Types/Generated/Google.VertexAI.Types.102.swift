import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListAnalyzedInvocationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("analyzedInvocations")
        public var analyzedInvocations: [Google.VertexAI.GoogleCloudAiplatformV1AnalyzedInvocation]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(analyzedInvocations: [Google.VertexAI.GoogleCloudAiplatformV1AnalyzedInvocation]? = nil, nextPageToken: String? = nil) {
            self.analyzedInvocations = analyzedInvocations
            self.nextPageToken = nextPageToken
        }
    }
}
