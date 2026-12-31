import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Dataset.DataItem.Annotation {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let datasetId: String
        package let dataItemId: String
        package let annotationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.DataItem.Annotation {
    public var operations: Google.VertexAI.Path.Project.Location.Dataset.DataItem.Annotation.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, datasetId: datasetId, dataItemId: dataItemId, annotationId: annotationId)
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.DataItem.Annotation.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.datasets.dataItems.annotations.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            dataItemId: self.dataItemId,
            annotationId: self.annotationId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
