public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1

extension Google.VertexAI.Path.Project.Location.Model.Evaluation {
    public struct Slice: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let modelId: String
        package let evaluationId: String
        package let sliceId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Model.Evaluation {
    public func slice(_ sliceId: String) -> Google.VertexAI.Path.Project.Location.Model.Evaluation.Slice {
        .init(contract: contract, projectId: projectId, locationId: locationId, modelId: modelId, evaluationId: evaluationId, sliceId: sliceId)
    }
}

extension Google.VertexAI.Path.Project.Location.Model.Evaluation.Slice {
    public func batchImport(
        evaluatedAnnotations: [Google.VertexAI.GoogleCloudAiplatformV1EvaluatedAnnotation],
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchImportEvaluatedAnnotationsResponse {
        try await self.contract.projects.locations.models.evaluations.slices.batchImport(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            evaluationId: self.evaluationId,
            sliceId: self.sliceId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request.BatchImportQuery(fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request.BatchImport(evaluatedAnnotations: evaluatedAnnotations)
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSlice {
        try await self.contract.projects.locations.models.evaluations.slices.get(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            evaluationId: self.evaluationId,
            sliceId: self.sliceId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request.GetQuery(fields: fields)
        )
    }
}
