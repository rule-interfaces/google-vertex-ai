public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.SpecialistPool {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let specialistPoolId: String
    }
}

extension Google.VertexAI.Path.SpecialistPool {
    public var operations: Google.VertexAI.Path.SpecialistPool.Operations { .init(contract: contract, specialistPoolId: specialistPoolId) }
}

extension Google.VertexAI.Path.SpecialistPool.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.specialistPools.operations.list(
            specialistPoolId: self.specialistPoolId,
            GoogleVertexAIContracts8.SpecialistPools.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
