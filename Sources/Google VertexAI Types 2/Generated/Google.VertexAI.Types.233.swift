public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ErrorEvent: Hashable, Sendable, JSON.Coded {
        public var error: Google.VertexAI.GenaiVertexV1Error?

        public init(error: Google.VertexAI.GenaiVertexV1Error? = nil) {
            self.error = error
        }
    }
}
