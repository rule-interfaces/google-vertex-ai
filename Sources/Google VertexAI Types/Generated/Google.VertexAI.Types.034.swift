import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListDeploymentResourcePoolsResponse: Hashable, Sendable, JSON.Coded {
        @Named("deploymentResourcePools")
        public var deploymentResourcePools: [Google.VertexAI.GoogleCloudAiplatformV1DeploymentResourcePool]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(deploymentResourcePools: [Google.VertexAI.GoogleCloudAiplatformV1DeploymentResourcePool]? = nil, nextPageToken: String? = nil) {
            self.deploymentResourcePools = deploymentResourcePools
            self.nextPageToken = nextPageToken
        }
    }
}
