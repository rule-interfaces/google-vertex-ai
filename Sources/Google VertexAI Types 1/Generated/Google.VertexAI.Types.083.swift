import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TaskDescriptionStrategy: Hashable, Sendable, JSON.Coded {
        @Named("taskDescription")
        public var taskDescription: String?

        public init(taskDescription: String? = nil) {
            self.taskDescription = taskDescription
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GeminiAgentConfig: Hashable, Sendable, JSON.Coded {
        @Named("geminiAgent")
        public var geminiAgent: String?

        public init(geminiAgent: String? = nil) {
            self.geminiAgent = geminiAgent
        }
    }
}
