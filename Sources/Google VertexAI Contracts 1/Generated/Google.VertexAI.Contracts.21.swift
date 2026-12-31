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

extension GoogleVertexAIContracts1.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            var interactions: GoogleVertexAIContracts1.Projects.Locations.Agents.Interactions { get }
            func getIamPolicy(
                projectId: String,
                locationId: String,
                agentId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Agents.Request.GetIamPolicyQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func setIamPolicy(
                projectId: String,
                locationId: String,
                agentId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Agents.Request.SetIamPolicyQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Agents.Request.SetIamPolicy
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func testIamPermissions(
                projectId: String,
                locationId: String,
                agentId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Agents.Request.TestIamPermissionsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Agents.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListAgentsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Agents.Request.CreateQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Agents.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                agentId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Agents.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Agent
            func update(
                projectId: String,
                locationId: String,
                agentId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Agents.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Agents.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                agentId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Agents.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func search(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Agents.Request.SearchQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SearchAgentsResponse
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "agents"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Agents.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "agents"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Agents.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Agents.Request.Create.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "agents"
        \.agentId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Agents.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "agents"
        \.agentId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Agents.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Agents.Request.Update.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "agents"
        \.agentId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Agents.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "agents"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Agents.Request.GetIamPolicyQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "agents:search"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Agents.Request.SearchQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "agents"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Agents.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Agents.Request.SetIamPolicy.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "agents"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Agents.Request.TestIamPermissionsQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, orderBy: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("agentIdentity")
        public var agentIdentity: Google.VertexAI.GoogleCloudAiplatformV1AgentIdentity?
        @Named("aiApplication")
        public var aiApplication: String?
        @Named("allowedTeammates")
        public var allowedTeammates: Google.VertexAI.GoogleCloudAiplatformV1AllowedTeammates?
        public var baseAgent: String?
        public var baseEnvironment: JSON?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("effectiveIdentity")
        public var effectiveIdentity: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var id: String?
        @Named("memoryConfig")
        public var memoryConfig: Google.VertexAI.GoogleCloudAiplatformV1AgentMemoryConfig?
        public var metadata: [String: String]?
        @Named("modelConfig")
        public var modelConfig: Google.VertexAI.GoogleCloudAiplatformV1AgentModelConfig?
        public var name: String?
        public var object: String?
        @Named("observabilityConfig")
        public var observabilityConfig: Google.VertexAI.GoogleCloudAiplatformV1ObservabilityConfig?
        public var owner: Google.VertexAI.GoogleCloudAiplatformV1Principal?
        public var persona: Google.VertexAI.GoogleCloudAiplatformV1Persona?
        public var status: Google.VertexAI.GoogleCloudAiplatformV1AgentStatus?
        public var systemInstruction: String?
        public var tools: [Google.VertexAI.GoogleCloudAiplatformV1AgentTool]?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agentIdentity: Google.VertexAI.GoogleCloudAiplatformV1AgentIdentity? = nil,
            aiApplication: String? = nil,
            allowedTeammates: Google.VertexAI.GoogleCloudAiplatformV1AllowedTeammates? = nil,
            baseAgent: String? = nil,
            baseEnvironment: JSON? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            effectiveIdentity: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            id: String? = nil,
            memoryConfig: Google.VertexAI.GoogleCloudAiplatformV1AgentMemoryConfig? = nil,
            metadata: [String: String]? = nil,
            modelConfig: Google.VertexAI.GoogleCloudAiplatformV1AgentModelConfig? = nil,
            name: String? = nil,
            object: String? = nil,
            observabilityConfig: Google.VertexAI.GoogleCloudAiplatformV1ObservabilityConfig? = nil,
            owner: Google.VertexAI.GoogleCloudAiplatformV1Principal? = nil,
            persona: Google.VertexAI.GoogleCloudAiplatformV1Persona? = nil,
            status: Google.VertexAI.GoogleCloudAiplatformV1AgentStatus? = nil,
            systemInstruction: String? = nil,
            tools: [Google.VertexAI.GoogleCloudAiplatformV1AgentTool]? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agentIdentity = agentIdentity
            self.aiApplication = aiApplication
            self.allowedTeammates = allowedTeammates
            self.baseAgent = baseAgent
            self.baseEnvironment = baseEnvironment
            self.created = created
            self.description = description
            self.effectiveIdentity = effectiveIdentity
            self.encryptionSpec = encryptionSpec
            self.id = id
            self.memoryConfig = memoryConfig
            self.metadata = metadata
            self.modelConfig = modelConfig
            self.name = name
            self.object = object
            self.observabilityConfig = observabilityConfig
            self.owner = owner
            self.persona = persona
            self.status = status
            self.systemInstruction = systemInstruction
            self.tools = tools
            self.updated = updated
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("agentIdentity")
        public var agentIdentity: Google.VertexAI.GoogleCloudAiplatformV1AgentIdentity?
        @Named("aiApplication")
        public var aiApplication: String?
        @Named("allowedTeammates")
        public var allowedTeammates: Google.VertexAI.GoogleCloudAiplatformV1AllowedTeammates?
        public var baseAgent: String?
        public var baseEnvironment: JSON?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("effectiveIdentity")
        public var effectiveIdentity: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var id: String?
        @Named("memoryConfig")
        public var memoryConfig: Google.VertexAI.GoogleCloudAiplatformV1AgentMemoryConfig?
        public var metadata: [String: String]?
        @Named("modelConfig")
        public var modelConfig: Google.VertexAI.GoogleCloudAiplatformV1AgentModelConfig?
        public var name: String?
        public var object: String?
        @Named("observabilityConfig")
        public var observabilityConfig: Google.VertexAI.GoogleCloudAiplatformV1ObservabilityConfig?
        public var owner: Google.VertexAI.GoogleCloudAiplatformV1Principal?
        public var persona: Google.VertexAI.GoogleCloudAiplatformV1Persona?
        public var status: Google.VertexAI.GoogleCloudAiplatformV1AgentStatus?
        public var systemInstruction: String?
        public var tools: [Google.VertexAI.GoogleCloudAiplatformV1AgentTool]?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agentIdentity: Google.VertexAI.GoogleCloudAiplatformV1AgentIdentity? = nil,
            aiApplication: String? = nil,
            allowedTeammates: Google.VertexAI.GoogleCloudAiplatformV1AllowedTeammates? = nil,
            baseAgent: String? = nil,
            baseEnvironment: JSON? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            effectiveIdentity: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            id: String? = nil,
            memoryConfig: Google.VertexAI.GoogleCloudAiplatformV1AgentMemoryConfig? = nil,
            metadata: [String: String]? = nil,
            modelConfig: Google.VertexAI.GoogleCloudAiplatformV1AgentModelConfig? = nil,
            name: String? = nil,
            object: String? = nil,
            observabilityConfig: Google.VertexAI.GoogleCloudAiplatformV1ObservabilityConfig? = nil,
            owner: Google.VertexAI.GoogleCloudAiplatformV1Principal? = nil,
            persona: Google.VertexAI.GoogleCloudAiplatformV1Persona? = nil,
            status: Google.VertexAI.GoogleCloudAiplatformV1AgentStatus? = nil,
            systemInstruction: String? = nil,
            tools: [Google.VertexAI.GoogleCloudAiplatformV1AgentTool]? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agentIdentity = agentIdentity
            self.aiApplication = aiApplication
            self.allowedTeammates = allowedTeammates
            self.baseAgent = baseAgent
            self.baseEnvironment = baseEnvironment
            self.created = created
            self.description = description
            self.effectiveIdentity = effectiveIdentity
            self.encryptionSpec = encryptionSpec
            self.id = id
            self.memoryConfig = memoryConfig
            self.metadata = metadata
            self.modelConfig = modelConfig
            self.name = name
            self.object = object
            self.observabilityConfig = observabilityConfig
            self.owner = owner
            self.persona = persona
            self.status = status
            self.systemInstruction = systemInstruction
            self.tools = tools
            self.updated = updated
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, orderBy: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.VertexAI.GoogleIamV1Policy

        public init(policy: Google.VertexAI.GoogleIamV1Policy) {
            self.policy = policy
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Request {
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
