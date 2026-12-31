public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7

extension Google.VertexAI.Path.HyperparameterTuningJob {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let hyperparameterTuningJobId: String
    }
}

extension Google.VertexAI.Path.HyperparameterTuningJob {
    public var operations: Google.VertexAI.Path.HyperparameterTuningJob.Operations { .init(contract: contract, hyperparameterTuningJobId: hyperparameterTuningJobId) }
}

extension Google.VertexAI.Path.HyperparameterTuningJob.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.hyperparameterTuningJobs.operations.list(
            hyperparameterTuningJobId: self.hyperparameterTuningJobId,
            GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
