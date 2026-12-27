public import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct SemanticGovernancePolicyEngine: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var semanticGovernancePolicyEngine: Google.VertexAI.Path.Project.Location.SemanticGovernancePolicyEngine { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.SemanticGovernancePolicyEngine {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyEngine {
        try await self.contract.projects.locations.semanticGovernancePolicyEngine.get(projectId: self.projectId, locationId: self.locationId)
    }

    public func update(
        _ query: GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.semanticGovernancePolicyEngine.update(projectId: self.projectId, locationId: self.locationId, query, request)
    }

    public func deprovision(force: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.semanticGovernancePolicyEngine.deprovision(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Deprovision(force: force)
        )
    }
}
