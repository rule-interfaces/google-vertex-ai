import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineSpecDeploymentSpecAgentGatewayConfigClientToAgentConfig: Hashable, Sendable, JSON.Coded {
        @Named("agentGateway")
        public var agentGateway: String?

        public init(agentGateway: String? = nil) {
            self.agentGateway = agentGateway
        }
    }
}
