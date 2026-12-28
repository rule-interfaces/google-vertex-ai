import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DataAgentConfig: Hashable, Sendable, JSON.Coded {
        @Named("dataAgent")
        public var dataAgent: String?

        public init(dataAgent: String? = nil) {
            self.dataAgent = dataAgent
        }
    }
}
