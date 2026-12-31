import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.RagCorpus {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let ragCorporaId: String
    }
}

extension Google.VertexAI.Path.Project.Location.RagCorpus {
    public var operations: Google.VertexAI.Path.Project.Location.RagCorpus.Operations { .init(contract: contract, projectId: projectId, locationId: locationId, ragCorporaId: ragCorporaId) }
}

extension Google.VertexAI.Path.Project.Location.RagCorpus.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.ragCorpora.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            ragCorporaId: self.ragCorporaId,
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
