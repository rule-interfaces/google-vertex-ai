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

extension GoogleVertexAIContracts4.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotebookRuntimeTemplates: NotebookRuntimeTemplates.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations { get }
            func getIamPolicy(
                projectId: String,
                locationId: String,
                notebookRuntimeTemplateId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.GetIamPolicyQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func setIamPolicy(
                projectId: String,
                locationId: String,
                notebookRuntimeTemplateId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.SetIamPolicyQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.SetIamPolicy
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func testIamPermissions(
                projectId: String,
                locationId: String,
                notebookRuntimeTemplateId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.TestIamPermissionsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListNotebookRuntimeTemplatesResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.CreateQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                notebookRuntimeTemplateId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate
            func update(
                projectId: String,
                locationId: String,
                notebookRuntimeTemplateId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate
            func delete(
                projectId: String,
                locationId: String,
                notebookRuntimeTemplateId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func setDefault(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.SetDefaultQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.SetDefault
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SetDefaultNotebookRuntimeTemplateResponse
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimeTemplates"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimeTemplates"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Create.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimeTemplates"
        \.notebookRuntimeTemplateId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimeTemplates"
        \.notebookRuntimeTemplateId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Update.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimeTemplates"
        \.notebookRuntimeTemplateId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimeTemplates"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.GetIamPolicyQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.SetDefault: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimeTemplates:setDefault"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.SetDefaultQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.SetDefault.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimeTemplates"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.SetIamPolicy.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimeTemplates"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.TestIamPermissionsQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request {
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

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("notebookRuntimeTemplateId")
        public var notebookRuntimeTemplateId: String?
        public var fields: String?

        public init(notebookRuntimeTemplateId: String? = nil, fields: String? = nil) {
            self.notebookRuntimeTemplateId = notebookRuntimeTemplateId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataPersistentDiskSpec")
        public var dataPersistentDiskSpec: Google.VertexAI.GoogleCloudAiplatformV1PersistentDiskSpec?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        @Named("eucConfig")
        public var eucConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookEucConfig?
        @Named("idleShutdownConfig")
        public var idleShutdownConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookIdleShutdownConfig?
        @Named("isDefault")
        public var isDefault: Bool?
        public var labels: [String: String]?
        @Named("machineSpec")
        public var machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec?
        public var name: String?
        @Named("networkSpec")
        public var networkSpec: Google.VertexAI.GoogleCloudAiplatformV1NetworkSpec?
        @Named("networkTags")
        public var networkTags: [String]?
        @Named("notebookRuntimeType")
        public var notebookRuntimeType: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Create.NotebookRuntimeType?
        @Named("reservationAffinity")
        public var reservationAffinity: Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity?
        @Named("serviceAccount")
        public var serviceAccount: String?
        @Named("shieldedVmConfig")
        public var shieldedVmConfig: Google.VertexAI.GoogleCloudAiplatformV1ShieldedVmConfig?
        @Named("softwareConfig")
        public var softwareConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookSoftwareConfig?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataPersistentDiskSpec: Google.VertexAI.GoogleCloudAiplatformV1PersistentDiskSpec? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            eucConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookEucConfig? = nil,
            idleShutdownConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookIdleShutdownConfig? = nil,
            isDefault: Bool? = nil,
            labels: [String: String]? = nil,
            machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec? = nil,
            name: String? = nil,
            networkSpec: Google.VertexAI.GoogleCloudAiplatformV1NetworkSpec? = nil,
            networkTags: [String]? = nil,
            notebookRuntimeType: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Create.NotebookRuntimeType? = nil,
            reservationAffinity: Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity? = nil,
            serviceAccount: String? = nil,
            shieldedVmConfig: Google.VertexAI.GoogleCloudAiplatformV1ShieldedVmConfig? = nil,
            softwareConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookSoftwareConfig? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.dataPersistentDiskSpec = dataPersistentDiskSpec
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.eucConfig = eucConfig
            self.idleShutdownConfig = idleShutdownConfig
            self.isDefault = isDefault
            self.labels = labels
            self.machineSpec = machineSpec
            self.name = name
            self.networkSpec = networkSpec
            self.networkTags = networkTags
            self.notebookRuntimeType = notebookRuntimeType
            self.reservationAffinity = reservationAffinity
            self.serviceAccount = serviceAccount
            self.shieldedVmConfig = shieldedVmConfig
            self.softwareConfig = softwareConfig
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request {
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

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataPersistentDiskSpec")
        public var dataPersistentDiskSpec: Google.VertexAI.GoogleCloudAiplatformV1PersistentDiskSpec?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        @Named("eucConfig")
        public var eucConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookEucConfig?
        @Named("idleShutdownConfig")
        public var idleShutdownConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookIdleShutdownConfig?
        @Named("isDefault")
        public var isDefault: Bool?
        public var labels: [String: String]?
        @Named("machineSpec")
        public var machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec?
        public var name: String?
        @Named("networkSpec")
        public var networkSpec: Google.VertexAI.GoogleCloudAiplatformV1NetworkSpec?
        @Named("networkTags")
        public var networkTags: [String]?
        @Named("notebookRuntimeType")
        public var notebookRuntimeType: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Update.NotebookRuntimeType?
        @Named("reservationAffinity")
        public var reservationAffinity: Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity?
        @Named("serviceAccount")
        public var serviceAccount: String?
        @Named("shieldedVmConfig")
        public var shieldedVmConfig: Google.VertexAI.GoogleCloudAiplatformV1ShieldedVmConfig?
        @Named("softwareConfig")
        public var softwareConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookSoftwareConfig?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataPersistentDiskSpec: Google.VertexAI.GoogleCloudAiplatformV1PersistentDiskSpec? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            eucConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookEucConfig? = nil,
            idleShutdownConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookIdleShutdownConfig? = nil,
            isDefault: Bool? = nil,
            labels: [String: String]? = nil,
            machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec? = nil,
            name: String? = nil,
            networkSpec: Google.VertexAI.GoogleCloudAiplatformV1NetworkSpec? = nil,
            networkTags: [String]? = nil,
            notebookRuntimeType: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Update.NotebookRuntimeType? = nil,
            reservationAffinity: Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity? = nil,
            serviceAccount: String? = nil,
            shieldedVmConfig: Google.VertexAI.GoogleCloudAiplatformV1ShieldedVmConfig? = nil,
            softwareConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookSoftwareConfig? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.dataPersistentDiskSpec = dataPersistentDiskSpec
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.eucConfig = eucConfig
            self.idleShutdownConfig = idleShutdownConfig
            self.isDefault = isDefault
            self.labels = labels
            self.machineSpec = machineSpec
            self.name = name
            self.networkSpec = networkSpec
            self.networkTags = networkTags
            self.notebookRuntimeType = notebookRuntimeType
            self.reservationAffinity = reservationAffinity
            self.serviceAccount = serviceAccount
            self.shieldedVmConfig = shieldedVmConfig
            self.softwareConfig = softwareConfig
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        @Named("options.requestedPolicyVersion")
        public var optionsRequestedPolicyVersion: Int32?
        public var fields: String?

        public init(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) {
            self.optionsRequestedPolicyVersion = optionsRequestedPolicyVersion
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetDefaultQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetDefault: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.VertexAI.GoogleIamV1Policy

        public init(policy: Google.VertexAI.GoogleIamV1Policy) {
            self.policy = policy
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TestIamPermissionsQuery: Hashable, Sendable, Form.Coded {
        public var permissions: [String]?
        public var fields: String?

        public init(permissions: [String]? = nil, fields: String? = nil) {
            self.permissions = permissions
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Create.NotebookRuntimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOTEBOOK_RUNTIME_TYPE_UNSPECIFIED": .notebookRuntimeTypeUnspecified
            case "USER_DEFINED": .userDefined
            case "ONE_CLICK": .oneClick
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notebookRuntimeTypeUnspecified: "NOTEBOOK_RUNTIME_TYPE_UNSPECIFIED"
        case .userDefined: "USER_DEFINED"
        case .oneClick: "ONE_CLICK"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Create {
    public enum NotebookRuntimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notebookRuntimeTypeUnspecified
        case userDefined
        case oneClick
        case other(String)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Update.NotebookRuntimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOTEBOOK_RUNTIME_TYPE_UNSPECIFIED": .notebookRuntimeTypeUnspecified
            case "USER_DEFINED": .userDefined
            case "ONE_CLICK": .oneClick
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notebookRuntimeTypeUnspecified: "NOTEBOOK_RUNTIME_TYPE_UNSPECIFIED"
        case .userDefined: "USER_DEFINED"
        case .oneClick: "ONE_CLICK"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Update {
    public enum NotebookRuntimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notebookRuntimeTypeUnspecified
        case userDefined
        case oneClick
        case other(String)
    }
}
