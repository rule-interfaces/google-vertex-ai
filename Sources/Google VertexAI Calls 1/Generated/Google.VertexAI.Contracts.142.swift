public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.Dataset.DataItem.Annotation {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let datasetId: String
        package let dataItemId: String
        package let annotationId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.DataItem.Annotation {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.Dataset.DataItem.Annotation.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, datasetId: datasetId, dataItemId: dataItemId, annotationId: annotationId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.DataItem.Annotation.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.datasets.dataItems.annotations.operations.cancel(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            dataItemId: self.dataItemId,
            annotationId: self.annotationId,
            operationId: self.operationId
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.datasets.dataItems.annotations.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            dataItemId: self.dataItemId,
            annotationId: self.annotationId,
            operationId: self.operationId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.datasets.dataItems.annotations.operations.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            dataItemId: self.dataItemId,
            annotationId: self.annotationId,
            operationId: self.operationId
        )
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.datasets.dataItems.annotations.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            dataItemId: self.dataItemId,
            annotationId: self.annotationId,
            operationId: self.operationId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
