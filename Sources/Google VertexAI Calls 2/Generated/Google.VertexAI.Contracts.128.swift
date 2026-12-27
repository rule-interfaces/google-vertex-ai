public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct Schedule: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let scheduleId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func schedule(_ scheduleId: String) -> Google.VertexAI.Path.Project.Location.Schedule { .init(contract: contract, projectId: projectId, locationId: locationId, scheduleId: scheduleId) }
}

extension Google.VertexAI.Path.Project.Location.Schedule {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Schedule {
        try await self.contract.projects.locations.schedules.get(projectId: self.projectId, locationId: self.locationId, scheduleId: self.scheduleId)
    }

    public func update(
        _ query: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Schedule {
        try await self.contract.projects.locations.schedules.update(projectId: self.projectId, locationId: self.locationId, scheduleId: self.scheduleId, query, request)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.schedules.delete(projectId: self.projectId, locationId: self.locationId, scheduleId: self.scheduleId)
    }

    public func pause(_ request: JSON) async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.schedules.pause(projectId: self.projectId, locationId: self.locationId, scheduleId: self.scheduleId, request)
    }

    public func resume(catchUp: Bool? = nil) async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.schedules.resume(
            projectId: self.projectId,
            locationId: self.locationId,
            scheduleId: self.scheduleId,
            GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Resume(catchUp: catchUp)
        )
    }
}
