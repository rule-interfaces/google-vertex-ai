public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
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
    public func addContextArtifactsAndExecutions(artifacts: [String]? = nil, executions: [String]? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.metadataStores.contexts.addContextArtifactsAndExecutions(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextArtifactsAndExecutions(artifacts: artifacts, executions: executions)
        )
    }

    public func addContextChildren(childContexts: [String]? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.metadataStores.contexts.addContextChildren(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextChildren(childContexts: childContexts)
        )
    }

    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Context {
        try await self.contract.projects.locations.metadataStores.contexts.get(projectId: self.projectId, locationId: self.locationId, metadataStoreId: self.metadataStoreId, contextId: self.contextId)
    }

    public func update(
        _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Context {
        try await self.contract.projects.locations.metadataStores.contexts.update(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            query,
            request
        )
    }

    public func delete(etag: String? = nil, force: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.metadataStores.contexts.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.DeleteQuery(etag: etag, force: force)
        )
    }

    public func queryContextLineageSubgraph() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1LineageSubgraph {
        try await self.contract.projects.locations.metadataStores.contexts.queryContextLineageSubgraph(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId
        )
    }

    public func removeContextChildren(childContexts: [String]? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.metadataStores.contexts.removeContextChildren(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.RemoveContextChildren(childContexts: childContexts)
        )
    }
}
