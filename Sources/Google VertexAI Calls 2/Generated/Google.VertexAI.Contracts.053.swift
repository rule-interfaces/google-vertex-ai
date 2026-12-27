public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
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
    public func addExecutionEvents(events: [Google.VertexAI.GoogleCloudAiplatformV1Event]? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.metadataStores.executions.addExecutionEvents(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            executionId: self.executionId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.AddExecutionEvents(events: events)
        )
    }

    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Execution {
        try await self.contract.projects.locations.metadataStores.executions.get(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            executionId: self.executionId
        )
    }

    public func update(
        _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Execution {
        try await self.contract.projects.locations.metadataStores.executions.update(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            executionId: self.executionId,
            query,
            request
        )
    }

    public func delete(etag: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.metadataStores.executions.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            executionId: self.executionId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.DeleteQuery(etag: etag)
        )
    }

    public func queryExecutionInputsAndOutputs() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1LineageSubgraph {
        try await self.contract.projects.locations.metadataStores.executions.queryExecutionInputsAndOutputs(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            executionId: self.executionId
        )
    }
}
