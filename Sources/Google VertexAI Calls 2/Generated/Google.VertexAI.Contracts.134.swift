public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9

extension Google.VertexAI.Path.Project.Location.Schedule {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let scheduleId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Schedule {
    public var operations: Google.VertexAI.Path.Project.Location.Schedule.Operations { .init(contract: contract, projectId: projectId, locationId: locationId, scheduleId: scheduleId) }
}

extension Google.VertexAI.Path.Project.Location.Schedule.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.schedules.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            scheduleId: self.scheduleId,
            GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
