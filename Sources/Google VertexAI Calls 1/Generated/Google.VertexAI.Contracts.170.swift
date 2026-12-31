public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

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
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FeatureGroup {
        try await self.contract.projects.locations.featureGroups.get(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        bigQuery: Google.VertexAI.GoogleCloudAiplatformV1FeatureGroupBigQuery? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        serviceAccountEmail: String? = nil,
        serviceAgentType: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Update.ServiceAgentType? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureGroups.update(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Update(
                bigQuery: bigQuery,
                createTime: createTime,
                description: description,
                etag: etag,
                labels: labels,
                name: name,
                serviceAccountEmail: serviceAccountEmail,
                serviceAgentType: serviceAgentType,
                updateTime: updateTime
            )
        )
    }

    public func delete(force: Bool? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureGroups.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.DeleteQuery(force: force, fields: fields)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featureGroups.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion, fields: fields)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featureGroups.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.SetIamPolicyQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.featureGroups.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.TestIamPermissionsQuery(permissions: permissions, fields: fields)
        )
    }
}
