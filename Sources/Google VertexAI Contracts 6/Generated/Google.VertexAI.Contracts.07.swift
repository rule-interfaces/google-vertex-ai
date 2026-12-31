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

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations { get }
            var timeSeries: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries { get }
            func write(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                runId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.WriteQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.Write
            ) async throws(Google.VertexAI.Failure) -> JSON
            func batchCreate(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.BatchCreateQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.BatchCreate
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchCreateTensorboardRunsResponse
            func list(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTensorboardRunsResponse
            func create(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.CreateQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardRun
            func get(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                runId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardRun
            func update(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                runId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardRun
            func delete(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                runId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs: HTTP.Interface {}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.BatchCreate: HTTP.Operation {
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
        \.experimentId
        "runs:batchCreate"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.BatchCreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.BatchCreate.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.List: HTTP.Operation {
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
        "runs"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Create: HTTP.Operation {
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
        \.experimentId
        "runs"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.Create.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "tensorboards")
        HTTP.Segment.Value<String>(after: "experiments")
        HTTP.Segment.Value<String>(after: "runs")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "tensorboards")
        HTTP.Segment.Value<String>(after: "experiments")
        HTTP.Segment.Value<String>(after: "runs")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.Update.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "tensorboards")
        HTTP.Segment.Value<String>(after: "experiments")
        HTTP.Segment.Value<String>(after: "runs")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Write: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "tensorboards")
        HTTP.Segment.Value<String>(after: "experiments")
        HTTP.Segment.Value<String>(after: "runs", ending: ":write")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.WriteQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.Write.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs {
    public enum Request {}
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchCreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchCreate: Hashable, Sendable, JSON.Coded {
        public var requests: [Google.VertexAI.GoogleCloudAiplatformV1CreateTensorboardRunRequest]

        public init(requests: [Google.VertexAI.GoogleCloudAiplatformV1CreateTensorboardRunRequest]) {
            self.requests = requests
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request {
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

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("tensorboardRunId")
        public var tensorboardRunId: String?
        public var fields: String?

        public init(tensorboardRunId: String? = nil, fields: String? = nil) {
            self.tensorboardRunId = tensorboardRunId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request {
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
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.etag = etag
            self.labels = labels
            self.name = name
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request {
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

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request {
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
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.etag = etag
            self.labels = labels
            self.name = name
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct WriteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Write: Hashable, Sendable, JSON.Coded {
        @Named("tensorboardRun")
        public var tensorboardRun: String?
        @Named("timeSeriesData")
        public var timeSeriesData: [Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesData]?

        public init(tensorboardRun: String? = nil, timeSeriesData: [Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesData]? = nil) {
            self.tensorboardRun = tensorboardRun
            self.timeSeriesData = timeSeriesData
        }
    }
}
