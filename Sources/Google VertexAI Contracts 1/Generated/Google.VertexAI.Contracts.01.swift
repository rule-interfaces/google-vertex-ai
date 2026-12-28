import Coder_Macros
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func multipart(
                projectId: String,
                locationId: String,
                ragCorporaId: String,
                _ request: HTTP.Body.Multipart.Related<Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileRequest>
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileResponse
            func callAsFunction(
                projectId: String,
                locationId: String,
                ragCorporaId: String,
                _ request: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.RequestValues.CallAsFunction
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileResponse
            func upload(
                projectId: String,
                locationId: String,
                ragCorporaId: String,
                _ request: HTTP.Body.Media
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileResponse
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.Multipart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/v1/projects"
        \.projectId
        "locations"
        \.locationId
        "ragCorpora"
        \.ragCorporaId
        "ragFiles:upload"
        HTTP.Query.Pair("uploadType", "multipart")
        HTTP.Body.related(HTTP.Body.JSON(Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileRequest.coder))
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "ragCorpora"
        \.ragCorporaId
        "ragFiles:upload"
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.RequestValues.CallAsFunction.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/v1/projects"
        \.projectId
        "locations"
        \.locationId
        "ragCorpora"
        \.ragCorporaId
        "ragFiles:upload"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Body.Media.Coder()
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload {
    public enum RequestValues {}
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("ragFile")
        public var ragFile: Google.VertexAI.GoogleCloudAiplatformV1RagFile
        @Named("uploadRagFileConfig")
        public var uploadRagFileConfig: Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileConfig

        public init(ragFile: Google.VertexAI.GoogleCloudAiplatformV1RagFile, uploadRagFileConfig: Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileConfig) {
            self.ragFile = ragFile
            self.uploadRagFileConfig = uploadRagFileConfig
        }
    }
}
