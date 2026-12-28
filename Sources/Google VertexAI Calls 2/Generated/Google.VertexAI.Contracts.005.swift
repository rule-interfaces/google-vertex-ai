public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct FeatureGroup: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featureGroupId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func featureGroup(_ featureGroupId: String) -> Google.VertexAI.Path.Project.Location.FeatureGroup {
        .init(contract: contract, projectId: projectId, locationId: locationId, featureGroupId: featureGroupId)
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureGroup {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FeatureGroup {
        try await self.contract.projects.locations.featureGroups.get(projectId: self.projectId, locationId: self.locationId, featureGroupId: self.featureGroupId)
    }

    public func update(
        _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureGroups.update(projectId: self.projectId, locationId: self.locationId, featureGroupId: self.featureGroupId, query, request)
    }

    public func delete(force: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureGroups.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.DeleteQuery(force: force)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featureGroups.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featureGroups.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.featureGroups.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.TestIamPermissionsQuery(permissions: permissions)
        )
    }
}
