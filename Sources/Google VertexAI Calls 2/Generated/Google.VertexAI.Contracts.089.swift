public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct NotebookRuntimeTemplate: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let notebookRuntimeTemplateId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func notebookRuntimeTemplate(_ notebookRuntimeTemplateId: String) -> Google.VertexAI.Path.Project.Location.NotebookRuntimeTemplate {
        .init(contract: contract, projectId: projectId, locationId: locationId, notebookRuntimeTemplateId: notebookRuntimeTemplateId)
    }
}

extension Google.VertexAI.Path.Project.Location.NotebookRuntimeTemplate {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate {
        try await self.contract.projects.locations.notebookRuntimeTemplates.get(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeTemplateId: self.notebookRuntimeTemplateId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dataPersistentDiskSpec: Google.VertexAI.GoogleCloudAiplatformV1PersistentDiskSpec? = nil,
        description: String? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        eucConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookEucConfig? = nil,
        idleShutdownConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookIdleShutdownConfig? = nil,
        isDefault: Bool? = nil,
        labels: [String: String]? = nil,
        machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec? = nil,
        name: String? = nil,
        networkSpec: Google.VertexAI.GoogleCloudAiplatformV1NetworkSpec? = nil,
        networkTags: [String]? = nil,
        notebookRuntimeType: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Update.NotebookRuntimeType? = nil,
        reservationAffinity: Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity? = nil,
        serviceAccount: String? = nil,
        shieldedVmConfig: Google.VertexAI.GoogleCloudAiplatformV1ShieldedVmConfig? = nil,
        softwareConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookSoftwareConfig? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate {
        try await self.contract.projects.locations.notebookRuntimeTemplates.update(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeTemplateId: self.notebookRuntimeTemplateId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Update(
                createTime: createTime,
                dataPersistentDiskSpec: dataPersistentDiskSpec,
                description: description,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                etag: etag,
                eucConfig: eucConfig,
                idleShutdownConfig: idleShutdownConfig,
                isDefault: isDefault,
                labels: labels,
                machineSpec: machineSpec,
                name: name,
                networkSpec: networkSpec,
                networkTags: networkTags,
                notebookRuntimeType: notebookRuntimeType,
                reservationAffinity: reservationAffinity,
                serviceAccount: serviceAccount,
                shieldedVmConfig: shieldedVmConfig,
                softwareConfig: softwareConfig,
                updateTime: updateTime
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookRuntimeTemplates.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeTemplateId: self.notebookRuntimeTemplateId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.DeleteQuery(fields: fields)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.notebookRuntimeTemplates.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeTemplateId: self.notebookRuntimeTemplateId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion, fields: fields)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.notebookRuntimeTemplates.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeTemplateId: self.notebookRuntimeTemplateId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.SetIamPolicyQuery(fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.notebookRuntimeTemplates.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            notebookRuntimeTemplateId: self.notebookRuntimeTemplateId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.TestIamPermissionsQuery(permissions: permissions, fields: fields)
        )
    }
}
