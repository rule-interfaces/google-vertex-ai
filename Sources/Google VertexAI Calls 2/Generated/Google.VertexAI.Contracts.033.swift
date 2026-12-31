public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9

extension Google.VertexAI.Path.Project.Location.Index {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let indexId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Index {
    public var operations: Google.VertexAI.Path.Project.Location.Index.Operations { .init(contract: contract, projectId: projectId, locationId: locationId, indexId: indexId) }
}

extension Google.VertexAI.Path.Project.Location.Index.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.indexes.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            indexId: self.indexId,
            GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
