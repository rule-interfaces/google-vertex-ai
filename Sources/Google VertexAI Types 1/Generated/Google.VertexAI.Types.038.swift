import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DeployedIndexRef: Hashable, Sendable, JSON.Coded {
        @Named("deployedIndexId")
        public var deployedIndexId: String?
        @Named("displayName")
        public var displayName: String?
        @Named("indexEndpoint")
        public var indexEndpoint: String?

        public init(deployedIndexId: String? = nil, displayName: String? = nil, indexEndpoint: String? = nil) {
            self.deployedIndexId = deployedIndexId
            self.displayName = displayName
            self.indexEndpoint = indexEndpoint
        }
    }
}
