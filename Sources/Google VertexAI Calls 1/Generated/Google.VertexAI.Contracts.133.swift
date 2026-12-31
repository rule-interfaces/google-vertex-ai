public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.Dataset {
    public struct SavedQueries: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let datasetId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset {
    public var savedQueries: Google.VertexAI.Path.Project.Location.Dataset.SavedQueries { .init(contract: contract, projectId: projectId, locationId: locationId, datasetId: datasetId) }
}

extension Google.VertexAI.Path.Project.Location.Dataset.SavedQueries {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSavedQueriesResponse {
        try await self.contract.projects.locations.datasets.savedQueries.list(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Request.ListQuery(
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
