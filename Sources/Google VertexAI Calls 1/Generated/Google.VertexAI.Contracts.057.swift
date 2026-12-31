public import Coder
import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import IETF_RFC_3339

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
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEvaluationMetricsResponse {
        try await self.contract.projects.locations.evaluationMetrics.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        evaluationMetricId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        gcsUri: String? = nil,
        labels: [String: String]? = nil,
        metric: Google.VertexAI.Indirect<Google.VertexAI.GoogleCloudAiplatformV1Metric>? = nil,
        name: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationMetric {
        try await self.contract.projects.locations.evaluationMetrics.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.CreateQuery(evaluationMetricId: evaluationMetricId, fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.Create(
                createTime: createTime,
                description: description,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                gcsUri: gcsUri,
                labels: labels,
                metric: metric,
                name: name,
                updateTime: updateTime
            )
        )
    }
}
