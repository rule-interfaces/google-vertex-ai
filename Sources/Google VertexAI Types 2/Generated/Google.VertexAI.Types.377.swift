import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ToolChoiceConfig: Hashable, Sendable, JSON.Coded {
        @Named("allowedTools")
        public var allowedTools: Google.VertexAI.GenaiVertexV1AllowedTools?

        public init(allowedTools: Google.VertexAI.GenaiVertexV1AllowedTools? = nil) {
            self.allowedTools = allowedTools
        }
    }
}
