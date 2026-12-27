public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct EvaluationMetrics: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var evaluationMetrics: Google.VertexAI.Path.Project.Location.EvaluationMetrics { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.EvaluationMetrics {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEvaluationMetricsResponse {
        try await self.contract.projects.locations.evaluationMetrics.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.CreateQuery,
        _ request: GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationMetric {
        try await self.contract.projects.locations.evaluationMetrics.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }
}
