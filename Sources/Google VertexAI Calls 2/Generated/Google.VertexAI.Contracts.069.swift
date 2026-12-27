public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.Model.Evaluation {
    public struct Slices: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let modelId: String
        package let evaluationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Model.Evaluation {
    public var slices: Google.VertexAI.Path.Project.Location.Model.Evaluation.Slices {
        .init(contract: contract, projectId: projectId, locationId: locationId, modelId: modelId, evaluationId: evaluationId)
    }
}

extension Google.VertexAI.Path.Project.Location.Model.Evaluation.Slices {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListModelEvaluationSlicesResponse {
        try await self.contract.projects.locations.models.evaluations.slices.list(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            evaluationId: self.evaluationId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, readMask: readMask)
        )
    }
}
