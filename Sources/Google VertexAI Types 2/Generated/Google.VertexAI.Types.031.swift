import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1CreateDecisionResponse: Hashable, Sendable, JSON.Coded {
        public var answers: [String: Google.VertexAI.GenaiVertexV1CreateDecisionResponseAnswer]?
        @Named("promptFeedback")
        public var promptFeedback: Google.VertexAI.GenaiVertexV1CreateDecisionResponsePromptFeedback?
        public var usage: Google.VertexAI.GenaiVertexV1InteractionUsage?

        public init(
            answers: [String: Google.VertexAI.GenaiVertexV1CreateDecisionResponseAnswer]? = nil,
            promptFeedback: Google.VertexAI.GenaiVertexV1CreateDecisionResponsePromptFeedback? = nil,
            usage: Google.VertexAI.GenaiVertexV1InteractionUsage? = nil
        ) {
            self.answers = answers
            self.promptFeedback = promptFeedback
            self.usage = usage
        }
    }
}
