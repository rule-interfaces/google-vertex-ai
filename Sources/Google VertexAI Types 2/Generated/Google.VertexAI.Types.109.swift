import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SandboxEnvironmentTemplateCustomContainerEnvironment: Hashable, Sendable, JSON.Coded {
        @Named("customContainerSpec")
        public var customContainerSpec: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateCustomContainerSpec?
        public var ports: [Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateNetworkPort]?
        public var resources: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateResourceRequirements?

        public init(
            customContainerSpec: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateCustomContainerSpec? = nil,
            ports: [Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateNetworkPort]? = nil,
            resources: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateResourceRequirements? = nil
        ) {
            self.customContainerSpec = customContainerSpec
            self.ports = ports
            self.resources = resources
        }
    }
}
