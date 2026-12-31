public import Coder
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct FeatureOnlineStores: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var featureOnlineStores: Google.VertexAI.Path.Project.Location.FeatureOnlineStores { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStores {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFeatureOnlineStoresResponse {
        try await self.contract.projects.locations.featureOnlineStores.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        featureOnlineStoreId: String? = nil,
        fields: String? = nil,
        bigtable: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreBigtable? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dedicatedServingEndpoint: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreDedicatedServingEndpoint? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        optimized: JSON? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        state: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Create.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureOnlineStores.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.CreateQuery(featureOnlineStoreId: featureOnlineStoreId, fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Create(
                bigtable: bigtable,
                createTime: createTime,
                dedicatedServingEndpoint: dedicatedServingEndpoint,
                encryptionSpec: encryptionSpec,
                etag: etag,
                labels: labels,
                name: name,
                optimized: optimized,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                state: state,
                updateTime: updateTime
            )
        )
    }
}
