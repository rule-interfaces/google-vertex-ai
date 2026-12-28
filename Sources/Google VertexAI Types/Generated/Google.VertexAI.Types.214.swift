public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1StepList: Hashable, Sendable, JSON.Coded {
        public var steps: [Google.VertexAI.GenaiVertexV1Step]?

        public init(steps: [Google.VertexAI.GenaiVertexV1Step]? = nil) {
            self.steps = steps
        }
    }
}
