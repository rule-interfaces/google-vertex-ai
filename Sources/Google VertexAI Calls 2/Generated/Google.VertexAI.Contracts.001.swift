public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct FeatureOnlineStore: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featureOnlineStoreId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func featureOnlineStore(_ featureOnlineStoreId: String) -> Google.VertexAI.Path.Project.Location.FeatureOnlineStore {
        .init(contract: contract, projectId: projectId, locationId: locationId, featureOnlineStoreId: featureOnlineStoreId)
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureOnlineStore {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStore {
        try await self.contract.projects.locations.featureOnlineStores.get(projectId: self.projectId, locationId: self.locationId, featureOnlineStoreId: self.featureOnlineStoreId)
    }

    public func update(
        _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureOnlineStores.update(projectId: self.projectId, locationId: self.locationId, featureOnlineStoreId: self.featureOnlineStoreId, query, request)
    }

    public func delete(force: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureOnlineStores.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.DeleteQuery(force: force)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featureOnlineStores.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featureOnlineStores.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.featureOnlineStores.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.TestIamPermissionsQuery(permissions: permissions)
        )
    }
}
