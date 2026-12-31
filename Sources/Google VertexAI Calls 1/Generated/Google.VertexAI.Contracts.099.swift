import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.RagCorpus.RagFile {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let ragCorporaId: String
        package let ragFileId: String
    }
}

extension Google.VertexAI.Path.Project.Location.RagCorpus.RagFile {
    public var operations: Google.VertexAI.Path.Project.Location.RagCorpus.RagFile.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, ragCorporaId: ragCorporaId, ragFileId: ragFileId)
    }
}

extension Google.VertexAI.Path.Project.Location.RagCorpus.RagFile.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.ragCorpora.ragFiles.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            ragCorporaId: self.ragCorporaId,
            ragFileId: self.ragFileId,
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
