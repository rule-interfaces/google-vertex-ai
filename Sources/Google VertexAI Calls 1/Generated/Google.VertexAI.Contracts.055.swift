public import Coder
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct EvaluationItems: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var evaluationItems: Google.VertexAI.Path.Project.Location.EvaluationItems { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.EvaluationItems {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEvaluationItemsResponse {
        try await self.contract.projects.locations.evaluationItems.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        evaluationItemType: GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.Create.EvaluationItemType? = nil,
        evaluationRequest: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRequest? = nil,
        evaluationResponse: Google.VertexAI.GoogleCloudAiplatformV1EvaluationResult? = nil,
        gcsUri: String? = nil,
        labels: [String: String]? = nil,
        metadata: JSON? = nil,
        name: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationItem {
        try await self.contract.projects.locations.evaluationItems.create(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.createRequest(
                createTime: createTime,
                displayName: displayName,
                error: error,
                evaluationItemType: evaluationItemType,
                evaluationRequest: evaluationRequest,
                evaluationResponse: evaluationResponse,
                gcsUri: gcsUri,
                labels: labels,
                metadata: metadata,
                name: name
            )
        )
    }

    @inline(never)
    private static func createRequest(
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        error: Google.VertexAI.GoogleRpcStatus? = nil,
        evaluationItemType: GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.Create.EvaluationItemType? = nil,
        evaluationRequest: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRequest? = nil,
        evaluationResponse: Google.VertexAI.GoogleCloudAiplatformV1EvaluationResult? = nil,
        gcsUri: String? = nil,
        labels: [String: String]? = nil,
        metadata: JSON? = nil,
        name: String? = nil
    ) -> GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.Create {
        GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.Create(
            createTime: createTime,
            displayName: displayName,
            error: error,
            evaluationItemType: evaluationItemType,
            evaluationRequest: evaluationRequest,
            evaluationResponse: evaluationResponse,
            gcsUri: gcsUri,
            labels: labels,
            metadata: metadata,
            name: name
        )
    }
}
