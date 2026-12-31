public import Coder
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStore {
    public struct FeatureViews: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featureOnlineStoreId: String
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStore {
    public var featureViews: Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureViews {
        .init(contract: contract, projectId: projectId, locationId: locationId, featureOnlineStoreId: featureOnlineStoreId)
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureViews {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFeatureViewsResponse {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.list(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        featureViewId: String? = nil,
        runSyncImmediately: Bool? = nil,
        fields: String? = nil,
        bigQuerySource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigQuerySource? = nil,
        bigtableMetadata: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigtableMetadata? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        etag: String? = nil,
        featureRegistrySource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewFeatureRegistrySource? = nil,
        indexConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfig? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        optimizedConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewOptimizedConfig? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        serviceAccountEmail: String? = nil,
        serviceAgentType: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Create.ServiceAgentType? = nil,
        syncConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSyncConfig? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        vertexRagSource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewVertexRagSource? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.create(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.CreateQuery(featureViewId: featureViewId, runSyncImmediately: runSyncImmediately, fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Create(
                bigQuerySource: bigQuerySource,
                bigtableMetadata: bigtableMetadata,
                createTime: createTime,
                etag: etag,
                featureRegistrySource: featureRegistrySource,
                indexConfig: indexConfig,
                labels: labels,
                name: name,
                optimizedConfig: optimizedConfig,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                serviceAccountEmail: serviceAccountEmail,
                serviceAgentType: serviceAgentType,
                syncConfig: syncConfig,
                updateTime: updateTime,
                vertexRagSource: vertexRagSource
            )
        )
    }
}
