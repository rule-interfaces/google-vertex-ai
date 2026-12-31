public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7

extension Google.VertexAI.Path.NotebookExecutionJob {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let notebookExecutionJobId: String
    }
}

extension Google.VertexAI.Path.NotebookExecutionJob {
    public var operations: Google.VertexAI.Path.NotebookExecutionJob.Operations { .init(contract: contract, notebookExecutionJobId: notebookExecutionJobId) }
}

extension Google.VertexAI.Path.NotebookExecutionJob.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.notebookExecutionJobs.operations.list(
            notebookExecutionJobId: self.notebookExecutionJobId,
            GoogleVertexAIContracts7.NotebookExecutionJobs.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
