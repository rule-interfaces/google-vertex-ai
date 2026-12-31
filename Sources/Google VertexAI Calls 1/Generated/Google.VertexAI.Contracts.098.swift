import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.RagCorpus {
    public struct RagFile: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let ragCorporaId: String
        package let ragFileId: String
    }
}

extension Google.VertexAI.Path.Project.Location.RagCorpus {
    public func ragFile(_ ragFileId: String) -> Google.VertexAI.Path.Project.Location.RagCorpus.RagFile {
        .init(contract: contract, projectId: projectId, locationId: locationId, ragCorporaId: ragCorporaId, ragFileId: ragFileId)
    }
}

extension Google.VertexAI.Path.Project.Location.RagCorpus.RagFile {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1RagFile {
        try await self.contract.projects.locations.ragCorpora.ragFiles.get(
            projectId: self.projectId,
            locationId: self.locationId,
            ragCorporaId: self.ragCorporaId,
            ragFileId: self.ragFileId,
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.GetQuery(fields: fields)
        )
    }

    public func delete(forceDelete: Bool? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.ragCorpora.ragFiles.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            ragCorporaId: self.ragCorporaId,
            ragFileId: self.ragFileId,
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.DeleteQuery(forceDelete: forceDelete, fields: fields)
        )
    }
}
