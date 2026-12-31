import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct EvaluationItem: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let evaluationItemId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func evaluationItem(_ evaluationItemId: String) -> Google.VertexAI.Path.Project.Location.EvaluationItem {
        .init(contract: contract, projectId: projectId, locationId: locationId, evaluationItemId: evaluationItemId)
    }
}

extension Google.VertexAI.Path.Project.Location.EvaluationItem {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationItem {
        try await self.contract.projects.locations.evaluationItems.get(
            projectId: self.projectId,
            locationId: self.locationId,
            evaluationItemId: self.evaluationItemId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.evaluationItems.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            evaluationItemId: self.evaluationItemId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.DeleteQuery(fields: fields)
        )
    }
}
