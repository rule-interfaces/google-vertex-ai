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
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contexts: Contexts.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations { get }
            func addContextArtifactsAndExecutions(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                contextId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextArtifactsAndExecutionsQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextArtifactsAndExecutions
            ) async throws(Google.VertexAI.Failure) -> JSON
            func addContextChildren(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                contextId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextChildrenQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextChildren
            ) async throws(Google.VertexAI.Failure) -> JSON
            func queryContextLineageSubgraph(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                contextId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.QueryContextLineageSubgraphQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1LineageSubgraph
            func removeContextChildren(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                contextId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.RemoveContextChildrenQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.RemoveContextChildren
            ) async throws(Google.VertexAI.Failure) -> JSON
            func list(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListContextsResponse
            func create(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.CreateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Context
            func get(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                contextId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Context
            func update(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                contextId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Context
            func delete(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                contextId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func purge(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.PurgeQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.Purge
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.AddContextArtifactsAndExecutions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "contexts"
        HTTP.Segment.Value<String>(ending: ":addContextArtifactsAndExecutions")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextArtifactsAndExecutionsQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextArtifactsAndExecutions.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.AddContextChildren: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "contexts"
        HTTP.Segment.Value<String>(ending: ":addContextChildren")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextChildrenQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextChildren.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "contexts"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "contexts"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.Create.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "contexts"
        \.contextId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "contexts"
        \.contextId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.Update.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "contexts"
        \.contextId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Purge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "contexts:purge"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.PurgeQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.Purge.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.QueryContextLineageSubgraph: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "contexts"
        HTTP.Segment.Value<String>(ending: ":queryContextLineageSubgraph")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.QueryContextLineageSubgraphQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.RemoveContextChildren: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "contexts"
        HTTP.Segment.Value<String>(ending: ":removeContextChildren")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.RemoveContextChildrenQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.RemoveContextChildren.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddContextArtifactsAndExecutionsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddContextArtifactsAndExecutions: Hashable, Sendable, JSON.Coded {
        public var artifacts: [String]?
        public var executions: [String]?

        public init(artifacts: [String]? = nil, executions: [String]? = nil) {
            self.artifacts = artifacts
            self.executions = executions
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddContextChildrenQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddContextChildren: Hashable, Sendable, JSON.Coded {
        @Named("childContexts")
        public var childContexts: [String]?

        public init(childContexts: [String]? = nil) {
            self.childContexts = childContexts
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, orderBy: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("contextId")
        public var contextId: String?
        public var fields: String?

        public init(contextId: String? = nil, fields: String? = nil) {
            self.contextId = contextId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var etag: String?
        public var labels: [String: String]?
        public var metadata: [String: JSON]?
        public var name: String?
        @Named("parentContexts")
        public var parentContexts: [String]?
        @Named("schemaTitle")
        public var schemaTitle: String?
        @Named("schemaVersion")
        public var schemaVersion: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            metadata: [String: JSON]? = nil,
            name: String? = nil,
            parentContexts: [String]? = nil,
            schemaTitle: String? = nil,
            schemaVersion: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.etag = etag
            self.labels = labels
            self.metadata = metadata
            self.name = name
            self.parentContexts = parentContexts
            self.schemaTitle = schemaTitle
            self.schemaVersion = schemaVersion
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("allowMissing")
        public var allowMissing: Bool?
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(allowMissing: Bool? = nil, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.allowMissing = allowMissing
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var etag: String?
        public var labels: [String: String]?
        public var metadata: [String: JSON]?
        public var name: String?
        @Named("parentContexts")
        public var parentContexts: [String]?
        @Named("schemaTitle")
        public var schemaTitle: String?
        @Named("schemaVersion")
        public var schemaVersion: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            metadata: [String: JSON]? = nil,
            name: String? = nil,
            parentContexts: [String]? = nil,
            schemaTitle: String? = nil,
            schemaVersion: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.etag = etag
            self.labels = labels
            self.metadata = metadata
            self.name = name
            self.parentContexts = parentContexts
            self.schemaTitle = schemaTitle
            self.schemaVersion = schemaVersion
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var etag: String?
        public var force: Bool?
        public var fields: String?

        public init(etag: String? = nil, force: Bool? = nil, fields: String? = nil) {
            self.etag = etag
            self.force = force
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PurgeQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Purge: Hashable, Sendable, JSON.Coded {
        public var filter: String
        public var force: Bool?

        public init(filter: String, force: Bool? = nil) {
            self.filter = filter
            self.force = force
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct QueryContextLineageSubgraphQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RemoveContextChildrenQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveContextChildren: Hashable, Sendable, JSON.Coded {
        @Named("childContexts")
        public var childContexts: [String]?

        public init(childContexts: [String]? = nil) {
            self.childContexts = childContexts
        }
    }
}
