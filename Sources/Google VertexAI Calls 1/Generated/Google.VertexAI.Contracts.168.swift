public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct EvaluationSet: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let evaluationSetId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func evaluationSet(_ evaluationSetId: String) -> Google.VertexAI.Path.Project.Location.EvaluationSet {
        .init(contract: contract, projectId: projectId, locationId: locationId, evaluationSetId: evaluationSetId)
    }
}

extension Google.VertexAI.Path.Project.Location.EvaluationSet {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationSet {
        try await self.contract.projects.locations.evaluationSets.get(projectId: self.projectId, locationId: self.locationId, evaluationSetId: self.evaluationSetId)
    }

    public func update(
        _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationSet {
        try await self.contract.projects.locations.evaluationSets.update(projectId: self.projectId, locationId: self.locationId, evaluationSetId: self.evaluationSetId, query, request)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.evaluationSets.delete(projectId: self.projectId, locationId: self.locationId, evaluationSetId: self.evaluationSetId)
    }
}
