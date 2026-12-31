public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleVertexAIContracts1.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CachedContents: CachedContents.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListCachedContentsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.CreateQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CachedContent
            func get(
                projectId: String,
                locationId: String,
                cachedContentId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CachedContent
            func update(
                projectId: String,
                locationId: String,
                cachedContentId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CachedContent
            func delete(projectId: String, locationId: String, cachedContentId: String) async throws(Google.VertexAI.Failure)
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CachedContents: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.CachedContents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "cachedContents"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CachedContents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "cachedContents"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.Create.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CachedContents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "cachedContents"
        \.cachedContentId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CachedContents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "cachedContents"
        \.cachedContentId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.Update.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CachedContents.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "cachedContents"
        \.cachedContentId
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CachedContents {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var model: String?
        public var name: String?
        @Named("systemInstruction")
        public var systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content?
        @Named("toolConfig")
        public var toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig?
        public var tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("usageMetadata")
        public var usageMetadata: Google.VertexAI.GoogleCloudAiplatformV1CachedContentUsageMetadata?

        public init(
            contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            model: String? = nil,
            name: String? = nil,
            systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
            toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
            tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            usageMetadata: Google.VertexAI.GoogleCloudAiplatformV1CachedContentUsageMetadata? = nil
        ) {
            self.contents = contents
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.expireTime = expireTime
            self.model = model
            self.name = name
            self.systemInstruction = systemInstruction
            self.toolConfig = toolConfig
            self.tools = tools
            self.ttl = ttl
            self.updateTime = updateTime
            self.usageMetadata = usageMetadata
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var model: String?
        public var name: String?
        @Named("systemInstruction")
        public var systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content?
        @Named("toolConfig")
        public var toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig?
        public var tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("usageMetadata")
        public var usageMetadata: Google.VertexAI.GoogleCloudAiplatformV1CachedContentUsageMetadata?

        public init(
            contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            model: String? = nil,
            name: String? = nil,
            systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
            toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
            tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            usageMetadata: Google.VertexAI.GoogleCloudAiplatformV1CachedContentUsageMetadata? = nil
        ) {
            self.contents = contents
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.expireTime = expireTime
            self.model = model
            self.name = name
            self.systemInstruction = systemInstruction
            self.toolConfig = toolConfig
            self.tools = tools
            self.ttl = ttl
            self.updateTime = updateTime
            self.usageMetadata = usageMetadata
        }
    }
}
