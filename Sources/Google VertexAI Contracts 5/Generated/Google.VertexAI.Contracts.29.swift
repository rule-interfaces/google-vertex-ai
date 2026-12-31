public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_VertexAI_Types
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

extension GoogleVertexAIContracts5.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Studies: Studies.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts5.Projects.Locations.Studies.Operations { get }
            var trials: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials { get }
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListStudiesResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Request.CreateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.Studies.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Study
            func get(
                projectId: String,
                locationId: String,
                studyId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Study
            func delete(projectId: String, locationId: String, studyId: String) async throws(Google.VertexAI.Failure)
            func lookup(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Request.LookupQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.Studies.Request.Lookup
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Study
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies: HTTP.Interface {}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "studies"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Studies.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "studies"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Studies.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.Studies.Request.Create.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "studies"
        \.studyId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Studies.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "studies"
        \.studyId
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Lookup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "studies:lookup"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Studies.Request.LookupQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.Studies.Request.Lookup.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies {
    public enum Request {}
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Request {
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

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("inactiveReason")
        public var inactiveReason: String?
        public var name: String?
        public var state: GoogleVertexAIContracts5.Projects.Locations.Studies.Request.Create.State?
        @Named("studySpec")
        public var studySpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpec?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            inactiveReason: String? = nil,
            name: String? = nil,
            state: GoogleVertexAIContracts5.Projects.Locations.Studies.Request.Create.State? = nil,
            studySpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpec? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.inactiveReason = inactiveReason
            self.name = name
            self.state = state
            self.studySpec = studySpec
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct LookupQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lookup: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String

        public init(displayName: String) {
            self.displayName = displayName
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case inactive
        case completed
        case other(String)
    }
}
