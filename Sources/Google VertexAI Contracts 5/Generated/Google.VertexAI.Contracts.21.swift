public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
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
    public struct ServingProfiles: ServingProfiles.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations { get }
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListServingProfilesResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.CreateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                servingProfileId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ServingProfile
            func update(
                projectId: String,
                locationId: String,
                servingProfileId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ServingProfile
            func delete(projectId: String, locationId: String, servingProfileId: String) async throws(Google.VertexAI.Failure)
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles: HTTP.Interface {}

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "servingProfiles"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "servingProfiles"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Create.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "servingProfiles"
        \.servingProfileId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "servingProfiles"
        \.servingProfileId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Update.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "servingProfiles"
        \.servingProfileId
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles {
    public enum Request {}
}

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request {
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

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("servingProfileId")
        public var servingProfileId: String?
        public var fields: String?

        public init(servingProfileId: String? = nil, fields: String? = nil) {
            self.servingProfileId = servingProfileId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("cmekConfig")
        public var cmekConfig: Google.VertexAI.GoogleCloudAiplatformV1ServingProfileCmekConfig?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var name: String?
        public var scope: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Create.Scope?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            cmekConfig: Google.VertexAI.GoogleCloudAiplatformV1ServingProfileCmekConfig? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            name: String? = nil,
            scope: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Create.Scope? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.cmekConfig = cmekConfig
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.name = name
            self.scope = scope
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request {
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

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("cmekConfig")
        public var cmekConfig: Google.VertexAI.GoogleCloudAiplatformV1ServingProfileCmekConfig?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var name: String?
        public var scope: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Update.Scope?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            cmekConfig: Google.VertexAI.GoogleCloudAiplatformV1ServingProfileCmekConfig? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            name: String? = nil,
            scope: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Update.Scope? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.cmekConfig = cmekConfig
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.name = name
            self.scope = scope
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Create.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVING_PROFILE_SCOPE_UNSPECIFIED": .servingProfileScopeUnspecified
            case "GEMINI_LIVE": .geminiLive
            case "INTERACTIONS_API": .interactionsApi
            case "RESPONSE_API": .responseApi
            case "VOICES_API": .voicesApi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .servingProfileScopeUnspecified: "SERVING_PROFILE_SCOPE_UNSPECIFIED"
        case .geminiLive: "GEMINI_LIVE"
        case .interactionsApi: "INTERACTIONS_API"
        case .responseApi: "RESPONSE_API"
        case .voicesApi: "VOICES_API"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Create {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case servingProfileScopeUnspecified
        case geminiLive
        case interactionsApi
        case responseApi
        case voicesApi
        case other(String)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Update.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVING_PROFILE_SCOPE_UNSPECIFIED": .servingProfileScopeUnspecified
            case "GEMINI_LIVE": .geminiLive
            case "INTERACTIONS_API": .interactionsApi
            case "RESPONSE_API": .responseApi
            case "VOICES_API": .voicesApi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .servingProfileScopeUnspecified: "SERVING_PROFILE_SCOPE_UNSPECIFIED"
        case .geminiLive: "GEMINI_LIVE"
        case .interactionsApi: "INTERACTIONS_API"
        case .responseApi: "RESPONSE_API"
        case .voicesApi: "VOICES_API"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Update {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case servingProfileScopeUnspecified
        case geminiLive
        case interactionsApi
        case responseApi
        case voicesApi
        case other(String)
    }
}
