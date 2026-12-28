public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct Models: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var models: Google.VertexAI.Path.Project.Location.Models { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Models {
    public func copy(
        sourceModel: String,
        customServiceAccount: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        modelId: String? = nil,
        parentModel: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.models.copy(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.Copy(
                sourceModel: sourceModel,
                customServiceAccount: customServiceAccount,
                encryptionSpec: encryptionSpec,
                modelId: modelId,
                parentModel: parentModel
            )
        )
    }

    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListModelsResponse {
        try await self.contract.projects.locations.models.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, readMask: readMask)
        )
    }

    public func upload(
        model: Google.VertexAI.GoogleCloudAiplatformV1Model,
        modelId: String? = nil,
        parentModel: String? = nil,
        serviceAccount: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.models.upload(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.uploadRequest(model: model, modelId: modelId, parentModel: parentModel, serviceAccount: serviceAccount)
        )
    }

    @inline(never)
    private static func uploadRequest(
        model: Google.VertexAI.GoogleCloudAiplatformV1Model,
        modelId: String? = nil,
        parentModel: String? = nil,
        serviceAccount: String? = nil
    ) -> GoogleVertexAIContracts4.Projects.Locations.Models.Request.Upload {
        GoogleVertexAIContracts4.Projects.Locations.Models.Request.Upload(model: model, modelId: modelId, parentModel: parentModel, serviceAccount: serviceAccount)
    }
}
