import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ToolCall: Hashable, Sendable, JSON.Coded {
        @Named("toolInput")
        public var toolInput: String?
        @Named("toolName")
        public var toolName: String?

        public init(toolInput: String? = nil, toolName: String? = nil) {
            self.toolInput = toolInput
            self.toolName = toolName
        }
    }
}
