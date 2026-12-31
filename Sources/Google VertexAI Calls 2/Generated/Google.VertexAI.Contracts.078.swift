public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct MonitoredAgent: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let monitoredAgentId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func monitoredAgent(_ monitoredAgentId: String) -> Google.VertexAI.Path.Project.Location.MonitoredAgent {
        .init(contract: contract, projectId: projectId, locationId: locationId, monitoredAgentId: monitoredAgentId)
    }
}

extension Google.VertexAI.Path.Project.Location.MonitoredAgent {
    public func clearTrainingData(
        _ query: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Request.ClearTrainingDataQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.monitoredAgents.clearTrainingData(projectId: self.projectId, locationId: self.locationId, monitoredAgentId: self.monitoredAgentId, query, request)
    }

    public func disable(
        _ query: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Request.DisableQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.monitoredAgents.disable(projectId: self.projectId, locationId: self.locationId, monitoredAgentId: self.monitoredAgentId, query, request)
    }

    public func enable(
        _ query: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Request.EnableQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.monitoredAgents.enable(projectId: self.projectId, locationId: self.locationId, monitoredAgentId: self.monitoredAgentId, query, request)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1MonitoredAgent {
        try await self.contract.projects.locations.monitoredAgents.get(
            projectId: self.projectId,
            locationId: self.locationId,
            monitoredAgentId: self.monitoredAgentId,
            GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Request.GetQuery(fields: fields)
        )
    }
}
