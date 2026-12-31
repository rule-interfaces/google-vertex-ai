public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9

extension Google.VertexAI.Path.Project.Location.Model {
    public struct Evaluations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let modelId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Model {
    public var evaluations: Google.VertexAI.Path.Project.Location.Model.Evaluations { .init(contract: contract, projectId: projectId, locationId: locationId, modelId: modelId) }
}

extension Google.VertexAI.Path.Project.Location.Model.Evaluations {
    public func `import`(
        modelEvaluation: Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluation,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluation {
        try await self.contract.projects.locations.models.evaluations.`import`(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request.ImportQuery(fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request.Import(modelEvaluation: modelEvaluation)
        )
    }

    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListModelEvaluationsResponse {
        try await self.contract.projects.locations.models.evaluations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, readMask: readMask, fields: fields)
        )
    }
}
