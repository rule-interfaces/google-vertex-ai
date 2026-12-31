public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4648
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
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4648
public import JSON_Macros

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeSeries: TimeSeries.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations { get }
            func exportTensorboardTimeSeries(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                runId: String,
                timeSeriesId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ExportTensorboardTimeSeriesQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ExportTensorboardTimeSeries
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ExportTensorboardTimeSeriesDataResponse
            func read(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                runId: String,
                timeSeriesId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ReadQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardTimeSeriesDataResponse
            func readBlobData(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                runId: String,
                timeSeriesId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ReadBlobDataQuery
            ) async throws(Google.VertexAI.Failure) -> [Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardBlobDataResponse]
            func list(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                runId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTensorboardTimeSeriesResponse
            func create(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                runId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.CreateQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries
            func get(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                runId: String,
                timeSeriesId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries
            func update(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                runId: String,
                timeSeriesId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries
            func delete(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                experimentId: String,
                runId: String,
                timeSeriesId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries: HTTP.Interface {}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "tensorboards")
        HTTP.Segment.Value<String>(after: "experiments")
        HTTP.Segment.Value<String>(after: "runs")
        "timeSeries"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "tensorboards")
        HTTP.Segment.Value<String>(after: "experiments")
        HTTP.Segment.Value<String>(after: "runs")
        "timeSeries"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Create.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "tensorboards")
        HTTP.Segment.Value<String>(after: "experiments")
        HTTP.Segment.Value<String>(after: "runs")
        HTTP.Segment.Value<String>(after: "timeSeries")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "tensorboards")
        HTTP.Segment.Value<String>(after: "experiments")
        HTTP.Segment.Value<String>(after: "runs")
        HTTP.Segment.Value<String>(after: "timeSeries")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Update.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "tensorboards")
        HTTP.Segment.Value<String>(after: "experiments")
        HTTP.Segment.Value<String>(after: "runs")
        HTTP.Segment.Value<String>(after: "timeSeries")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.ExportTensorboardTimeSeries: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "tensorboards")
        HTTP.Segment.Value<String>(after: "experiments")
        HTTP.Segment.Value<String>(after: "runs")
        HTTP.Segment.Value<String>(after: "timeSeries", ending: ":exportTensorboardTimeSeries")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ExportTensorboardTimeSeriesQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ExportTensorboardTimeSeries.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Read: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "tensorboards")
        HTTP.Segment.Value<String>(after: "experiments")
        HTTP.Segment.Value<String>(after: "runs")
        HTTP.Segment.Value<String>(after: "timeSeries", ending: ":read")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ReadQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.ReadBlobData: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "tensorboards")
        HTTP.Segment.Value<String>(after: "experiments")
        HTTP.Segment.Value<String>(after: "runs")
        HTTP.Segment.Value<String>(after: "timeSeries", ending: ":readBlobData")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ReadBlobDataQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries {
    public enum Request {}
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request {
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

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("tensorboardTimeSeriesId")
        public var tensorboardTimeSeriesId: String?
        public var fields: String?

        public init(tensorboardTimeSeriesId: String? = nil, fields: String? = nil) {
            self.tensorboardTimeSeriesId = tensorboardTimeSeriesId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var etag: String?
        public var metadata: Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeriesMetadata?
        public var name: String?
        @Named("pluginData")
        public var pluginData: IETF.RFC.`4648`.Base64.Bytes?
        @Named("pluginName")
        public var pluginName: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("valueType")
        public var valueType: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Create.ValueType?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            metadata: Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeriesMetadata? = nil,
            name: String? = nil,
            pluginData: IETF.RFC.`4648`.Base64.Bytes? = nil,
            pluginName: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            valueType: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Create.ValueType? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.etag = etag
            self.metadata = metadata
            self.name = name
            self.pluginData = pluginData
            self.pluginName = pluginName
            self.updateTime = updateTime
            self.valueType = valueType
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request {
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

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var etag: String?
        public var metadata: Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeriesMetadata?
        public var name: String?
        @Named("pluginData")
        public var pluginData: IETF.RFC.`4648`.Base64.Bytes?
        @Named("pluginName")
        public var pluginName: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("valueType")
        public var valueType: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Update.ValueType?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            metadata: Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeriesMetadata? = nil,
            name: String? = nil,
            pluginData: IETF.RFC.`4648`.Base64.Bytes? = nil,
            pluginName: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            valueType: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Update.ValueType? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.etag = etag
            self.metadata = metadata
            self.name = name
            self.pluginData = pluginData
            self.pluginName = pluginName
            self.updateTime = updateTime
            self.valueType = valueType
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExportTensorboardTimeSeriesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportTensorboardTimeSeries: Hashable, Sendable, JSON.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?

        public init(filter: String? = nil, orderBy: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReadQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("maxDataPoints")
        public var maxDataPoints: Int32?
        public var fields: String?

        public init(filter: String? = nil, maxDataPoints: Int32? = nil, fields: String? = nil) {
            self.filter = filter
            self.maxDataPoints = maxDataPoints
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReadBlobDataQuery: Hashable, Sendable, Form.Coded {
        @Named("blobIds")
        public var blobIds: [String]?
        public var fields: String?

        public init(blobIds: [String]? = nil, fields: String? = nil) {
            self.blobIds = blobIds
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Create.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VALUE_TYPE_UNSPECIFIED": .valueTypeUnspecified
            case "SCALAR": .scalar
            case "TENSOR": .tensor
            case "BLOB_SEQUENCE": .blobSequence
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valueTypeUnspecified: "VALUE_TYPE_UNSPECIFIED"
        case .scalar: "SCALAR"
        case .tensor: "TENSOR"
        case .blobSequence: "BLOB_SEQUENCE"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Create {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valueTypeUnspecified
        case scalar
        case tensor
        case blobSequence
        case other(String)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Update.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VALUE_TYPE_UNSPECIFIED": .valueTypeUnspecified
            case "SCALAR": .scalar
            case "TENSOR": .tensor
            case "BLOB_SEQUENCE": .blobSequence
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valueTypeUnspecified: "VALUE_TYPE_UNSPECIFIED"
        case .scalar: "SCALAR"
        case .tensor: "TENSOR"
        case .blobSequence: "BLOB_SEQUENCE"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Update {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valueTypeUnspecified
        case scalar
        case tensor
        case blobSequence
        case other(String)
    }
}
