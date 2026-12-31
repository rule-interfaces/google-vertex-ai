import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.RagCorpus {
    public struct RagFiles: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let ragCorporaId: String
    }
}

extension Google.VertexAI.Path.Project.Location.RagCorpus {
    public var ragFiles: Google.VertexAI.Path.Project.Location.RagCorpus.RagFiles { .init(contract: contract, projectId: projectId, locationId: locationId, ragCorporaId: ragCorporaId) }
}

extension Google.VertexAI.Path.Project.Location.RagCorpus.RagFiles {
    public func `import`(
        importRagFilesConfig: Google.VertexAI.GoogleCloudAiplatformV1ImportRagFilesConfig,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.ragCorpora.ragFiles.`import`(
            projectId: self.projectId,
            locationId: self.locationId,
            ragCorporaId: self.ragCorporaId,
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.ImportQuery(fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.Import(importRagFilesConfig: importRagFilesConfig)
        )
    }

    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListRagFilesResponse {
        try await self.contract.projects.locations.ragCorpora.ragFiles.list(
            projectId: self.projectId,
            locationId: self.locationId,
            ragCorporaId: self.ragCorporaId,
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
