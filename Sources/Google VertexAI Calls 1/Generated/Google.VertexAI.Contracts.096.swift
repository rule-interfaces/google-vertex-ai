import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Google.VertexAI.Path.Project.Location.RagCorpus.RagFiles {
    public struct Upload: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let ragCorporaId: String
    }
}

extension Google.VertexAI.Path.Project.Location.RagCorpus.RagFiles {
    public var upload: Google.VertexAI.Path.Project.Location.RagCorpus.RagFiles.Upload { .init(contract: contract, projectId: projectId, locationId: locationId, ragCorporaId: ragCorporaId) }
}

extension Google.VertexAI.Path.Project.Location.RagCorpus.RagFiles.Upload {
    public func multipart(
        _ request: HTTP.Body.Multipart.Related<Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileRequest>
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileResponse {
        try await self.contract.projects.locations.ragCorpora.ragFiles.upload.multipart(projectId: self.projectId, locationId: self.locationId, ragCorporaId: self.ragCorporaId, request)
    }

    public func callAsFunction(
        ragFile: Google.VertexAI.GoogleCloudAiplatformV1RagFile,
        uploadRagFileConfig: Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileConfig
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileResponse {
        try await self.contract.projects.locations.ragCorpora.ragFiles.upload(
            projectId: self.projectId,
            locationId: self.locationId,
            ragCorporaId: self.ragCorporaId,
            GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.RequestValues.CallAsFunction(ragFile: ragFile, uploadRagFileConfig: uploadRagFileConfig)
        )
    }

    public func upload(_ request: HTTP.Body.Media) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileResponse {
        try await self.contract.projects.locations.ragCorpora.ragFiles.upload.upload(projectId: self.projectId, locationId: self.locationId, ragCorporaId: self.ragCorporaId, request)
    }
}
