public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CodeExecutionCallStep: Hashable, Sendable, JSON.Coded {
        public var arguments: Google.VertexAI.GenaiVertexV1CodeExecutionCallStepCodeExecutionCallStepArguments?

        public init(arguments: Google.VertexAI.GenaiVertexV1CodeExecutionCallStepCodeExecutionCallStepArguments? = nil) {
            self.arguments = arguments
        }
    }
}
