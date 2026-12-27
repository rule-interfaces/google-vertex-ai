public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.SemanticGovernancePolicy {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let semanticGovernancePolicyId: String
    }
}

extension Google.VertexAI.Path.Project.Location.SemanticGovernancePolicy {
    public var operations: Google.VertexAI.Path.Project.Location.SemanticGovernancePolicy.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, semanticGovernancePolicyId: semanticGovernancePolicyId)
    }
}

extension Google.VertexAI.Path.Project.Location.SemanticGovernancePolicy.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.semanticGovernancePolicies.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            semanticGovernancePolicyId: self.semanticGovernancePolicyId,
            GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess
            )
        )
    }
}
