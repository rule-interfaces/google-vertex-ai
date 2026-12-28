import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineSpecDeploymentSpecAgentGatewayConfig: Hashable, Sendable, JSON.Coded {
        @Named("agentToAnywhereConfig")
        public var agentToAnywhereConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecDeploymentSpecAgentGatewayConfigAgentToAnywhereConfig?
        @Named("clientToAgentConfig")
        public var clientToAgentConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecDeploymentSpecAgentGatewayConfigClientToAgentConfig?

        public init(
            agentToAnywhereConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecDeploymentSpecAgentGatewayConfigAgentToAnywhereConfig? = nil,
            clientToAgentConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecDeploymentSpecAgentGatewayConfigClientToAgentConfig? = nil
        ) {
            self.agentToAnywhereConfig = agentToAnywhereConfig
            self.clientToAgentConfig = clientToAgentConfig
        }
    }
}
