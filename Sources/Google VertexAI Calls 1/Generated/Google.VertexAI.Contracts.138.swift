public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.Dataset.DataItem {
    public struct Annotations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let datasetId: String
        package let dataItemId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.DataItem {
    public var annotations: Google.VertexAI.Path.Project.Location.Dataset.DataItem.Annotations {
        .init(contract: contract, projectId: projectId, locationId: locationId, datasetId: datasetId, dataItemId: dataItemId)
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.DataItem.Annotations {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListAnnotationsResponse {
        try await self.contract.projects.locations.datasets.dataItems.annotations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            dataItemId: self.dataItemId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Request.ListQuery(
                filter: filter,
                orderBy: orderBy,
                pageSize: pageSize,
                pageToken: pageToken,
                readMask: readMask,
                fields: fields
            )
        )
    }
}
