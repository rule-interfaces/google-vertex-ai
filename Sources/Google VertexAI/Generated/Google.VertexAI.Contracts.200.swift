public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.ServingProfile {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let servingProfileId: String
    }
}

extension Google.VertexAI.Path.ServingProfile {
    public var operations: Google.VertexAI.Path.ServingProfile.Operations { .init(contract: contract, servingProfileId: servingProfileId) }
}

extension Google.VertexAI.Path.ServingProfile.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.servingProfiles.operations.list(
            servingProfileId: self.servingProfileId,
            GoogleVertexAIContracts8.ServingProfiles.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
