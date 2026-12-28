import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Trajectory: Hashable, Sendable, JSON.Coded {
        @Named("toolCalls")
        public var toolCalls: [Google.VertexAI.GoogleCloudAiplatformV1ToolCall]?

        public init(toolCalls: [Google.VertexAI.GoogleCloudAiplatformV1ToolCall]? = nil) {
            self.toolCalls = toolCalls
        }
    }
}
