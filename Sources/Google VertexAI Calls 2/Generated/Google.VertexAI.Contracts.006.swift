public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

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
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStore {
        try await self.contract.projects.locations.featureOnlineStores.get(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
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
        state: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Update.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureOnlineStores.update(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Update(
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

    public func delete(force: Bool? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureOnlineStores.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.DeleteQuery(force: force, fields: fields)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featureOnlineStores.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion, fields: fields)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featureOnlineStores.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.SetIamPolicyQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.featureOnlineStores.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            featureOnlineStoreId: self.featureOnlineStoreId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.TestIamPermissionsQuery(permissions: permissions, fields: fields)
        )
    }
}
