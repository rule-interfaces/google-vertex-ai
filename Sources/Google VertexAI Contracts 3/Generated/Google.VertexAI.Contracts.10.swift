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

extension GoogleVertexAIContracts3.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IndexEndpoints: IndexEndpoints.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations { get }
            func deployIndex(
                projectId: String,
                locationId: String,
                indexEndpointId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.DeployIndexQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.DeployIndex
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func findNeighbors(
                projectId: String,
                locationId: String,
                indexEndpointId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.FindNeighborsQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.FindNeighbors
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsResponse
            func mutateDeployedIndex(
                projectId: String,
                locationId: String,
                indexEndpointId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndexQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndex
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func readIndexDatapoints(
                projectId: String,
                locationId: String,
                indexEndpointId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.ReadIndexDatapointsQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.ReadIndexDatapoints
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReadIndexDatapointsResponse
            func undeployIndex(
                projectId: String,
                locationId: String,
                indexEndpointId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.UndeployIndexQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.UndeployIndex
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListIndexEndpointsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.CreateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                indexEndpointId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1IndexEndpoint
            func update(
                projectId: String,
                locationId: String,
                indexEndpointId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1IndexEndpoint
            func delete(
                projectId: String,
                locationId: String,
                indexEndpointId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexEndpoints"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexEndpoints"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.Create.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexEndpoints"
        \.indexEndpointId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexEndpoints"
        \.indexEndpointId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.Update.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexEndpoints"
        \.indexEndpointId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.DeployIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexEndpoints"
        HTTP.Segment.Value<String>(ending: ":deployIndex")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.DeployIndexQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.DeployIndex.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.FindNeighbors: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexEndpoints"
        HTTP.Segment.Value<String>(ending: ":findNeighbors")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.FindNeighborsQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.FindNeighbors.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.MutateDeployedIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexEndpoints"
        HTTP.Segment.Value<String>(ending: ":mutateDeployedIndex")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndexQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndex.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.ReadIndexDatapoints: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexEndpoints"
        HTTP.Segment.Value<String>(ending: ":readIndexDatapoints")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.ReadIndexDatapointsQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.ReadIndexDatapoints.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.UndeployIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexEndpoints"
        HTTP.Segment.Value<String>(ending: ":undeployIndex")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.UndeployIndexQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.UndeployIndex.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readMask = readMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deployedIndexes")
        public var deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex]?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("enablePrivateServiceConnect")
        public var enablePrivateServiceConnect: Bool?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        public var network: String?
        @Named("privateServiceConnectConfig")
        public var privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig?
        @Named("publicEndpointDomainName")
        public var publicEndpointDomainName: String?
        @Named("publicEndpointEnabled")
        public var publicEndpointEnabled: Bool?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex]? = nil,
            description: String? = nil,
            displayName: String? = nil,
            enablePrivateServiceConnect: Bool? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            network: String? = nil,
            privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig? = nil,
            publicEndpointDomainName: String? = nil,
            publicEndpointEnabled: Bool? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.deployedIndexes = deployedIndexes
            self.description = description
            self.displayName = displayName
            self.enablePrivateServiceConnect = enablePrivateServiceConnect
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.labels = labels
            self.name = name
            self.network = network
            self.privateServiceConnectConfig = privateServiceConnectConfig
            self.publicEndpointDomainName = publicEndpointDomainName
            self.publicEndpointEnabled = publicEndpointEnabled
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deployedIndexes")
        public var deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex]?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("enablePrivateServiceConnect")
        public var enablePrivateServiceConnect: Bool?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        public var network: String?
        @Named("privateServiceConnectConfig")
        public var privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig?
        @Named("publicEndpointDomainName")
        public var publicEndpointDomainName: String?
        @Named("publicEndpointEnabled")
        public var publicEndpointEnabled: Bool?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex]? = nil,
            description: String? = nil,
            displayName: String? = nil,
            enablePrivateServiceConnect: Bool? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            network: String? = nil,
            privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig? = nil,
            publicEndpointDomainName: String? = nil,
            publicEndpointEnabled: Bool? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.deployedIndexes = deployedIndexes
            self.description = description
            self.displayName = displayName
            self.enablePrivateServiceConnect = enablePrivateServiceConnect
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.labels = labels
            self.name = name
            self.network = network
            self.privateServiceConnectConfig = privateServiceConnectConfig
            self.publicEndpointDomainName = publicEndpointDomainName
            self.publicEndpointEnabled = publicEndpointEnabled
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeployIndexQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployIndex: Hashable, Sendable, JSON.Coded {
        @Named("deployedIndex")
        public var deployedIndex: Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex

        public init(deployedIndex: Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex) {
            self.deployedIndex = deployedIndex
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FindNeighborsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindNeighbors: Hashable, Sendable, JSON.Coded {
        @Named("deployedIndexId")
        public var deployedIndexId: String?
        public var queries: [Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsRequestQuery]?
        @Named("returnFullDatapoint")
        public var returnFullDatapoint: Bool?

        public init(deployedIndexId: String? = nil, queries: [Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsRequestQuery]? = nil, returnFullDatapoint: Bool? = nil) {
            self.deployedIndexId = deployedIndexId
            self.queries = queries
            self.returnFullDatapoint = returnFullDatapoint
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MutateDeployedIndexQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MutateDeployedIndex: Hashable, Sendable, JSON.Coded {
        @Named("automaticResources")
        public var automaticResources: Google.VertexAI.GoogleCloudAiplatformV1AutomaticResources?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dedicatedResources")
        public var dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1DedicatedResources?
        @Named("deployedIndexAuthConfig")
        public var deployedIndexAuthConfig: Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexAuthConfig?
        @Named("deploymentGroup")
        public var deploymentGroup: String?
        @Named("deploymentTier")
        public var deploymentTier: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndex.DeploymentTier?
        @Named("displayName")
        public var displayName: String?
        @Named("enableAccessLogging")
        public var enableAccessLogging: Bool?
        @Named("enableDatapointUpsertLogging")
        public var enableDatapointUpsertLogging: Bool?
        public var id: String?
        public var index: String?
        @Named("indexSyncTime")
        public var indexSyncTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("privateEndpoints")
        public var privateEndpoints: Google.VertexAI.GoogleCloudAiplatformV1IndexPrivateEndpoints?
        @Named("pscAutomationConfigs")
        public var pscAutomationConfigs: [Google.VertexAI.GoogleCloudAiplatformV1PSCAutomationConfig]?
        @Named("reservedIpRanges")
        public var reservedIpRanges: [String]?

        public init(
            automaticResources: Google.VertexAI.GoogleCloudAiplatformV1AutomaticResources? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1DedicatedResources? = nil,
            deployedIndexAuthConfig: Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexAuthConfig? = nil,
            deploymentGroup: String? = nil,
            deploymentTier: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndex.DeploymentTier? = nil,
            displayName: String? = nil,
            enableAccessLogging: Bool? = nil,
            enableDatapointUpsertLogging: Bool? = nil,
            id: String? = nil,
            index: String? = nil,
            indexSyncTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            privateEndpoints: Google.VertexAI.GoogleCloudAiplatformV1IndexPrivateEndpoints? = nil,
            pscAutomationConfigs: [Google.VertexAI.GoogleCloudAiplatformV1PSCAutomationConfig]? = nil,
            reservedIpRanges: [String]? = nil
        ) {
            self.automaticResources = automaticResources
            self.createTime = createTime
            self.dedicatedResources = dedicatedResources
            self.deployedIndexAuthConfig = deployedIndexAuthConfig
            self.deploymentGroup = deploymentGroup
            self.deploymentTier = deploymentTier
            self.displayName = displayName
            self.enableAccessLogging = enableAccessLogging
            self.enableDatapointUpsertLogging = enableDatapointUpsertLogging
            self.id = id
            self.index = index
            self.indexSyncTime = indexSyncTime
            self.privateEndpoints = privateEndpoints
            self.pscAutomationConfigs = pscAutomationConfigs
            self.reservedIpRanges = reservedIpRanges
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReadIndexDatapointsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadIndexDatapoints: Hashable, Sendable, JSON.Coded {
        @Named("deployedIndexId")
        public var deployedIndexId: String?
        public var ids: [String]?

        public init(deployedIndexId: String? = nil, ids: [String]? = nil) {
            self.deployedIndexId = deployedIndexId
            self.ids = ids
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UndeployIndexQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UndeployIndex: Hashable, Sendable, JSON.Coded {
        @Named("deployedIndexId")
        public var deployedIndexId: String

        public init(deployedIndexId: String) {
            self.deployedIndexId = deployedIndexId
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndex.DeploymentTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEPLOYMENT_TIER_UNSPECIFIED": .deploymentTierUnspecified
            case "STORAGE": .storage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deploymentTierUnspecified: "DEPLOYMENT_TIER_UNSPECIFIED"
        case .storage: "STORAGE"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndex {
    public enum DeploymentTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deploymentTierUnspecified
        case storage
        case other(String)
    }
}
