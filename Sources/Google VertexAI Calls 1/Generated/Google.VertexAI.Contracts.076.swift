public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct NotebookRuntimeTemplates: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var notebookRuntimeTemplates: Google.VertexAI.Path.Project.Location.NotebookRuntimeTemplates { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.NotebookRuntimeTemplates {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListNotebookRuntimeTemplatesResponse {
        try await self.contract.projects.locations.notebookRuntimeTemplates.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.ListQuery(
                filter: filter,
                orderBy: orderBy,
                pageSize: pageSize,
                pageToken: pageToken,
                readMask: readMask,
                fields: fields
            )
        )
    }

    public func create(
        notebookRuntimeTemplateId: String? = nil,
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
        notebookRuntimeType: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Create.NotebookRuntimeType? = nil,
        reservationAffinity: Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity? = nil,
        serviceAccount: String? = nil,
        shieldedVmConfig: Google.VertexAI.GoogleCloudAiplatformV1ShieldedVmConfig? = nil,
        softwareConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookSoftwareConfig? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.notebookRuntimeTemplates.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.CreateQuery(notebookRuntimeTemplateId: notebookRuntimeTemplateId, fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Create(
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

    public func setDefault(name: String, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SetDefaultNotebookRuntimeTemplateResponse {
        try await self.contract.projects.locations.notebookRuntimeTemplates.setDefault(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.SetDefaultQuery(fields: fields),
            GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.SetDefault(name: name)
        )
    }
}
