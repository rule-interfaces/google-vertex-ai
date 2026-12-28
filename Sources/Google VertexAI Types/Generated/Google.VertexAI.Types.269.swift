public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1DynamicAgentConfig: Hashable, Sendable, JSON.Coded {
        public var config: Google.VertexAI.GenaiVertexV1Struct?

        public init(config: Google.VertexAI.GenaiVertexV1Struct? = nil) {
            self.config = config
        }
    }
}
