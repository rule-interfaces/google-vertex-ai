import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Dataset.AnnotationSpec {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let datasetId: String
        package let annotationSpecId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.AnnotationSpec {
    public var operations: Google.VertexAI.Path.Project.Location.Dataset.AnnotationSpec.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, datasetId: datasetId, annotationSpecId: annotationSpecId)
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.AnnotationSpec.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.datasets.annotationSpecs.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            annotationSpecId: self.annotationSpecId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
