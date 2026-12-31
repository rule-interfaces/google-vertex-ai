public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.Dataset.SavedQuery {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let datasetId: String
        package let savedQueryId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.SavedQuery {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.Dataset.SavedQuery.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, datasetId: datasetId, savedQueryId: savedQueryId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.SavedQuery.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.datasets.savedQueries.operations.cancel(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            savedQueryId: self.savedQueryId,
            operationId: self.operationId
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.datasets.savedQueries.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            savedQueryId: self.savedQueryId,
            operationId: self.operationId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.datasets.savedQueries.operations.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            savedQueryId: self.savedQueryId,
            operationId: self.operationId
        )
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.datasets.savedQueries.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            savedQueryId: self.savedQueryId,
            operationId: self.operationId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
