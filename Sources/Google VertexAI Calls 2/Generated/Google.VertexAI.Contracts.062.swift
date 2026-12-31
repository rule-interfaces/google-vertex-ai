public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let metadataStoreId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.MetadataStore.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, metadataStoreId: metadataStoreId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.metadataStores.operations.cancel(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            operationId: self.operationId
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.metadataStores.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            operationId: self.operationId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.metadataStores.operations.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            operationId: self.operationId
        )
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.metadataStores.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            operationId: self.operationId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
