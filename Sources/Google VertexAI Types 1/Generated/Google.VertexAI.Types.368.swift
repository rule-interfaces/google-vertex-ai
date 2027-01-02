import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CodeMenderAgentConfigSessionConfig: Hashable, Sendable, JSON.Coded {
        @Named("maxRounds")
        public var maxRounds: Int32?

        public init(maxRounds: Int32? = nil) {
            self.maxRounds = maxRounds
        }
    }
}
