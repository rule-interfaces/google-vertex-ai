import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DeployRequestDeployConfig: Hashable, Sendable, JSON.Coded {
        @Named("dedicatedResources")
        public var dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1DedicatedResources?
        @Named("fastTryoutEnabled")
        public var fastTryoutEnabled: Bool?
        @Named("systemLabels")
        public var systemLabels: [String: String]?

        public init(dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1DedicatedResources? = nil, fastTryoutEnabled: Bool? = nil, systemLabels: [String: String]? = nil) {
            self.dedicatedResources = dedicatedResources
            self.fastTryoutEnabled = fastTryoutEnabled
            self.systemLabels = systemLabels
        }
    }
}
