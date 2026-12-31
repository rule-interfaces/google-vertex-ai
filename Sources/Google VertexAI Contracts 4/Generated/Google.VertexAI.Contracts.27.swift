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
    public struct PipelineJobs: PipelineJobs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations { get }
            func cancel(projectId: String, locationId: String, pipelineJobId: String, _ request: JSON) async throws(Google.VertexAI.Failure)
            func batchCancel(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchCancelQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchCancel
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func batchDelete(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchDeleteQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchDelete
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListPipelineJobsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.CreateQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PipelineJob
            func get(
                projectId: String,
                locationId: String,
                pipelineJobId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PipelineJob
            func delete(
                projectId: String,
                locationId: String,
                pipelineJobId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.BatchCancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "pipelineJobs:batchCancel"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchCancelQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchCancel.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.BatchDelete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "pipelineJobs:batchDelete"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchDeleteQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchDelete.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "pipelineJobs"
        HTTP.Segment.Value<String>(ending: ":cancel")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "pipelineJobs"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "pipelineJobs"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.Create.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "pipelineJobs"
        \.pipelineJobId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "pipelineJobs"
        \.pipelineJobId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchCancelQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchCancel: Hashable, Sendable, JSON.Coded {
        public var names: [String]

        public init(names: [String]) {
            self.names = names
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchDeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchDelete: Hashable, Sendable, JSON.Coded {
        public var names: [String]

        public init(names: [String]) {
            self.names = names
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request {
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

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("pipelineJobId")
        public var pipelineJobId: String?
        public var fields: String?

        public init(pipelineJobId: String? = nil, fields: String? = nil) {
            self.pipelineJobId = pipelineJobId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Google.VertexAI.GoogleRpcStatus?
        @Named("jobDetail")
        public var jobDetail: Google.VertexAI.GoogleCloudAiplatformV1PipelineJobDetail?
        public var labels: [String: String]?
        public var name: String?
        public var network: String?
        @Named("pipelineSpec")
        public var pipelineSpec: [String: JSON]?
        @Named("preflightValidations")
        public var preflightValidations: Bool?
        @Named("pscInterfaceConfig")
        public var pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig?
        @Named("reservedIpRanges")
        public var reservedIpRanges: [String]?
        @Named("runtimeConfig")
        public var runtimeConfig: Google.VertexAI.GoogleCloudAiplatformV1PipelineJobRuntimeConfig?
        @Named("scheduleName")
        public var scheduleName: String?
        @Named("serviceAccount")
        public var serviceAccount: String?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.Create.State?
        @Named("templateMetadata")
        public var templateMetadata: Google.VertexAI.GoogleCloudAiplatformV1PipelineTemplateMetadata?
        @Named("templateUri")
        public var templateUri: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            jobDetail: Google.VertexAI.GoogleCloudAiplatformV1PipelineJobDetail? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            network: String? = nil,
            pipelineSpec: [String: JSON]? = nil,
            preflightValidations: Bool? = nil,
            pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig? = nil,
            reservedIpRanges: [String]? = nil,
            runtimeConfig: Google.VertexAI.GoogleCloudAiplatformV1PipelineJobRuntimeConfig? = nil,
            scheduleName: String? = nil,
            serviceAccount: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.Create.State? = nil,
            templateMetadata: Google.VertexAI.GoogleCloudAiplatformV1PipelineTemplateMetadata? = nil,
            templateUri: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.endTime = endTime
            self.error = error
            self.jobDetail = jobDetail
            self.labels = labels
            self.name = name
            self.network = network
            self.pipelineSpec = pipelineSpec
            self.preflightValidations = preflightValidations
            self.pscInterfaceConfig = pscInterfaceConfig
            self.reservedIpRanges = reservedIpRanges
            self.runtimeConfig = runtimeConfig
            self.scheduleName = scheduleName
            self.serviceAccount = serviceAccount
            self.startTime = startTime
            self.state = state
            self.templateMetadata = templateMetadata
            self.templateUri = templateUri
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PIPELINE_STATE_UNSPECIFIED": .pipelineStateUnspecified
            case "PIPELINE_STATE_QUEUED": .pipelineStateQueued
            case "PIPELINE_STATE_PENDING": .pipelineStatePending
            case "PIPELINE_STATE_RUNNING": .pipelineStateRunning
            case "PIPELINE_STATE_SUCCEEDED": .pipelineStateSucceeded
            case "PIPELINE_STATE_FAILED": .pipelineStateFailed
            case "PIPELINE_STATE_CANCELLING": .pipelineStateCancelling
            case "PIPELINE_STATE_CANCELLED": .pipelineStateCancelled
            case "PIPELINE_STATE_PAUSED": .pipelineStatePaused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pipelineStateUnspecified: "PIPELINE_STATE_UNSPECIFIED"
        case .pipelineStateQueued: "PIPELINE_STATE_QUEUED"
        case .pipelineStatePending: "PIPELINE_STATE_PENDING"
        case .pipelineStateRunning: "PIPELINE_STATE_RUNNING"
        case .pipelineStateSucceeded: "PIPELINE_STATE_SUCCEEDED"
        case .pipelineStateFailed: "PIPELINE_STATE_FAILED"
        case .pipelineStateCancelling: "PIPELINE_STATE_CANCELLING"
        case .pipelineStateCancelled: "PIPELINE_STATE_CANCELLED"
        case .pipelineStatePaused: "PIPELINE_STATE_PAUSED"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pipelineStateUnspecified
        case pipelineStateQueued
        case pipelineStatePending
        case pipelineStateRunning
        case pipelineStateSucceeded
        case pipelineStateFailed
        case pipelineStateCancelling
        case pipelineStateCancelled
        case pipelineStatePaused
        case other(String)
    }
}
