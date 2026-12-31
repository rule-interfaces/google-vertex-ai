public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct Featurestore: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featurestoreId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func featurestore(_ featurestoreId: String) -> Google.VertexAI.Path.Project.Location.Featurestore {
        .init(contract: contract, projectId: projectId, locationId: locationId, featurestoreId: featurestoreId)
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore {
    public func batchReadFeatureValues(
        destination: Google.VertexAI.GoogleCloudAiplatformV1FeatureValueDestination,
        entityTypeSpecs: [Google.VertexAI.GoogleCloudAiplatformV1BatchReadFeatureValuesRequestEntityTypeSpec],
        fields: String? = nil,
        bigqueryReadInstances: Google.VertexAI.GoogleCloudAiplatformV1BigQuerySource? = nil,
        csvReadInstances: Google.VertexAI.GoogleCloudAiplatformV1CsvSource? = nil,
        passThroughFields: [Google.VertexAI.GoogleCloudAiplatformV1BatchReadFeatureValuesRequestPassThroughField]? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.batchReadFeatureValues(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.BatchReadFeatureValuesQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.BatchReadFeatureValues(
                destination: destination,
                entityTypeSpecs: entityTypeSpecs,
                bigqueryReadInstances: bigqueryReadInstances,
                csvReadInstances: csvReadInstances,
                passThroughFields: passThroughFields,
                startTime: startTime
            )
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Featurestore {
        try await self.contract.projects.locations.featurestores.get(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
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
        state: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Update.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.update(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Update(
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

    public func delete(force: Bool? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.DeleteQuery(force: force, fields: fields)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featurestores.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion, fields: fields)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featurestores.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.SetIamPolicyQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.featurestores.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.TestIamPermissionsQuery(permissions: permissions, fields: fields)
        )
    }
}
