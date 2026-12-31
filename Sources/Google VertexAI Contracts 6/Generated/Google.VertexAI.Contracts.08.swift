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

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Experiments: Experiments.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations { get }
            var runs: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs { get }
            func batchCreate(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.BatchCreateQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.BatchCreate
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchCreateTensorboardTimeSeriesResponse
            func write(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.WriteQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.Write
            ) async throws(Google.VertexAI.Failure) -> JSON
            func list(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTensorboardExperimentsResponse
            func create(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.CreateQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardExperiment
            func get(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardExperiment
            func update(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardExperiment
            func delete(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments: HTTP.Interface {}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.BatchCreate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tensorboards"
        \.tensorboardId
        "experiments"
        HTTP.Segment.Value<String>(ending: ":batchCreate")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.BatchCreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.BatchCreate.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tensorboards"
        \.tensorboardId
        "experiments"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tensorboards"
        \.tensorboardId
        "experiments"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.Create.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tensorboards"
        \.tensorboardId
        "experiments"
        \.experimentId
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tensorboards"
        \.tensorboardId
        "experiments"
        \.experimentId
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.Update.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tensorboards"
        \.tensorboardId
        "experiments"
        \.experimentId
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Write: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tensorboards"
        \.tensorboardId
        "experiments"
        HTTP.Segment.Value<String>(ending: ":write")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.WriteQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.Write.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments {
    public enum Request {}
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchCreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchCreate: Hashable, Sendable, JSON.Coded {
        public var requests: [Google.VertexAI.GoogleCloudAiplatformV1CreateTensorboardTimeSeriesRequest]

        public init(requests: [Google.VertexAI.GoogleCloudAiplatformV1CreateTensorboardTimeSeriesRequest]) {
            self.requests = requests
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request {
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

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("tensorboardExperimentId")
        public var tensorboardExperimentId: String?
        public var fields: String?

        public init(tensorboardExperimentId: String? = nil, fields: String? = nil) {
            self.tensorboardExperimentId = tensorboardExperimentId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        public var source: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            source: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.etag = etag
            self.labels = labels
            self.name = name
            self.source = source
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request {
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

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        public var source: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            source: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.etag = etag
            self.labels = labels
            self.name = name
            self.source = source
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct WriteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Write: Hashable, Sendable, JSON.Coded {
        @Named("writeRunDataRequests")
        public var writeRunDataRequests: [Google.VertexAI.GoogleCloudAiplatformV1WriteTensorboardRunDataRequest]

        public init(writeRunDataRequests: [Google.VertexAI.GoogleCloudAiplatformV1WriteTensorboardRunDataRequest]) {
            self.writeRunDataRequests = writeRunDataRequests
        }
    }
}
