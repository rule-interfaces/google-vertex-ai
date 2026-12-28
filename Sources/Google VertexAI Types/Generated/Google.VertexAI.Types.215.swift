import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1Step: Hashable, Sendable, JSON.Coded {
        @Named("modelOutput")
        public var modelOutput: Google.VertexAI.GenaiVertexV1ModelOutputStep?
        public var thought: Google.VertexAI.GenaiVertexV1ThoughtStep?
        @Named("toolCall")
        public var toolCall: Google.VertexAI.GenaiVertexV1ToolCallStep?
        @Named("toolResult")
        public var toolResult: Google.VertexAI.GenaiVertexV1ToolResultStep?
        @Named("userInput")
        public var userInput: Google.VertexAI.GenaiVertexV1UserInputStep?

        @inline(never)
        public init(
            modelOutput: Google.VertexAI.GenaiVertexV1ModelOutputStep? = nil,
            thought: Google.VertexAI.GenaiVertexV1ThoughtStep? = nil,
            toolCall: Google.VertexAI.GenaiVertexV1ToolCallStep? = nil,
            toolResult: Google.VertexAI.GenaiVertexV1ToolResultStep? = nil,
            userInput: Google.VertexAI.GenaiVertexV1UserInputStep? = nil
        ) {
            self.modelOutput = modelOutput
            self.thought = thought
            self.toolCall = toolCall
            self.toolResult = toolResult
            self.userInput = userInput
        }
    }
}
