import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DeployRequestModelConfig: Hashable, Sendable, JSON.Coded {
        @Named("acceptEula")
        public var acceptEula: Bool?
        @Named("containerSpec")
        public var containerSpec: Google.VertexAI.GoogleCloudAiplatformV1ModelContainerSpec?
        @Named("huggingFaceAccessToken")
        public var huggingFaceAccessToken: String?
        @Named("huggingFaceCacheEnabled")
        public var huggingFaceCacheEnabled: Bool?
        @Named("modelDisplayName")
        public var modelDisplayName: String?
        @Named("modelUserId")
        public var modelUserId: String?

        @inline(never)
        public init(
            acceptEula: Bool? = nil,
            containerSpec: Google.VertexAI.GoogleCloudAiplatformV1ModelContainerSpec? = nil,
            huggingFaceAccessToken: String? = nil,
            huggingFaceCacheEnabled: Bool? = nil,
            modelDisplayName: String? = nil,
            modelUserId: String? = nil
        ) {
            self.acceptEula = acceptEula
            self.containerSpec = containerSpec
            self.huggingFaceAccessToken = huggingFaceAccessToken
            self.huggingFaceCacheEnabled = huggingFaceCacheEnabled
            self.modelDisplayName = modelDisplayName
            self.modelUserId = modelUserId
        }
    }
}
