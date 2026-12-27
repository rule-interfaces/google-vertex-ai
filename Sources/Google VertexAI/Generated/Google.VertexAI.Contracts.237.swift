public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.TuningJob {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let tuningJobId: String
    }
}

extension Google.VertexAI.Path.TuningJob {
    public var operations: Google.VertexAI.Path.TuningJob.Operations { .init(contract: contract, tuningJobId: tuningJobId) }
}

extension Google.VertexAI.Path.TuningJob.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.tuningJobs.operations.list(
            tuningJobId: self.tuningJobId,
            GoogleVertexAIContracts8.TuningJobs.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
