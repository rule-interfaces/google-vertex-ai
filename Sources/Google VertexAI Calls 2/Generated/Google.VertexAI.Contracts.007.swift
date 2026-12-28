public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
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
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FeatureView {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.get(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId
        )
    }

    public func update(
        _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.update(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            query,
            request
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId
        )
    }

    public func directWrite(
        dataKeyAndFeatureValues: [Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDirectWriteRequestDataKeyAndFeatureValues]
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDirectWriteResponse {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.directWrite(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.DirectWrite(dataKeyAndFeatureValues: dataKeyAndFeatureValues)
        )
    }

    public func fetchFeatureValues(
        dataFormat: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.FetchFeatureValues.DataFormat? = nil,
        dataKey: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDataKey? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FetchFeatureValuesResponse {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.fetchFeatureValues(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.FetchFeatureValues(dataFormat: dataFormat, dataKey: dataKey)
        )
    }

    public func generateFetchAccessToken(_ request: JSON) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateFetchAccessTokenResponse {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.generateFetchAccessToken(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            request
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func searchNearestEntities(
        query: Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQuery,
        returnFullEntity: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SearchNearestEntitiesResponse {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.searchNearestEntities(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SearchNearestEntities(query: query, returnFullEntity: returnFullEntity)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SetIamPolicy(policy: policy)
        )
    }

    public func sync(_ request: JSON) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SyncFeatureViewResponse {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.sync(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            request
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.featureOnlineStores.featureViews.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            featureViewId: self.featureViewId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.TestIamPermissionsQuery(permissions: permissions)
        )
    }
}
