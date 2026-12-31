public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types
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

extension GoogleVertexAIContracts2.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Detectors: Detectors.Interface, Sendable {
        public protocol Interface {
            func disable(
                projectId: String,
                locationId: String,
                detectorId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.DisableQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Detector
            func enable(
                projectId: String,
                locationId: String,
                detectorId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.EnableQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Enable
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Detector
            func listRevisions(
                projectId: String,
                locationId: String,
                detectorId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.ListRevisionsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListDetectorRevisionsResponse
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListDetectorsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.CreateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Detector
            func get(
                projectId: String,
                locationId: String,
                detectorId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Detector
            func update(
                projectId: String,
                locationId: String,
                detectorId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Detector
            func delete(projectId: String, locationId: String, detectorId: String) async throws(Google.VertexAI.Failure)
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors: HTTP.Interface {}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "detectors"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "detectors"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Create.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "detectors"
        \.detectorId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "detectors"
        \.detectorId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Update.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "detectors"
        \.detectorId
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "detectors"
        HTTP.Segment.Value<String>(ending: ":disable")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.DisableQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "detectors"
        HTTP.Segment.Value<String>(ending: ":enable")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.EnableQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Enable.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.ListRevisions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "detectors"
        HTTP.Segment.Value<String>(ending: ":listRevisions")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.ListRevisionsQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors {
    public enum Request {}
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("detectorId")
        public var detectorId: String?
        public var fields: String?

        public init(detectorId: String? = nil, fields: String? = nil) {
            self.detectorId = detectorId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("customDetectorConfig")
        public var customDetectorConfig: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfig?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var name: String?
        @Named("revisionCreateTime")
        public var revisionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("revisionId")
        public var revisionId: String?
        @Named("selectedRevisionId")
        public var selectedRevisionId: String?
        public var state: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Create.State?

        public init(
            customDetectorConfig: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfig? = nil,
            description: String? = nil,
            displayName: String? = nil,
            name: String? = nil,
            revisionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revisionId: String? = nil,
            selectedRevisionId: String? = nil,
            state: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Create.State? = nil
        ) {
            self.customDetectorConfig = customDetectorConfig
            self.description = description
            self.displayName = displayName
            self.name = name
            self.revisionCreateTime = revisionCreateTime
            self.revisionId = revisionId
            self.selectedRevisionId = selectedRevisionId
            self.state = state
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("revisionId")
        public var revisionId: String?
        public var fields: String?

        public init(revisionId: String? = nil, fields: String? = nil) {
            self.revisionId = revisionId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("customDetectorConfig")
        public var customDetectorConfig: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfig?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var name: String?
        @Named("revisionCreateTime")
        public var revisionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("revisionId")
        public var revisionId: String?
        @Named("selectedRevisionId")
        public var selectedRevisionId: String?
        public var state: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Update.State?

        public init(
            customDetectorConfig: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfig? = nil,
            description: String? = nil,
            displayName: String? = nil,
            name: String? = nil,
            revisionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revisionId: String? = nil,
            selectedRevisionId: String? = nil,
            state: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Update.State? = nil
        ) {
            self.customDetectorConfig = customDetectorConfig
            self.description = description
            self.displayName = displayName
            self.name = name
            self.revisionCreateTime = revisionCreateTime
            self.revisionId = revisionId
            self.selectedRevisionId = selectedRevisionId
            self.state = state
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DisableQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct EnableQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enable: Hashable, Sendable, JSON.Coded {
        @Named("revisionId")
        public var revisionId: String?

        public init(revisionId: String? = nil) {
            self.revisionId = revisionId
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListRevisionsQuery: Hashable, Sendable, Form.Coded {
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

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case disabled
        case other(String)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Update.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case disabled
        case other(String)
    }
}
