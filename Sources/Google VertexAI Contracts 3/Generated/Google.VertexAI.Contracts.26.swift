public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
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

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MetadataSchemas: MetadataSchemas.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListMetadataSchemasResponse
            func create(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.CreateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1MetadataSchema
            func get(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                metadataSchemaId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1MetadataSchema
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "metadataSchemas"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "metadataSchemas"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.Create.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "metadataSchemas"
        \.metadataSchemaId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("metadataSchemaId")
        public var metadataSchemaId: String?
        public var fields: String?

        public init(metadataSchemaId: String? = nil, fields: String? = nil) {
            self.metadataSchemaId = metadataSchemaId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var name: String?
        public var schema: String?
        @Named("schemaType")
        public var schemaType: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.Create.SchemaType?
        @Named("schemaVersion")
        public var schemaVersion: String?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            name: String? = nil,
            schema: String? = nil,
            schemaType: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.Create.SchemaType? = nil,
            schemaVersion: String? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.name = name
            self.schema = schema
            self.schemaType = schemaType
            self.schemaVersion = schemaVersion
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.Create.SchemaType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METADATA_SCHEMA_TYPE_UNSPECIFIED": .metadataSchemaTypeUnspecified
            case "ARTIFACT_TYPE": .artifactType
            case "EXECUTION_TYPE": .executionType
            case "CONTEXT_TYPE": .contextType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metadataSchemaTypeUnspecified: "METADATA_SCHEMA_TYPE_UNSPECIFIED"
        case .artifactType: "ARTIFACT_TYPE"
        case .executionType: "EXECUTION_TYPE"
        case .contextType: "CONTEXT_TYPE"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.Create {
    public enum SchemaType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metadataSchemaTypeUnspecified
        case artifactType
        case executionType
        case contextType
        case other(String)
    }
}
