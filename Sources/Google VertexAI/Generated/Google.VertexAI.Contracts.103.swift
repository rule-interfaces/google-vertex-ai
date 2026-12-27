public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path {
    public struct Interaction: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let interactionId: String
    }
}

extension Google.VertexAI.Path {
    public func interaction(_ interactionId: String) -> Google.VertexAI.Path.Interaction { .init(contract: contract, interactionId: interactionId) }
}

extension Google.VertexAI.Path.Interaction {
    public func cancel() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1Interaction { try await self.contract.interactions.cancel(interactionId: self.interactionId) }

    public func poll(lastEventId: String? = nil, stream: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1Interaction {
        try await self.contract.interactions.poll(interactionId: self.interactionId, GoogleVertexAIContracts7.Interactions.Request.PollQuery(lastEventId: lastEventId, stream: stream))
    }

    public func stream(lastEventId: String? = nil, stream: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1InteractionStreamingEvent {
        try await self.contract.interactions.stream(interactionId: self.interactionId, GoogleVertexAIContracts7.Interactions.Request.StreamQuery(lastEventId: lastEventId, stream: stream))
    }
}
