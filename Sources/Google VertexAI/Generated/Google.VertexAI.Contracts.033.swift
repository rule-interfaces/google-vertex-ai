public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path {
    public struct BatchPredictionJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let batchPredictionJobId: String
    }
}

extension Google.VertexAI.Path {
    public func batchPredictionJob(_ batchPredictionJobId: String) -> Google.VertexAI.Path.BatchPredictionJob { .init(contract: contract, batchPredictionJobId: batchPredictionJobId) }
}

extension Google.VertexAI.Path.BatchPredictionJob {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJob {
        try await self.contract.batchPredictionJobs.get(batchPredictionJobId: self.batchPredictionJobId)
    }
}
