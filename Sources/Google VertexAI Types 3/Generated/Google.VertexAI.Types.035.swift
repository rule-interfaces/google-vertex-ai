import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1QueryDeployedModelsResponse: Hashable, Sendable, JSON.Coded {
        @Named("deployedModelRefs")
        public var deployedModelRefs: [Google.VertexAI.GoogleCloudAiplatformV1DeployedModelRef]?
        @Named("deployedModels")
        public var deployedModels: [Google.VertexAI.GoogleCloudAiplatformV1DeployedModel]?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("totalDeployedModelCount")
        public var totalDeployedModelCount: Int32?
        @Named("totalEndpointCount")
        public var totalEndpointCount: Int32?

        public init(
            deployedModelRefs: [Google.VertexAI.GoogleCloudAiplatformV1DeployedModelRef]? = nil,
            deployedModels: [Google.VertexAI.GoogleCloudAiplatformV1DeployedModel]? = nil,
            nextPageToken: String? = nil,
            totalDeployedModelCount: Int32? = nil,
            totalEndpointCount: Int32? = nil
        ) {
            self.deployedModelRefs = deployedModelRefs
            self.deployedModels = deployedModels
            self.nextPageToken = nextPageToken
            self.totalDeployedModelCount = totalDeployedModelCount
            self.totalEndpointCount = totalEndpointCount
        }
    }
}
