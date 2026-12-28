import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1StepStop: Hashable, Sendable, JSON.Coded {
        public var index: Int32?
        @Named("stepUsage")
        public var stepUsage: Google.VertexAI.GenaiVertexV1InteractionUsage?
        public var usage: Google.VertexAI.GenaiVertexV1InteractionUsage?

        public init(index: Int32? = nil, stepUsage: Google.VertexAI.GenaiVertexV1InteractionUsage? = nil, usage: Google.VertexAI.GenaiVertexV1InteractionUsage? = nil) {
            self.index = index
            self.stepUsage = stepUsage
            self.usage = usage
        }
    }
}
