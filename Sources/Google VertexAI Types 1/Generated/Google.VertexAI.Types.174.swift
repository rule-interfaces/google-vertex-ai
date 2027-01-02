import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SandboxEnvironmentTemplateEgressControlConfigDnsPeeringConfig: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        @Named("targetNetwork")
        public var targetNetwork: String?
        @Named("targetProject")
        public var targetProject: String?

        public init(domain: String? = nil, targetNetwork: String? = nil, targetProject: String? = nil) {
            self.domain = domain
            self.targetNetwork = targetNetwork
            self.targetProject = targetProject
        }
    }
}
