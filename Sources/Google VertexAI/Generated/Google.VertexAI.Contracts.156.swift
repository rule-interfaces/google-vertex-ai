public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.PipelineJob {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let pipelineJobId: String
    }
}

extension Google.VertexAI.Path.PipelineJob {
    public var operations: Google.VertexAI.Path.PipelineJob.Operations { .init(contract: contract, pipelineJobId: pipelineJobId) }
}

extension Google.VertexAI.Path.PipelineJob.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.pipelineJobs.operations.list(
            pipelineJobId: self.pipelineJobId,
            GoogleVertexAIContracts7.PipelineJobs.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
