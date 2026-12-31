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
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var events: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events { get }
            var operations: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations { get }
            func appendEvent(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                sessionId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.AppendEventQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.AppendEvent
            ) async throws(Google.VertexAI.Failure) -> JSON
            func compact(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                sessionId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.CompactQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.Compact
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func list(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSessionsResponse
            func create(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.CreateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                sessionId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Session
            func update(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                sessionId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Session
            func delete(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                sessionId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions: HTTP.Interface {}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.AppendEvent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sessions"
        HTTP.Segment.Value<String>(ending: ":appendEvent")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.AppendEventQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.AppendEvent.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Compact: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sessions"
        HTTP.Segment.Value<String>(ending: ":compact")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.CompactQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.Compact.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sessions"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sessions"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.Create.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sessions"
        \.sessionId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sessions"
        \.sessionId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.Update.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sessions"
        \.sessionId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions {
    public enum Request {}
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AppendEventQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppendEvent: Hashable, Sendable, JSON.Coded {
        public var actions: Google.VertexAI.GoogleCloudAiplatformV1EventActions?
        public var author: String?
        public var content: Google.VertexAI.GoogleCloudAiplatformV1Content?
        @Named("errorCode")
        public var errorCode: String?
        @Named("errorMessage")
        public var errorMessage: String?
        @Named("eventMetadata")
        public var eventMetadata: Google.VertexAI.GoogleCloudAiplatformV1EventMetadata?
        @Named("invocationId")
        public var invocationId: String?
        public var name: String?
        @Named("rawEvent")
        public var rawEvent: [String: JSON]?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            actions: Google.VertexAI.GoogleCloudAiplatformV1EventActions? = nil,
            author: String? = nil,
            content: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
            errorCode: String? = nil,
            errorMessage: String? = nil,
            eventMetadata: Google.VertexAI.GoogleCloudAiplatformV1EventMetadata? = nil,
            invocationId: String? = nil,
            name: String? = nil,
            rawEvent: [String: JSON]? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.actions = actions
            self.author = author
            self.content = content
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.eventMetadata = eventMetadata
            self.invocationId = invocationId
            self.name = name
            self.rawEvent = rawEvent
            self.timestamp = timestamp
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CompactQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compact: Hashable, Sendable, JSON.Coded {
        public var compaction: Google.VertexAI.GoogleCloudAiplatformV1CompactionConfig

        public init(compaction: Google.VertexAI.GoogleCloudAiplatformV1CompactionConfig) {
            self.compaction = compaction
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request {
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

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("sessionId")
        public var sessionId: String?
        public var fields: String?

        public init(sessionId: String? = nil, fields: String? = nil) {
            self.sessionId = sessionId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var labels: [String: String]?
        public var name: String?
        @Named("sessionState")
        public var sessionState: [String: JSON]?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("userId")
        public var userId: String?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            sessionState: [String: JSON]? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userId: String? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.expireTime = expireTime
            self.labels = labels
            self.name = name
            self.sessionState = sessionState
            self.ttl = ttl
            self.updateTime = updateTime
            self.userId = userId
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request {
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

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var labels: [String: String]?
        public var name: String?
        @Named("sessionState")
        public var sessionState: [String: JSON]?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("userId")
        public var userId: String?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            sessionState: [String: JSON]? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userId: String? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.expireTime = expireTime
            self.labels = labels
            self.name = name
            self.sessionState = sessionState
            self.ttl = ttl
            self.updateTime = updateTime
            self.userId = userId
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
