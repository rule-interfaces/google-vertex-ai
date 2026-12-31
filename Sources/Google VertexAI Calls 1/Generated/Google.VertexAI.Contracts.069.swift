public import Coder
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct MetadataStores: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var metadataStores: Google.VertexAI.Path.Project.Location.MetadataStores { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.MetadataStores {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListMetadataStoresResponse {
        try await self.contract.projects.locations.metadataStores.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        metadataStoreId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dataplexConfig: Google.VertexAI.GoogleCloudAiplatformV1MetadataStoreDataplexConfig? = nil,
        description: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        name: String? = nil,
        state: Google.VertexAI.GoogleCloudAiplatformV1MetadataStoreMetadataStoreState? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.metadataStores.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.CreateQuery(metadataStoreId: metadataStoreId, fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.Create(
                createTime: createTime,
                dataplexConfig: dataplexConfig,
                description: description,
                encryptionSpec: encryptionSpec,
                name: name,
                state: state,
                updateTime: updateTime
            )
        )
    }
}
