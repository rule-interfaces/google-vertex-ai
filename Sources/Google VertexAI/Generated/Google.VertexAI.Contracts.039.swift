public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct TrainingPipeline: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let trainingPipelineId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func trainingPipeline(_ trainingPipelineId: String) -> Google.VertexAI.Path.Project.Location.TrainingPipeline {
        .init(contract: contract, projectId: projectId, locationId: locationId, trainingPipelineId: trainingPipelineId)
    }
}

extension Google.VertexAI.Path.Project.Location.TrainingPipeline {
    public func cancel(_ request: JSON) async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.trainingPipelines.cancel(projectId: self.projectId, locationId: self.locationId, trainingPipelineId: self.trainingPipelineId, request)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TrainingPipeline {
        try await self.contract.projects.locations.trainingPipelines.get(
            projectId: self.projectId,
            locationId: self.locationId,
            trainingPipelineId: self.trainingPipelineId,
            GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.trainingPipelines.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            trainingPipelineId: self.trainingPipelineId,
            GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.DeleteQuery(fields: fields)
        )
    }
}
