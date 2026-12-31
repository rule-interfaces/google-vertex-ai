public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct Model: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let modelId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func model(_ modelId: String) -> Google.VertexAI.Path.Project.Location.Model { .init(contract: contract, projectId: projectId, locationId: locationId, modelId: modelId) }
}

extension Google.VertexAI.Path.Project.Location.Model {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Model {
        try await self.contract.projects.locations.models.get(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        artifactUri: String? = nil,
        baseModelSource: Google.VertexAI.GoogleCloudAiplatformV1ModelBaseModelSource? = nil,
        checkpoints: [Google.VertexAI.GoogleCloudAiplatformV1Checkpoint]? = nil,
        containerSpec: Google.VertexAI.GoogleCloudAiplatformV1ModelContainerSpec? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dataStats: Google.VertexAI.GoogleCloudAiplatformV1ModelDataStats? = nil,
        defaultCheckpointId: String? = nil,
        deployedModels: [Google.VertexAI.GoogleCloudAiplatformV1DeployedModelRef]? = nil,
        description: String? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        explanationSpec: Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpec? = nil,
        labels: [String: String]? = nil,
        metadata: JSON? = nil,
        metadataArtifact: String? = nil,
        metadataSchemaUri: String? = nil,
        modelSourceInfo: Google.VertexAI.GoogleCloudAiplatformV1ModelSourceInfo? = nil,
        name: String? = nil,
        originalModelInfo: Google.VertexAI.GoogleCloudAiplatformV1ModelOriginalModelInfo? = nil,
        pipelineJob: String? = nil,
        predictSchemata: Google.VertexAI.GoogleCloudAiplatformV1PredictSchemata? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        supportedDeploymentResourcesTypes: [GoogleVertexAIContracts4.Projects.Locations.Models.Request.Update.SupportedDeploymentResourcesTypes]? = nil,
        supportedExportFormats: [Google.VertexAI.GoogleCloudAiplatformV1ModelExportFormat]? = nil,
        supportedInputStorageFormats: [String]? = nil,
        supportedOutputStorageFormats: [String]? = nil,
        trainingPipeline: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        versionAliases: [String]? = nil,
        versionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        versionDescription: String? = nil,
        versionId: String? = nil,
        versionUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Model {
        try await self.contract.projects.locations.models.update(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.Update(
                artifactUri: artifactUri,
                baseModelSource: baseModelSource,
                checkpoints: checkpoints,
                containerSpec: containerSpec,
                createTime: createTime,
                dataStats: dataStats,
                defaultCheckpointId: defaultCheckpointId,
                deployedModels: deployedModels,
                description: description,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                etag: etag,
                explanationSpec: explanationSpec,
                labels: labels,
                metadata: metadata,
                metadataArtifact: metadataArtifact,
                metadataSchemaUri: metadataSchemaUri,
                modelSourceInfo: modelSourceInfo,
                name: name,
                originalModelInfo: originalModelInfo,
                pipelineJob: pipelineJob,
                predictSchemata: predictSchemata,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                supportedDeploymentResourcesTypes: supportedDeploymentResourcesTypes,
                supportedExportFormats: supportedExportFormats,
                supportedInputStorageFormats: supportedInputStorageFormats,
                supportedOutputStorageFormats: supportedOutputStorageFormats,
                trainingPipeline: trainingPipeline,
                updateTime: updateTime,
                versionAliases: versionAliases,
                versionCreateTime: versionCreateTime,
                versionDescription: versionDescription,
                versionId: versionId,
                versionUpdateTime: versionUpdateTime
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.models.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.DeleteQuery(fields: fields)
        )
    }

    public func deleteVersion(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.models.deleteVersion(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.DeleteVersionQuery(fields: fields)
        )
    }

    public func export(
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1ExportModelRequestOutputConfig,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.models.export(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.ExportQuery(fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.Export(outputConfig: outputConfig)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.models.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion, fields: fields)
        )
    }

    public func listCheckpoints(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListModelVersionCheckpointsResponse {
        try await self.contract.projects.locations.models.listCheckpoints(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.ListCheckpointsQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func listVersions(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListModelVersionsResponse {
        try await self.contract.projects.locations.models.listVersions(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.ListVersionsQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, readMask: readMask, fields: fields)
        )
    }

    public func mergeVersionAliases(versionAliases: [String], fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Model {
        try await self.contract.projects.locations.models.mergeVersionAliases(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.MergeVersionAliasesQuery(fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.MergeVersionAliases(versionAliases: versionAliases)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.models.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.SetIamPolicyQuery(fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.models.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.TestIamPermissionsQuery(permissions: permissions, fields: fields)
        )
    }

    public func updateExplanationDataset(
        fields: String? = nil,
        examples: Google.VertexAI.GoogleCloudAiplatformV1Examples? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.models.updateExplanationDataset(
            projectId: self.projectId,
            locationId: self.locationId,
            modelId: self.modelId,
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.UpdateExplanationDatasetQuery(fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.Models.Request.UpdateExplanationDataset(examples: examples)
        )
    }
}
