import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineSpecDeploymentSpec: Hashable, Sendable, JSON.Coded {
        @Named("agentGatewayConfig")
        public var agentGatewayConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecDeploymentSpecAgentGatewayConfig?
        @Named("containerConcurrency")
        public var containerConcurrency: Int32?
        public var env: [Google.VertexAI.GoogleCloudAiplatformV1EnvVar]?
        @Named("keepAliveProbe")
        public var keepAliveProbe: Google.VertexAI.GoogleCloudAiplatformV1KeepAliveProbe?
        @Named("maxInstances")
        public var maxInstances: Int32?
        @Named("minInstances")
        public var minInstances: Int32?
        @Named("pscInterfaceConfig")
        public var pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig?
        @Named("resourceLimits")
        public var resourceLimits: [String: String]?
        @Named("secretEnv")
        public var secretEnv: [Google.VertexAI.GoogleCloudAiplatformV1SecretEnvVar]?

        public init(
            agentGatewayConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecDeploymentSpecAgentGatewayConfig? = nil,
            containerConcurrency: Int32? = nil,
            env: [Google.VertexAI.GoogleCloudAiplatformV1EnvVar]? = nil,
            keepAliveProbe: Google.VertexAI.GoogleCloudAiplatformV1KeepAliveProbe? = nil,
            maxInstances: Int32? = nil,
            minInstances: Int32? = nil,
            pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig? = nil,
            resourceLimits: [String: String]? = nil,
            secretEnv: [Google.VertexAI.GoogleCloudAiplatformV1SecretEnvVar]? = nil
        ) {
            self.agentGatewayConfig = agentGatewayConfig
            self.containerConcurrency = containerConcurrency
            self.env = env
            self.keepAliveProbe = keepAliveProbe
            self.maxInstances = maxInstances
            self.minInstances = minInstances
            self.pscInterfaceConfig = pscInterfaceConfig
            self.resourceLimits = resourceLimits
            self.secretEnv = secretEnv
        }
    }
}
