public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1

extension Google.VertexAI.Path.Project.Location.Dataset {
    public struct AnnotationSpec: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let datasetId: String
        package let annotationSpecId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset {
    public func annotationSpec(_ annotationSpecId: String) -> Google.VertexAI.Path.Project.Location.Dataset.AnnotationSpec {
        .init(contract: contract, projectId: projectId, locationId: locationId, datasetId: datasetId, annotationSpecId: annotationSpecId)
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.AnnotationSpec {
    public func get(
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1AnnotationSpec {
        try await self.contract.projects.locations.datasets.annotationSpecs.get(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            annotationSpecId: self.annotationSpecId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Request.GetQuery(readMask: readMask, fields: fields)
        )
    }
}
