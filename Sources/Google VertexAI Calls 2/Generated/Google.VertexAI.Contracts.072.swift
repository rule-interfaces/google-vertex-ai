public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9

extension Google.VertexAI.Path.Project.Location.Model {
    public struct Evaluation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let modelId: String
        package let evaluationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Model {
    public func evaluation(_ evaluationId: String) -> Google.VertexAI.Path.Project.Location.Model.Evaluation {
        .init(contract: contract, projectId: projectId, locationId: locationId, modelId: modelId, evaluationId: evaluationId)
    }
}

extension Google.VertexAI.Path.Project.Location.Model.Evaluation {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluation {
        try await self.contract.projects.locations.models.evaluations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            evaluationId: self.evaluationId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request.GetQuery(fields: fields)
        )
    }
}
