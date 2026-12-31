public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleVertexAIContracts4.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotebookRuntimes: NotebookRuntimes.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations { get }
            func start(
                projectId: String,
                locationId: String,
                notebookRuntimeId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.StartQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func stop(
                projectId: String,
                locationId: String,
                notebookRuntimeId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.StopQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func upgrade(
                projectId: String,
                locationId: String,
                notebookRuntimeId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.UpgradeQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func assign(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.AssignQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.Assign
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                notebookRuntimeId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime
            func delete(
                projectId: String,
                locationId: String,
                notebookRuntimeId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListNotebookRuntimesResponse
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Assign: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimes:assign"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.AssignQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.Assign.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimes"
        \.notebookRuntimeId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimes"
        \.notebookRuntimeId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimes"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Start: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimes"
        HTTP.Segment.Value<String>(ending: ":start")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.StartQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimes"
        HTTP.Segment.Value<String>(ending: ":stop")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.StopQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Upgrade: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimes"
        HTTP.Segment.Value<String>(ending: ":upgrade")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.UpgradeQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AssignQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assign: Hashable, Sendable, JSON.Coded {
        @Named("notebookRuntime")
        public var notebookRuntime: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime
        @Named("notebookRuntimeTemplate")
        public var notebookRuntimeTemplate: String
        @Named("notebookRuntimeId")
        public var notebookRuntimeId: String?

        @inline(never)
        public init(notebookRuntime: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime, notebookRuntimeTemplate: String, notebookRuntimeId: String? = nil) {
            self.notebookRuntime = notebookRuntime
            self.notebookRuntimeTemplate = notebookRuntimeTemplate
            self.notebookRuntimeId = notebookRuntimeId
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(
            filter: String? = nil,
            orderBy: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
            fields: String? = nil
        ) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readMask = readMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StartQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StopQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpgradeQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
