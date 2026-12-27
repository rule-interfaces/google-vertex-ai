public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path {
    public struct BatchPredictionJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var batchPredictionJobs: Google.VertexAI.Path.BatchPredictionJobs { .init(contract: contract) }
}

extension Google.VertexAI.Path.BatchPredictionJobs {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        parent: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListBatchPredictionJobsResponse {
        try await self.contract.batchPredictionJobs.list(
            GoogleVertexAIContracts6.BatchPredictionJobs.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, parent: parent, readMask: readMask)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts6.BatchPredictionJobs.Request.CreateQuery,
        _ request: GoogleVertexAIContracts6.BatchPredictionJobs.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJob {
        try await self.contract.batchPredictionJobs.create(query, request)
    }
}
