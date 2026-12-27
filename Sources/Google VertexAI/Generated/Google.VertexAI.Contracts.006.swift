public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.Study.Trial {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let studyId: String
        package let trialId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Study.Trial {
    public var operations: Google.VertexAI.Path.Project.Location.Study.Trial.Operations { .init(contract: contract, projectId: projectId, locationId: locationId, studyId: studyId, trialId: trialId) }
}

extension Google.VertexAI.Path.Project.Location.Study.Trial.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.studies.trials.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            studyId: self.studyId,
            trialId: self.trialId,
            GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess
            )
        )
    }
}
