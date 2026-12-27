public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct SemanticGovernancePolicy: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let semanticGovernancePolicyId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func semanticGovernancePolicy(_ semanticGovernancePolicyId: String) -> Google.VertexAI.Path.Project.Location.SemanticGovernancePolicy {
        .init(contract: contract, projectId: projectId, locationId: locationId, semanticGovernancePolicyId: semanticGovernancePolicyId)
    }
}

extension Google.VertexAI.Path.Project.Location.SemanticGovernancePolicy {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicy {
        try await self.contract.projects.locations.semanticGovernancePolicies.get(projectId: self.projectId, locationId: self.locationId, semanticGovernancePolicyId: self.semanticGovernancePolicyId)
    }

    public func update(
        _ query: GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.semanticGovernancePolicies.update(
            projectId: self.projectId,
            locationId: self.locationId,
            semanticGovernancePolicyId: self.semanticGovernancePolicyId,
            query,
            request
        )
    }

    public func delete(etag: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.semanticGovernancePolicies.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            semanticGovernancePolicyId: self.semanticGovernancePolicyId,
            GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.DeleteQuery(etag: etag)
        )
    }
}
