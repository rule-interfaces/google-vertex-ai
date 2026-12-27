public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Study.Trial {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let studyId: String
        package let trialId: String
    }
}

extension Google.VertexAI.Path.Study.Trial {
    public var operations: Google.VertexAI.Path.Study.Trial.Operations { .init(contract: contract, studyId: studyId, trialId: trialId) }
}

extension Google.VertexAI.Path.Study.Trial.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.studies.trials.operations.list(
            studyId: self.studyId,
            trialId: self.trialId,
            GoogleVertexAIContracts8.Studies.Trials.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
