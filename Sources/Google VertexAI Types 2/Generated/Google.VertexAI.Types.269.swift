import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrajectorySingleToolUseSpec: Hashable, Sendable, JSON.Coded {
        @Named("toolName")
        public var toolName: String?

        public init(toolName: String? = nil) {
            self.toolName = toolName
        }
    }
}
