public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.CustomJob {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let customJobId: String
    }
}

extension Google.VertexAI.Path.CustomJob {
    public var operations: Google.VertexAI.Path.CustomJob.Operations { .init(contract: contract, customJobId: customJobId) }
}

extension Google.VertexAI.Path.CustomJob.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.customJobs.operations.list(
            customJobId: self.customJobId,
            GoogleVertexAIContracts6.CustomJobs.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
