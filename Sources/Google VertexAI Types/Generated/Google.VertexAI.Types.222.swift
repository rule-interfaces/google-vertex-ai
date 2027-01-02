public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1StepStart: Hashable, Sendable, JSON.Coded {
        public var index: Int32?
        public var step: Google.VertexAI.GenaiVertexV1Step?

        @inline(never)
        public init(index: Int32? = nil, step: Google.VertexAI.GenaiVertexV1Step? = nil) {
            self.index = index
            self.step = step
        }
    }
}
