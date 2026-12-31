public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9

extension Google.VertexAI.Path.Project.Location.TuningJob {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let tuningJobId: String
    }
}

extension Google.VertexAI.Path.Project.Location.TuningJob {
    public var operations: Google.VertexAI.Path.Project.Location.TuningJob.Operations { .init(contract: contract, projectId: projectId, locationId: locationId, tuningJobId: tuningJobId) }
}

extension Google.VertexAI.Path.Project.Location.TuningJob.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.tuningJobs.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            tuningJobId: self.tuningJobId,
            GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
