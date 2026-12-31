public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct Featurestores: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var featurestores: Google.VertexAI.Path.Project.Location.Featurestores { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Featurestores {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFeaturestoresResponse {
        try await self.contract.projects.locations.featurestores.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, readMask: readMask, fields: fields)
        )
    }

    public func create(
        featurestoreId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        onlineServingConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreOnlineServingConfig? = nil,
        onlineStorageTtlDays: Int32? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        state: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Create.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.CreateQuery(featurestoreId: featurestoreId, fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Create(
                createTime: createTime,
                encryptionSpec: encryptionSpec,
                etag: etag,
                labels: labels,
                name: name,
                onlineServingConfig: onlineServingConfig,
                onlineStorageTtlDays: onlineStorageTtlDays,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                state: state,
                updateTime: updateTime
            )
        )
    }

    public func searchFeatures(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        query: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SearchFeaturesResponse {
        try await self.contract.projects.locations.featurestores.searchFeatures(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.SearchFeaturesQuery(pageSize: pageSize, pageToken: pageToken, query: query, fields: fields)
        )
    }
}
