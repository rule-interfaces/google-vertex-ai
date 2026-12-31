public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location.FeatureGroup {
    public struct Features: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featureGroupId: String
    }
}

extension Google.VertexAI.Path.Project.Location.FeatureGroup {
    public var features: Google.VertexAI.Path.Project.Location.FeatureGroup.Features { .init(contract: contract, projectId: projectId, locationId: locationId, featureGroupId: featureGroupId) }
}

extension Google.VertexAI.Path.Project.Location.FeatureGroup.Features {
    public func batchCreate(
        requests: [Google.VertexAI.GoogleCloudAiplatformV1CreateFeatureRequest],
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureGroups.features.batchCreate(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.BatchCreateQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.BatchCreate(requests: requests)
        )
    }

    public func list(
        filter: String? = nil,
        latestStatsCount: Int32? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFeaturesResponse {
        try await self.contract.projects.locations.featureGroups.features.list(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.ListQuery(
                filter: filter,
                latestStatsCount: latestStatsCount,
                orderBy: orderBy,
                pageSize: pageSize,
                pageToken: pageToken,
                readMask: readMask,
                fields: fields
            )
        )
    }

    public func create(
        featureId: String? = nil,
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
        valueType: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.Create.ValueType? = nil,
        versionColumnName: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featureGroups.features.create(
            projectId: self.projectId,
            locationId: self.locationId,
            featureGroupId: self.featureGroupId,
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.CreateQuery(featureId: featureId, fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.Create(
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
}
