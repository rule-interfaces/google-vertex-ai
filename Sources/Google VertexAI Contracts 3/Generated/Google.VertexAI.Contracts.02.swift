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

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations { get }
            func batchCreate(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.BatchCreateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.BatchCreate
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func list(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFeaturesResponse
            func create(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.CreateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                featureId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Feature
            func update(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                featureId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Feature
            func delete(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                featureId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.BatchCreate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        \.entityTypeId
        "features:batchCreate"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.BatchCreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.BatchCreate.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        \.entityTypeId
        "features"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        \.entityTypeId
        "features"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Create.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "featurestores")
        HTTP.Segment.Value<String>(after: "entityTypes")
        HTTP.Segment.Value<String>(after: "features")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "featurestores")
        HTTP.Segment.Value<String>(after: "entityTypes")
        HTTP.Segment.Value<String>(after: "features")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Update.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "featurestores")
        HTTP.Segment.Value<String>(after: "entityTypes")
        HTTP.Segment.Value<String>(after: "features")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchCreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchCreate: Hashable, Sendable, JSON.Coded {
        public var requests: [Google.VertexAI.GoogleCloudAiplatformV1CreateFeatureRequest]

        public init(requests: [Google.VertexAI.GoogleCloudAiplatformV1CreateFeatureRequest]) {
            self.requests = requests
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("latestStatsCount")
        public var latestStatsCount: Int32?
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
            latestStatsCount: Int32? = nil,
            orderBy: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
            fields: String? = nil
        ) {
            self.filter = filter
            self.latestStatsCount = latestStatsCount
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readMask = readMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("featureId")
        public var featureId: String?
        public var fields: String?

        public init(featureId: String? = nil, fields: String? = nil) {
            self.featureId = featureId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("disableMonitoring")
        public var disableMonitoring: Bool?
        public var etag: String?
        public var labels: [String: String]?
        @Named("monitoringStatsAnomalies")
        public var monitoringStatsAnomalies: [Google.VertexAI.GoogleCloudAiplatformV1FeatureMonitoringStatsAnomaly]?
        public var name: String?
        @Named("pointOfContact")
        public var pointOfContact: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("valueType")
        public var valueType: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Create.ValueType?
        @Named("versionColumnName")
        public var versionColumnName: String?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            disableMonitoring: Bool? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            monitoringStatsAnomalies: [Google.VertexAI.GoogleCloudAiplatformV1FeatureMonitoringStatsAnomaly]? = nil,
            name: String? = nil,
            pointOfContact: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            valueType: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Create.ValueType? = nil,
            versionColumnName: String? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.disableMonitoring = disableMonitoring
            self.etag = etag
            self.labels = labels
            self.monitoringStatsAnomalies = monitoringStatsAnomalies
            self.name = name
            self.pointOfContact = pointOfContact
            self.updateTime = updateTime
            self.valueType = valueType
            self.versionColumnName = versionColumnName
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("disableMonitoring")
        public var disableMonitoring: Bool?
        public var etag: String?
        public var labels: [String: String]?
        @Named("monitoringStatsAnomalies")
        public var monitoringStatsAnomalies: [Google.VertexAI.GoogleCloudAiplatformV1FeatureMonitoringStatsAnomaly]?
        public var name: String?
        @Named("pointOfContact")
        public var pointOfContact: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("valueType")
        public var valueType: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Update.ValueType?
        @Named("versionColumnName")
        public var versionColumnName: String?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            disableMonitoring: Bool? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            monitoringStatsAnomalies: [Google.VertexAI.GoogleCloudAiplatformV1FeatureMonitoringStatsAnomaly]? = nil,
            name: String? = nil,
            pointOfContact: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            valueType: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Update.ValueType? = nil,
            versionColumnName: String? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.disableMonitoring = disableMonitoring
            self.etag = etag
            self.labels = labels
            self.monitoringStatsAnomalies = monitoringStatsAnomalies
            self.name = name
            self.pointOfContact = pointOfContact
            self.updateTime = updateTime
            self.valueType = valueType
            self.versionColumnName = versionColumnName
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Create.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VALUE_TYPE_UNSPECIFIED": .valueTypeUnspecified
            case "BOOL": .bool
            case "BOOL_ARRAY": .boolArray
            case "DOUBLE": .double
            case "DOUBLE_ARRAY": .doubleArray
            case "INT64": .int64
            case "INT64_ARRAY": .int64Array
            case "STRING": .string
            case "STRING_ARRAY": .stringArray
            case "BYTES": .bytes
            case "STRUCT": .`struct`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valueTypeUnspecified: "VALUE_TYPE_UNSPECIFIED"
        case .bool: "BOOL"
        case .boolArray: "BOOL_ARRAY"
        case .double: "DOUBLE"
        case .doubleArray: "DOUBLE_ARRAY"
        case .int64: "INT64"
        case .int64Array: "INT64_ARRAY"
        case .string: "STRING"
        case .stringArray: "STRING_ARRAY"
        case .bytes: "BYTES"
        case .`struct`: "STRUCT"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Create {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valueTypeUnspecified
        case bool
        case boolArray
        case double
        case doubleArray
        case int64
        case int64Array
        case string
        case stringArray
        case bytes
        case `struct`
        case other(String)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Update.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VALUE_TYPE_UNSPECIFIED": .valueTypeUnspecified
            case "BOOL": .bool
            case "BOOL_ARRAY": .boolArray
            case "DOUBLE": .double
            case "DOUBLE_ARRAY": .doubleArray
            case "INT64": .int64
            case "INT64_ARRAY": .int64Array
            case "STRING": .string
            case "STRING_ARRAY": .stringArray
            case "BYTES": .bytes
            case "STRUCT": .`struct`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valueTypeUnspecified: "VALUE_TYPE_UNSPECIFIED"
        case .bool: "BOOL"
        case .boolArray: "BOOL_ARRAY"
        case .double: "DOUBLE"
        case .doubleArray: "DOUBLE_ARRAY"
        case .int64: "INT64"
        case .int64Array: "INT64_ARRAY"
        case .string: "STRING"
        case .stringArray: "STRING_ARRAY"
        case .bytes: "BYTES"
        case .`struct`: "STRUCT"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Update {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valueTypeUnspecified
        case bool
        case boolArray
        case double
        case doubleArray
        case int64
        case int64Array
        case string
        case stringArray
        case bytes
        case `struct`
        case other(String)
    }
}
