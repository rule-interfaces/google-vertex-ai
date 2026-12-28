import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeaturestoreOnlineServingConfig: Hashable, Sendable, JSON.Coded {
        @Named("fixedNodeCount")
        public var fixedNodeCount: Int32?
        public var scaling: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreOnlineServingConfigScaling?

        public init(fixedNodeCount: Int32? = nil, scaling: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreOnlineServingConfigScaling? = nil) {
            self.fixedNodeCount = fixedNodeCount
            self.scaling = scaling
        }
    }
}
