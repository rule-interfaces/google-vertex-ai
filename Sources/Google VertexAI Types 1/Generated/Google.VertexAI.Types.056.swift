import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DeployedModelRef: Hashable, Sendable, JSON.Coded {
        @Named("checkpointId")
        public var checkpointId: String?
        @Named("deployedModelId")
        public var deployedModelId: String?
        public var endpoint: String?

        public init(checkpointId: String? = nil, deployedModelId: String? = nil, endpoint: String? = nil) {
            self.checkpointId = checkpointId
            self.deployedModelId = deployedModelId
            self.endpoint = endpoint
        }
    }
}
