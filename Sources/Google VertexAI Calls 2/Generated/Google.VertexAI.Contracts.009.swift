public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStore {
    public struct FeatureView: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featureOnlineStoreId: String
        package let featureViewId: String
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStore {
    public func featureView(_ featureViewId: String) -> Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureView {
        .init(contract: contract, projectId: projectId, locationId: locationId, featureOnlineStoreId: featureOnlineStoreId, featureViewId: featureViewId)
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureView {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FeatureView {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.get(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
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
        serviceAgentType: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Update.ServiceAgentType? = nil,
        syncConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSyncConfig? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        vertexRagSource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewVertexRagSource? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.update(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Update(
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

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.DeleteQuery(fields: fields)
        )
    }

    public func directWrite(
        dataKeyAndFeatureValues: [Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDirectWriteRequestDataKeyAndFeatureValues],
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDirectWriteResponse {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.directWrite(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.DirectWriteQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.DirectWrite(dataKeyAndFeatureValues: dataKeyAndFeatureValues)
        )
    }

    public func fetchFeatureValues(
        fields: String? = nil,
        dataFormat: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.FetchFeatureValues.DataFormat? = nil,
        dataKey: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDataKey? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FetchFeatureValuesResponse {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.fetchFeatureValues(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.FetchFeatureValuesQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.FetchFeatureValues(dataFormat: dataFormat, dataKey: dataKey)
        )
    }

    public func generateFetchAccessToken(
        _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.GenerateFetchAccessTokenQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateFetchAccessTokenResponse {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.generateFetchAccessToken(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            query,
            request
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion, fields: fields)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func searchNearestEntities(
        query: Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQuery,
        fields: String? = nil,
        returnFullEntity: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SearchNearestEntitiesResponse {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.searchNearestEntities(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SearchNearestEntitiesQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SearchNearestEntities(query: query, returnFullEntity: returnFullEntity)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SetIamPolicyQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SetIamPolicy(policy: policy)
        )
    }

    public func sync(
        _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SyncQuery,
        _ request: JSON
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SyncFeatureViewResponse {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.sync(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            query,
            request
        )
    }

    public func testIamPermissions(permissions: [String]? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.TestIamPermissionsQuery(permissions: permissions, fields: fields)
        )
    }
}
