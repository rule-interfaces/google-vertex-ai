import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PublisherModelCallToActionDeployVertex: Hashable, Sendable, JSON.Coded {
        @Named("multiDeployVertex")
        public var multiDeployVertex: [Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionDeploy]?

        public init(multiDeployVertex: [Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionDeploy]? = nil) {
            self.multiDeployVertex = multiDeployVertex
        }
    }
}
