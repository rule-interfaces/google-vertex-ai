import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListSemanticGovernancePoliciesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("semanticGovernancePolicies")
        public var semanticGovernancePolicies: [Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicy]?

        public init(nextPageToken: String? = nil, semanticGovernancePolicies: [Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicy]? = nil) {
            self.nextPageToken = nextPageToken
            self.semanticGovernancePolicies = semanticGovernancePolicies
        }
    }
}
