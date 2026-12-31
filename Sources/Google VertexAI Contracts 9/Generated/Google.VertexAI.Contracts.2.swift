public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleVertexAIContracts9.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CacheConfig: CacheConfig.Interface, Sendable {
        public protocol Interface {
            func get(
                projectId: String,
                _ query: GoogleVertexAIContracts9.Projects.CacheConfig.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CacheConfig
            func update(
                projectId: String,
                _ query: GoogleVertexAIContracts9.Projects.CacheConfig.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts9.Projects.CacheConfig.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts9.Projects.CacheConfig: HTTP.Interface {}

extension GoogleVertexAIContracts9.Projects.CacheConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "cacheConfig"
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.CacheConfig.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts9.Projects.CacheConfig.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "cacheConfig"
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.CacheConfig.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts9.Projects.CacheConfig.Request.Update.self)
    }
}

extension GoogleVertexAIContracts9.Projects.CacheConfig {
    public enum Request {}
}

extension GoogleVertexAIContracts9.Projects.CacheConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.CacheConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.CacheConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("disableCache")
        public var disableCache: Bool?
        public var name: String?
        @Named("retentionConfig")
        public var retentionConfig: Google.VertexAI.GoogleCloudAiplatformV1CacheConfigRetentionConfig?

        public init(disableCache: Bool? = nil, name: String? = nil, retentionConfig: Google.VertexAI.GoogleCloudAiplatformV1CacheConfigRetentionConfig? = nil) {
            self.disableCache = disableCache
            self.name = name
            self.retentionConfig = retentionConfig
        }
    }
}
