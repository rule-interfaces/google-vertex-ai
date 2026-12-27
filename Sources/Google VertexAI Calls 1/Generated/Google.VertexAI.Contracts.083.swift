public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct SemanticGovernancePolicies: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var semanticGovernancePolicies: Google.VertexAI.Path.Project.Location.SemanticGovernancePolicies { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.SemanticGovernancePolicies {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSemanticGovernancePoliciesResponse {
        try await self.contract.projects.locations.semanticGovernancePolicies.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.CreateQuery,
        _ request: GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.semanticGovernancePolicies.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }
}
