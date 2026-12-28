import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1InteractionStreamingEvent: Hashable, Sendable, JSON.Coded {
        @Named("errorEvent")
        public var errorEvent: Google.VertexAI.GenaiVertexV1ErrorEvent?
        @Named("eventId")
        public var eventId: String?
        @Named("interactionCompletedEvent")
        public var interactionCompletedEvent: Google.VertexAI.GenaiVertexV1InteractionCompletedSseEvent?
        @Named("interactionCreatedEvent")
        public var interactionCreatedEvent: Google.VertexAI.GenaiVertexV1InteractionCreatedSseEvent?
        @Named("interactionStatusUpdate")
        public var interactionStatusUpdate: Google.VertexAI.GenaiVertexV1InteractionStatusUpdate?
        @Named("stepDelta")
        public var stepDelta: Google.VertexAI.GenaiVertexV1StepDelta?
        @Named("stepStart")
        public var stepStart: Google.VertexAI.GenaiVertexV1StepStart?
        @Named("stepStop")
        public var stepStop: Google.VertexAI.GenaiVertexV1StepStop?

        @inline(never)
        public init(
            errorEvent: Google.VertexAI.GenaiVertexV1ErrorEvent? = nil,
            eventId: String? = nil,
            interactionCompletedEvent: Google.VertexAI.GenaiVertexV1InteractionCompletedSseEvent? = nil,
            interactionCreatedEvent: Google.VertexAI.GenaiVertexV1InteractionCreatedSseEvent? = nil,
            interactionStatusUpdate: Google.VertexAI.GenaiVertexV1InteractionStatusUpdate? = nil,
            stepDelta: Google.VertexAI.GenaiVertexV1StepDelta? = nil,
            stepStart: Google.VertexAI.GenaiVertexV1StepStart? = nil,
            stepStop: Google.VertexAI.GenaiVertexV1StepStop? = nil
        ) {
            self.errorEvent = errorEvent
            self.eventId = eventId
            self.interactionCompletedEvent = interactionCompletedEvent
            self.interactionCreatedEvent = interactionCreatedEvent
            self.interactionStatusUpdate = interactionStatusUpdate
            self.stepDelta = stepDelta
            self.stepStart = stepStart
            self.stepStop = stepStop
        }
    }
}
