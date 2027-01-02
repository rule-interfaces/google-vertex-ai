import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CandidateResponse: Hashable, Sendable, JSON.Coded {
        @Named("agentData")
        public var agentData: Google.VertexAI.GoogleCloudAiplatformV1AgentData?
        public var candidate: String?
        public var error: Google.VertexAI.GoogleRpcStatus?
        public var text: String?
        public var value: JSON?

        public init(
            agentData: Google.VertexAI.GoogleCloudAiplatformV1AgentData? = nil,
            candidate: String? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            text: String? = nil,
            value: JSON? = nil
        ) {
            self.agentData = agentData
            self.candidate = candidate
            self.error = error
            self.text = text
            self.value = value
        }
    }
}
