import Coder_Macros
public import Form
public import Form_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleVertexAIContracts1.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RagEngineConfig: RagEngineConfig.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations { get }
            func get(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1RagEngineConfig
            func update(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "ragEngineConfig"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "ragEngineConfig"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Request.Update.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("ragManagedDbConfig")
        public var ragManagedDbConfig: Google.VertexAI.GoogleCloudAiplatformV1RagManagedDbConfig?

        public init(name: String? = nil, ragManagedDbConfig: Google.VertexAI.GoogleCloudAiplatformV1RagManagedDbConfig? = nil) {
            self.name = name
            self.ragManagedDbConfig = ragManagedDbConfig
        }
    }
}
