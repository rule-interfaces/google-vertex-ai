public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType {
    public struct Feature: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featurestoreId: String
        package let entityTypeId: String
        package let featureId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType {
    public func feature(_ featureId: String) -> Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Feature {
        .init(contract: contract, projectId: projectId, locationId: locationId, featurestoreId: featurestoreId, entityTypeId: entityTypeId, featureId: featureId)
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Feature {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Feature {
        try await self.contract.projects.locations.featurestores.entityTypes.features.get(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            featureId: self.featureId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        disableMonitoring: Bool? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        monitoringStatsAnomalies: [Google.VertexAI.GoogleCloudAiplatformV1FeatureMonitoringStatsAnomaly]? = nil,
        name: String? = nil,
        pointOfContact: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        valueType: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Update.ValueType? = nil,
        versionColumnName: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Feature {
        try await self.contract.projects.locations.featurestores.entityTypes.features.update(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            featureId: self.featureId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Update(
                createTime: createTime,
                description: description,
                disableMonitoring: disableMonitoring,
                etag: etag,
                labels: labels,
                monitoringStatsAnomalies: monitoringStatsAnomalies,
                name: name,
                pointOfContact: pointOfContact,
                updateTime: updateTime,
                valueType: valueType,
                versionColumnName: versionColumnName
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.entityTypes.features.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            entityTypeId: self.entityTypeId,
            featureId: self.featureId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.DeleteQuery(fields: fields)
        )
    }
}
