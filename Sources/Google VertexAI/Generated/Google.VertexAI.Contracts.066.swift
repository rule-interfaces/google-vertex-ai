public import Byte
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router

extension Google.VertexAI.Path.Endpoint.Chat {
    public struct Completions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let endpointId: String
    }
}

extension Google.VertexAI.Path.Endpoint.Chat {
    public var completions: Google.VertexAI.Path.Endpoint.Chat.Completions { .init(contract: contract, endpointId: endpointId) }
}

extension Google.VertexAI.Path.Endpoint.Chat.Completions {
    public func create(_ request: HTTP.Body.Media) async throws(Google.VertexAI.Failure) -> [Byte] { try await self.contract.endpoints.chat.completions.create(endpointId: self.endpointId, request) }
}
