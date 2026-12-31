import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct EvaluationMetric: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let evaluationMetricId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func evaluationMetric(_ evaluationMetricId: String) -> Google.VertexAI.Path.Project.Location.EvaluationMetric {
        .init(contract: contract, projectId: projectId, locationId: locationId, evaluationMetricId: evaluationMetricId)
    }
}

extension Google.VertexAI.Path.Project.Location.EvaluationMetric {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationMetric {
        try await self.contract.projects.locations.evaluationMetrics.get(
            projectId: self.projectId,
            locationId: self.locationId,
            evaluationMetricId: self.evaluationMetricId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.evaluationMetrics.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            evaluationMetricId: self.evaluationMetricId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.DeleteQuery(fields: fields)
        )
    }
}
