public import Coder
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location.Featurestore {
    public struct EntityType: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featurestoreId: String
        package let entityTypeId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore {
    public func entityType(_ entityTypeId: String) -> Google.VertexAI.Path.Project.Location.Featurestore.EntityType {
        .init(contract: contract, projectId: projectId, locationId: locationId, featurestoreId: featurestoreId, entityTypeId: entityTypeId)
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EntityType {
        try await self.contract.projects.locations.featurestores.entityTypes.get(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId
        )
    }

    public func update(
        _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EntityType {
        try await self.contract.projects.locations.featurestores.entityTypes.update(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            query,
            request
        )
    }

    public func delete(force: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.entityTypes.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.DeleteQuery(force: force)
        )
    }

    public func deleteFeatureValues(
        selectEntity: Google.VertexAI.GoogleCloudAiplatformV1DeleteFeatureValuesRequestSelectEntity? = nil,
        selectTimeRangeAndFeature: Google.VertexAI.GoogleCloudAiplatformV1DeleteFeatureValuesRequestSelectTimeRangeAndFeature? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.entityTypes.deleteFeatureValues(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.DeleteFeatureValues(selectEntity: selectEntity, selectTimeRangeAndFeature: selectTimeRangeAndFeature)
        )
    }

    public func exportFeatureValues(
        destination: Google.VertexAI.GoogleCloudAiplatformV1FeatureValueDestination,
        featureSelector: Google.VertexAI.GoogleCloudAiplatformV1FeatureSelector,
        fullExport: Google.VertexAI.GoogleCloudAiplatformV1ExportFeatureValuesRequestFullExport? = nil,
        settings: [Google.VertexAI.GoogleCloudAiplatformV1DestinationFeatureSetting]? = nil,
        snapshotExport: Google.VertexAI.GoogleCloudAiplatformV1ExportFeatureValuesRequestSnapshotExport? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.entityTypes.exportFeatureValues(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ExportFeatureValues(
                destination: destination,
                featureSelector: featureSelector,
                fullExport: fullExport,
                settings: settings,
                snapshotExport: snapshotExport
            )
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featurestores.entityTypes.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion)
        )
    }

    public func importFeatureValues(
        featureSpecs: [Google.VertexAI.GoogleCloudAiplatformV1ImportFeatureValuesRequestFeatureSpec],
        avroSource: Google.VertexAI.GoogleCloudAiplatformV1AvroSource? = nil,
        bigquerySource: Google.VertexAI.GoogleCloudAiplatformV1BigQuerySource? = nil,
        csvSource: Google.VertexAI.GoogleCloudAiplatformV1CsvSource? = nil,
        disableIngestionAnalysis: Bool? = nil,
        disableOnlineServing: Bool? = nil,
        entityIdField: String? = nil,
        featureTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        featureTimeField: String? = nil,
        workerCount: Int32? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.entityTypes.importFeatureValues(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ImportFeatureValues(
                featureSpecs: featureSpecs,
                avroSource: avroSource,
                bigquerySource: bigquerySource,
                csvSource: csvSource,
                disableIngestionAnalysis: disableIngestionAnalysis,
                disableOnlineServing: disableOnlineServing,
                entityIdField: entityIdField,
                featureTime: featureTime,
                featureTimeField: featureTimeField,
                workerCount: workerCount
            )
        )
    }

    public func readFeatureValues(
        entityId: String,
        featureSelector: Google.VertexAI.GoogleCloudAiplatformV1FeatureSelector
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponse {
        try await self.contract.projects.locations.featurestores.entityTypes.readFeatureValues(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ReadFeatureValues(entityId: entityId, featureSelector: featureSelector)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featurestores.entityTypes.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.SetIamPolicy(policy: policy)
        )
    }

    public func streamingReadFeatureValues(
        entityIds: [String],
        featureSelector: Google.VertexAI.GoogleCloudAiplatformV1FeatureSelector
    ) async throws(Google.VertexAI.Failure) -> [Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponse] {
        try await self.contract.projects.locations.featurestores.entityTypes.streamingReadFeatureValues(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.StreamingReadFeatureValues(entityIds: entityIds, featureSelector: featureSelector)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.featurestores.entityTypes.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.TestIamPermissionsQuery(permissions: permissions)
        )
    }

    public func writeFeatureValues(payloads: [Google.VertexAI.GoogleCloudAiplatformV1WriteFeatureValuesPayload]) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.featurestores.entityTypes.writeFeatureValues(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.WriteFeatureValues(payloads: payloads)
        )
    }
}
