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

extension GoogleVertexAIContracts2.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeploymentResourcePools: DeploymentResourcePools.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations { get }
            func queryDeployedModels(
                projectId: String,
                locationId: String,
                deploymentResourcePoolId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.QueryDeployedModelsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1QueryDeployedModelsResponse
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListDeploymentResourcePoolsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.CreateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                deploymentResourcePoolId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DeploymentResourcePool
            func update(
                projectId: String,
                locationId: String,
                deploymentResourcePoolId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                deploymentResourcePoolId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools: HTTP.Interface {}

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "deploymentResourcePools"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "deploymentResourcePools"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.Create.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "deploymentResourcePools"
        \.deploymentResourcePoolId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "deploymentResourcePools"
        \.deploymentResourcePoolId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.Update.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "deploymentResourcePools"
        \.deploymentResourcePoolId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.QueryDeployedModels: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "deploymentResourcePools"
        HTTP.Segment.Value<String>(ending: ":queryDeployedModels")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.QueryDeployedModelsQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools {
    public enum Request {}
}

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("deploymentResourcePool")
        public var deploymentResourcePool: Google.VertexAI.GoogleCloudAiplatformV1DeploymentResourcePool
        @Named("deploymentResourcePoolId")
        public var deploymentResourcePoolId: String

        public init(deploymentResourcePool: Google.VertexAI.GoogleCloudAiplatformV1DeploymentResourcePool, deploymentResourcePoolId: String) {
            self.deploymentResourcePool = deploymentResourcePool
            self.deploymentResourcePoolId = deploymentResourcePoolId
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dedicatedResources")
        public var dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1DedicatedResources?
        @Named("disableContainerLogging")
        public var disableContainerLogging: Bool?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var name: String?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("serviceAccount")
        public var serviceAccount: String?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1DedicatedResources? = nil,
            disableContainerLogging: Bool? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            name: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            serviceAccount: String? = nil
        ) {
            self.createTime = createTime
            self.dedicatedResources = dedicatedResources
            self.disableContainerLogging = disableContainerLogging
            self.encryptionSpec = encryptionSpec
            self.name = name
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.serviceAccount = serviceAccount
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct QueryDeployedModelsQuery: Hashable, Sendable, Form.Coded {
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
