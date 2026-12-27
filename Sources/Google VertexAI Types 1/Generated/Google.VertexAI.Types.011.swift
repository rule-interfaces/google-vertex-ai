import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AgentMemoryConfig: Hashable, Sendable, JSON.Coded {
        @Named("disableMemory")
        public var disableMemory: Bool?

        public init(disableMemory: Bool? = nil) {
            self.disableMemory = disableMemory
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AgentModelConfig: Hashable, Sendable, JSON.Coded {
        public var model: String?

        public init(model: String? = nil) {
            self.model = model
        }
    }
}
