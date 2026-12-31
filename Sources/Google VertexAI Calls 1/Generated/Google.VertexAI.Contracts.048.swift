public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct Endpoints: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var endpoints: Google.VertexAI.Path.Project.Location.Endpoints { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Endpoints {
    public func list(
        filter: String? = nil,
        gdcZone: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEndpointsResponse {
        try await self.contract.projects.locations.endpoints.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ListQuery(
                filter: filter,
                gdcZone: gdcZone,
                orderBy: orderBy,
                pageSize: pageSize,
                pageToken: pageToken,
                readMask: readMask,
                fields: fields
            )
        )
    }

    public func create(
        endpointId: String? = nil,
        fields: String? = nil,
        clientConnectionConfig: Google.VertexAI.GoogleCloudAiplatformV1ClientConnectionConfig? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dedicatedEndpointDns: String? = nil,
        dedicatedEndpointEnabled: Bool? = nil,
        deployedModels: [Google.VertexAI.GoogleCloudAiplatformV1DeployedModel]? = nil,
        description: String? = nil,
        displayName: String? = nil,
        enablePrivateServiceConnect: Bool? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        gdcConfig: Google.VertexAI.GoogleCloudAiplatformV1GdcConfig? = nil,
        genAiAdvancedFeaturesConfig: Google.VertexAI.GoogleCloudAiplatformV1GenAiAdvancedFeaturesConfig? = nil,
        labels: [String: String]? = nil,
        modelDeploymentMonitoringJob: String? = nil,
        name: String? = nil,
        network: String? = nil,
        predictRequestResponseLoggingConfig: Google.VertexAI.GoogleCloudAiplatformV1PredictRequestResponseLoggingConfig? = nil,
        privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        trafficSplit: [String: Int32]? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.endpoints.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.CreateQuery(endpointId: endpointId, fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Create(
                clientConnectionConfig: clientConnectionConfig,
                createTime: createTime,
                dedicatedEndpointDns: dedicatedEndpointDns,
                dedicatedEndpointEnabled: dedicatedEndpointEnabled,
                deployedModels: deployedModels,
                description: description,
                displayName: displayName,
                enablePrivateServiceConnect: enablePrivateServiceConnect,
                encryptionSpec: encryptionSpec,
                etag: etag,
                gdcConfig: gdcConfig,
                genAiAdvancedFeaturesConfig: genAiAdvancedFeaturesConfig,
                labels: labels,
                modelDeploymentMonitoringJob: modelDeploymentMonitoringJob,
                name: name,
                network: network,
                predictRequestResponseLoggingConfig: predictRequestResponseLoggingConfig,
                privateServiceConnectConfig: privateServiceConnectConfig,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                trafficSplit: trafficSplit,
                updateTime: updateTime
            )
        )
    }
}
