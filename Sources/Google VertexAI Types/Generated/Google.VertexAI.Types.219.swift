public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1StepDelta: Hashable, Sendable, JSON.Coded {
        public var delta: Google.VertexAI.GenaiVertexV1StepDeltaData?
        public var index: Int32?

        @inline(never)
        public init(delta: Google.VertexAI.GenaiVertexV1StepDeltaData? = nil, index: Int32? = nil) {
            self.delta = delta
            self.index = index
        }
    }
}
