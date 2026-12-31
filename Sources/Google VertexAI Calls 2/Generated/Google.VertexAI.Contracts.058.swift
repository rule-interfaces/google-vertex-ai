public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public struct Execution: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let metadataStoreId: String
        package let executionId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public func execution(_ executionId: String) -> Google.VertexAI.Path.Project.Location.MetadataStore.Execution {
        .init(contract: contract, projectId: projectId, locationId: locationId, metadataStoreId: metadataStoreId, executionId: executionId)
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore.Execution {
    public func addExecutionEvents(fields: String? = nil, events: [Google.VertexAI.GoogleCloudAiplatformV1Event]? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.metadataStores.executions.addExecutionEvents(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            executionId: self.executionId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.AddExecutionEventsQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.AddExecutionEvents(events: events)
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Execution {
        try await self.contract.projects.locations.metadataStores.executions.get(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            executionId: self.executionId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        allowMissing: Bool? = nil,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        metadata: [String: JSON]? = nil,
        name: String? = nil,
        schemaTitle: String? = nil,
        schemaVersion: String? = nil,
        state: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Update.State? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Execution {
        try await self.contract.projects.locations.metadataStores.executions.update(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            executionId: self.executionId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.UpdateQuery(allowMissing: allowMissing, updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Update(
                createTime: createTime,
                description: description,
                displayName: displayName,
                etag: etag,
                labels: labels,
                metadata: metadata,
                name: name,
                schemaTitle: schemaTitle,
                schemaVersion: schemaVersion,
                state: state,
                updateTime: updateTime
            )
        )
    }

    public func delete(etag: String? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.metadataStores.executions.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            executionId: self.executionId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.DeleteQuery(etag: etag, fields: fields)
        )
    }

    public func queryExecutionInputsAndOutputs(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1LineageSubgraph {
        try await self.contract.projects.locations.metadataStores.executions.queryExecutionInputsAndOutputs(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            executionId: self.executionId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.QueryExecutionInputsAndOutputsQuery(fields: fields)
        )
    }
}
