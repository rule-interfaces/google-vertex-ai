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

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memories: Memories.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations { get }
            var revisions: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Revisions { get }
            func rollback(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                memoryId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.RollbackQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Rollback
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func list(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListMemoriesResponse
            func create(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.CreateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                memoryId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Memory
            func update(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                memoryId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                memoryId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func generate(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.GenerateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Generate
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func ingestEvents(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.IngestEventsQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.IngestEvents
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func purge(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.PurgeQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Purge
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func retrieve(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.RetrieveQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Retrieve
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesResponse
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories: HTTP.Interface {}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "memories"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "memories"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Create.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "memories"
        \.memoryId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "memories"
        \.memoryId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Update.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "memories"
        \.memoryId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Generate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "memories:generate"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.GenerateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Generate.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.IngestEvents: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "memories:ingestEvents"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.IngestEventsQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.IngestEvents.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Purge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "memories:purge"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.PurgeQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Purge.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Retrieve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "memories:retrieve"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.RetrieveQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Retrieve.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Rollback: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "memories"
        HTTP.Segment.Value<String>(ending: ":rollback")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.RollbackQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Rollback.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories {
    public enum Request {}
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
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

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("memoryId")
        public var memoryId: String?
        public var fields: String?

        public init(memoryId: String? = nil, fields: String? = nil) {
            self.memoryId = memoryId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var context: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("disableMemoryRevisions")
        public var disableMemoryRevisions: Bool?
        @Named("displayName")
        public var displayName: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fact: String?
        public var metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]?
        public var name: String?
        @Named("revisionExpireTime")
        public var revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("revisionLabels")
        public var revisionLabels: [String: String]?
        @Named("revisionTtl")
        public var revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var scope: [String: String]?
        public var topics: [Google.VertexAI.GoogleCloudAiplatformV1MemoryTopicId]?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            context: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            disableMemoryRevisions: Bool? = nil,
            displayName: String? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fact: String? = nil,
            metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]? = nil,
            name: String? = nil,
            revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revisionLabels: [String: String]? = nil,
            revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            scope: [String: String]? = nil,
            topics: [Google.VertexAI.GoogleCloudAiplatformV1MemoryTopicId]? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.context = context
            self.createTime = createTime
            self.description = description
            self.disableMemoryRevisions = disableMemoryRevisions
            self.displayName = displayName
            self.expireTime = expireTime
            self.fact = fact
            self.metadata = metadata
            self.name = name
            self.revisionExpireTime = revisionExpireTime
            self.revisionLabels = revisionLabels
            self.revisionTtl = revisionTtl
            self.scope = scope
            self.topics = topics
            self.ttl = ttl
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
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

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var context: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("disableMemoryRevisions")
        public var disableMemoryRevisions: Bool?
        @Named("displayName")
        public var displayName: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fact: String?
        public var metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]?
        public var name: String?
        @Named("revisionExpireTime")
        public var revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("revisionLabels")
        public var revisionLabels: [String: String]?
        @Named("revisionTtl")
        public var revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var scope: [String: String]?
        public var topics: [Google.VertexAI.GoogleCloudAiplatformV1MemoryTopicId]?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            context: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            disableMemoryRevisions: Bool? = nil,
            displayName: String? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fact: String? = nil,
            metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]? = nil,
            name: String? = nil,
            revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revisionLabels: [String: String]? = nil,
            revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            scope: [String: String]? = nil,
            topics: [Google.VertexAI.GoogleCloudAiplatformV1MemoryTopicId]? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.context = context
            self.createTime = createTime
            self.description = description
            self.disableMemoryRevisions = disableMemoryRevisions
            self.displayName = displayName
            self.expireTime = expireTime
            self.fact = fact
            self.metadata = metadata
            self.name = name
            self.revisionExpireTime = revisionExpireTime
            self.revisionLabels = revisionLabels
            self.revisionTtl = revisionTtl
            self.scope = scope
            self.topics = topics
            self.ttl = ttl
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GenerateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Generate: Hashable, Sendable, JSON.Coded {
        @Named("allowedTopics")
        public var allowedTopics: [Google.VertexAI.GoogleCloudAiplatformV1MemoryTopicId]?
        @Named("directContentsSource")
        public var directContentsSource: Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectContentsSource?
        @Named("directMemoriesSource")
        public var directMemoriesSource: Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectMemoriesSource?
        @Named("disableConsolidation")
        public var disableConsolidation: Bool?
        @Named("disableMemoryRevisions")
        public var disableMemoryRevisions: Bool?
        public var metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]?
        @Named("metadataMergeStrategy")
        public var metadataMergeStrategy: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Generate.MetadataMergeStrategy?
        @Named("revisionExpireTime")
        public var revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("revisionLabels")
        public var revisionLabels: [String: String]?
        @Named("revisionTtl")
        public var revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var scope: [String: String]?
        @Named("timeZone")
        public var timeZone: String?
        @Named("vertexSessionSource")
        public var vertexSessionSource: Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestVertexSessionSource?

        public init(
            allowedTopics: [Google.VertexAI.GoogleCloudAiplatformV1MemoryTopicId]? = nil,
            directContentsSource: Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectContentsSource? = nil,
            directMemoriesSource: Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectMemoriesSource? = nil,
            disableConsolidation: Bool? = nil,
            disableMemoryRevisions: Bool? = nil,
            metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]? = nil,
            metadataMergeStrategy: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Generate.MetadataMergeStrategy? = nil,
            revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revisionLabels: [String: String]? = nil,
            revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            scope: [String: String]? = nil,
            timeZone: String? = nil,
            vertexSessionSource: Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestVertexSessionSource? = nil
        ) {
            self.allowedTopics = allowedTopics
            self.directContentsSource = directContentsSource
            self.directMemoriesSource = directMemoriesSource
            self.disableConsolidation = disableConsolidation
            self.disableMemoryRevisions = disableMemoryRevisions
            self.metadata = metadata
            self.metadataMergeStrategy = metadataMergeStrategy
            self.revisionExpireTime = revisionExpireTime
            self.revisionLabels = revisionLabels
            self.revisionTtl = revisionTtl
            self.scope = scope
            self.timeZone = timeZone
            self.vertexSessionSource = vertexSessionSource
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct IngestEventsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestEvents: Hashable, Sendable, JSON.Coded {
        public var scope: [String: String]
        @Named("directContentsSource")
        public var directContentsSource: Google.VertexAI.GoogleCloudAiplatformV1IngestionDirectContentsSource?
        @Named("disableMemoryRevisions")
        public var disableMemoryRevisions: Bool?
        @Named("forceFlush")
        public var forceFlush: Bool?
        @Named("generationTriggerConfig")
        public var generationTriggerConfig: Google.VertexAI.GoogleCloudAiplatformV1MemoryGenerationTriggerConfig?
        public var metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]?
        @Named("metadataMergeStrategy")
        public var metadataMergeStrategy: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.IngestEvents.MetadataMergeStrategy?
        @Named("revisionExpireTime")
        public var revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("revisionLabels")
        public var revisionLabels: [String: String]?
        @Named("revisionTtl")
        public var revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("streamId")
        public var streamId: String?

        public init(
            scope: [String: String],
            directContentsSource: Google.VertexAI.GoogleCloudAiplatformV1IngestionDirectContentsSource? = nil,
            disableMemoryRevisions: Bool? = nil,
            forceFlush: Bool? = nil,
            generationTriggerConfig: Google.VertexAI.GoogleCloudAiplatformV1MemoryGenerationTriggerConfig? = nil,
            metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]? = nil,
            metadataMergeStrategy: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.IngestEvents.MetadataMergeStrategy? = nil,
            revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revisionLabels: [String: String]? = nil,
            revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            streamId: String? = nil
        ) {
            self.scope = scope
            self.directContentsSource = directContentsSource
            self.disableMemoryRevisions = disableMemoryRevisions
            self.forceFlush = forceFlush
            self.generationTriggerConfig = generationTriggerConfig
            self.metadata = metadata
            self.metadataMergeStrategy = metadataMergeStrategy
            self.revisionExpireTime = revisionExpireTime
            self.revisionLabels = revisionLabels
            self.revisionTtl = revisionTtl
            self.streamId = streamId
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PurgeQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Purge: Hashable, Sendable, JSON.Coded {
        public var filter: String
        @Named("filterGroups")
        public var filterGroups: [Google.VertexAI.GoogleCloudAiplatformV1MemoryConjunctionFilter]?
        public var force: Bool?

        public init(filter: String, filterGroups: [Google.VertexAI.GoogleCloudAiplatformV1MemoryConjunctionFilter]? = nil, force: Bool? = nil) {
            self.filter = filter
            self.filterGroups = filterGroups
            self.force = force
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RetrieveQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retrieve: Hashable, Sendable, JSON.Coded {
        public var scope: [String: String]
        public var filter: String?
        @Named("filterGroups")
        public var filterGroups: [Google.VertexAI.GoogleCloudAiplatformV1MemoryConjunctionFilter]?
        @Named("memoryTypes")
        public var memoryTypes: [GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Retrieve.MemoryTypes]?
        @Named("similaritySearchParams")
        public var similaritySearchParams: Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesRequestSimilaritySearchParams?
        @Named("simpleRetrievalParams")
        public var simpleRetrievalParams: Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesRequestSimpleRetrievalParams?

        public init(
            scope: [String: String],
            filter: String? = nil,
            filterGroups: [Google.VertexAI.GoogleCloudAiplatformV1MemoryConjunctionFilter]? = nil,
            memoryTypes: [GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Retrieve.MemoryTypes]? = nil,
            similaritySearchParams: Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesRequestSimilaritySearchParams? = nil,
            simpleRetrievalParams: Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesRequestSimpleRetrievalParams? = nil
        ) {
            self.scope = scope
            self.filter = filter
            self.filterGroups = filterGroups
            self.memoryTypes = memoryTypes
            self.similaritySearchParams = similaritySearchParams
            self.simpleRetrievalParams = simpleRetrievalParams
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RollbackQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollback: Hashable, Sendable, JSON.Coded {
        @Named("targetRevisionId")
        public var targetRevisionId: Coder::Coder.Text<Int64>

        public init(targetRevisionId: Coder::Coder.Text<Int64>) {
            self.targetRevisionId = targetRevisionId
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Generate.MetadataMergeStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METADATA_MERGE_STRATEGY_UNSPECIFIED": .metadataMergeStrategyUnspecified
            case "OVERWRITE": .overwrite
            case "MERGE": .merge
            case "REQUIRE_EXACT_MATCH": .requireExactMatch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metadataMergeStrategyUnspecified: "METADATA_MERGE_STRATEGY_UNSPECIFIED"
        case .overwrite: "OVERWRITE"
        case .merge: "MERGE"
        case .requireExactMatch: "REQUIRE_EXACT_MATCH"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Generate {
    public enum MetadataMergeStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metadataMergeStrategyUnspecified
        case overwrite
        case merge
        case requireExactMatch
        case other(String)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.IngestEvents.MetadataMergeStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METADATA_MERGE_STRATEGY_UNSPECIFIED": .metadataMergeStrategyUnspecified
            case "OVERWRITE": .overwrite
            case "MERGE": .merge
            case "REQUIRE_EXACT_MATCH": .requireExactMatch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metadataMergeStrategyUnspecified: "METADATA_MERGE_STRATEGY_UNSPECIFIED"
        case .overwrite: "OVERWRITE"
        case .merge: "MERGE"
        case .requireExactMatch: "REQUIRE_EXACT_MATCH"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.IngestEvents {
    public enum MetadataMergeStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metadataMergeStrategyUnspecified
        case overwrite
        case merge
        case requireExactMatch
        case other(String)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Retrieve.MemoryTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MEMORY_TYPE_UNSPECIFIED": .memoryTypeUnspecified
            case "NATURAL_LANGUAGE_COLLECTION": .naturalLanguageCollection
            case "STRUCTURED_PROFILE": .structuredProfile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .memoryTypeUnspecified: "MEMORY_TYPE_UNSPECIFIED"
        case .naturalLanguageCollection: "NATURAL_LANGUAGE_COLLECTION"
        case .structuredProfile: "STRUCTURED_PROFILE"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Retrieve {
    public enum MemoryTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case memoryTypeUnspecified
        case naturalLanguageCollection
        case structuredProfile
        case other(String)
    }
}
