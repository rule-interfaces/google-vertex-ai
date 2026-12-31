public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Calls_2
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.Schedule {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let scheduleId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Schedule {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.Schedule.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, scheduleId: scheduleId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Project.Location.Schedule.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.schedules.operations.cancel(projectId: self.projectId, locationId: self.locationId, scheduleId: self.scheduleId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.schedules.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            scheduleId: self.scheduleId,
            operationId: self.operationId,
            GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.schedules.operations.delete(projectId: self.projectId, locationId: self.locationId, scheduleId: self.scheduleId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.schedules.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            scheduleId: self.scheduleId,
            operationId: self.operationId,
            GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
