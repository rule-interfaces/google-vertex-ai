public import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct Agent: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let agentId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func agent(_ agentId: String) -> Google.VertexAI.Path.Project.Location.Agent { .init(contract: contract, projectId: projectId, locationId: locationId, agentId: agentId) }
}

extension Google.VertexAI.Path.Project.Location.Agent {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Agent {
        try await self.contract.projects.locations.agents.get(projectId: self.projectId, locationId: self.locationId, agentId: self.agentId)
    }

    public func update(
        _ query: GoogleVertexAIContracts1.Projects.Locations.Agents.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts1.Projects.Locations.Agents.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.agents.update(projectId: self.projectId, locationId: self.locationId, agentId: self.agentId, query, request)
    }

    public func delete(force: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.agents.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            agentId: self.agentId,
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.DeleteQuery(force: force)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.agents.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            agentId: self.agentId,
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.agents.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            agentId: self.agentId,
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.agents.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            agentId: self.agentId,
            GoogleVertexAIContracts1.Projects.Locations.Agents.Request.TestIamPermissionsQuery(permissions: permissions)
        )
    }
}
