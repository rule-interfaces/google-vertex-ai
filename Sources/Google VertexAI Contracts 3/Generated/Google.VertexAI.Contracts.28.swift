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

extension GoogleVertexAIContracts3.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MetadataStores: MetadataStores.Interface, Sendable {
        public protocol Interface {
            var artifacts: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts { get }
            var contexts: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts { get }
            var executions: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions { get }
            var metadataSchemas: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas { get }
            var operations: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations { get }
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListMetadataStoresResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.CreateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1MetadataStore
            func delete(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.Create.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("metadataStoreId")
        public var metadataStoreId: String?
        public var fields: String?

        public init(metadataStoreId: String? = nil, fields: String? = nil) {
            self.metadataStoreId = metadataStoreId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataplexConfig")
        public var dataplexConfig: Google.VertexAI.GoogleCloudAiplatformV1MetadataStoreDataplexConfig?
        public var description: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var name: String?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1MetadataStoreMetadataStoreState?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataplexConfig: Google.VertexAI.GoogleCloudAiplatformV1MetadataStoreDataplexConfig? = nil,
            description: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            name: String? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1MetadataStoreMetadataStoreState? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.dataplexConfig = dataplexConfig
            self.description = description
            self.encryptionSpec = encryptionSpec
            self.name = name
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?
        public var fields: String?

        public init(force: Bool? = nil, fields: String? = nil) {
            self.force = force
            self.fields = fields
        }
    }
}
