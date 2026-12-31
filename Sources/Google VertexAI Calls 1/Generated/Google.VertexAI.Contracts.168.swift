import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct EvaluationRun: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let evaluationRunId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func evaluationRun(_ evaluationRunId: String) -> Google.VertexAI.Path.Project.Location.EvaluationRun {
        .init(contract: contract, projectId: projectId, locationId: locationId, evaluationRunId: evaluationRunId)
    }
}

extension Google.VertexAI.Path.Project.Location.EvaluationRun {
    public func cancel(_ request: JSON) async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.evaluationRuns.cancel(projectId: self.projectId, locationId: self.locationId, evaluationRunId: self.evaluationRunId, request)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationRun {
        try await self.contract.projects.locations.evaluationRuns.get(
            projectId: self.projectId,
            locationId: self.locationId,
            evaluationRunId: self.evaluationRunId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.evaluationRuns.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            evaluationRunId: self.evaluationRunId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.DeleteQuery(fields: fields)
        )
    }
}
