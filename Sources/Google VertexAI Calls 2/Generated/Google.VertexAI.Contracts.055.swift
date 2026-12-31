public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public struct Context: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let metadataStoreId: String
        package let contextId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public func context(_ contextId: String) -> Google.VertexAI.Path.Project.Location.MetadataStore.Context {
        .init(contract: contract, projectId: projectId, locationId: locationId, metadataStoreId: metadataStoreId, contextId: contextId)
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore.Context {
    public func addContextArtifactsAndExecutions(fields: String? = nil, artifacts: [String]? = nil, executions: [String]? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.metadataStores.contexts.addContextArtifactsAndExecutions(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextArtifactsAndExecutionsQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextArtifactsAndExecutions(artifacts: artifacts, executions: executions)
        )
    }

    public func addContextChildren(fields: String? = nil, childContexts: [String]? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.metadataStores.contexts.addContextChildren(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextChildrenQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextChildren(childContexts: childContexts)
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Context {
        try await self.contract.projects.locations.metadataStores.contexts.get(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.GetQuery(fields: fields)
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
        parentContexts: [String]? = nil,
        schemaTitle: String? = nil,
        schemaVersion: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Context {
        try await self.contract.projects.locations.metadataStores.contexts.update(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.UpdateQuery(allowMissing: allowMissing, updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.Update(
                createTime: createTime,
                description: description,
                displayName: displayName,
                etag: etag,
                labels: labels,
                metadata: metadata,
                name: name,
                parentContexts: parentContexts,
                schemaTitle: schemaTitle,
                schemaVersion: schemaVersion,
                updateTime: updateTime
            )
        )
    }

    public func delete(etag: String? = nil, force: Bool? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.metadataStores.contexts.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.DeleteQuery(etag: etag, force: force, fields: fields)
        )
    }

    public func queryContextLineageSubgraph(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1LineageSubgraph {
        try await self.contract.projects.locations.metadataStores.contexts.queryContextLineageSubgraph(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.QueryContextLineageSubgraphQuery(fields: fields)
        )
    }

    public func removeContextChildren(fields: String? = nil, childContexts: [String]? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.metadataStores.contexts.removeContextChildren(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.RemoveContextChildrenQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.RemoveContextChildren(childContexts: childContexts)
        )
    }
}
