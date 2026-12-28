public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1InteractionCompletedSseEvent: Hashable, Sendable, JSON.Coded {
        public var interaction: Google.VertexAI.GenaiVertexV1Interaction?

        @inline(never)
        public init(interaction: Google.VertexAI.GenaiVertexV1Interaction? = nil) {
            self.interaction = interaction
        }
    }
}
