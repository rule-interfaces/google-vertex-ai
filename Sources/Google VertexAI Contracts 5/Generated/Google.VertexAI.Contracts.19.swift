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
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleVertexAIContracts5.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SemanticGovernancePolicies: SemanticGovernancePolicies.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations { get }
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSemanticGovernancePoliciesResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.CreateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                semanticGovernancePolicyId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicy
            func update(
                projectId: String,
                locationId: String,
                semanticGovernancePolicyId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                semanticGovernancePolicyId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies: HTTP.Interface {}

extension GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "semanticGovernancePolicies"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "semanticGovernancePolicies"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.Create.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "semanticGovernancePolicies"
        \.semanticGovernancePolicyId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "semanticGovernancePolicies"
        \.semanticGovernancePolicyId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.Update.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "semanticGovernancePolicies"
        \.semanticGovernancePolicyId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies {
    public enum Request {}
}

extension GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request {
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

extension GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("ignoreConflicts")
        public var ignoreConflicts: Bool?
        @Named("semanticGovernancePolicyId")
        public var semanticGovernancePolicyId: String?
        @Named("validateOnly")
        public var validateOnly: Bool?
        public var fields: String?

        public init(ignoreConflicts: Bool? = nil, semanticGovernancePolicyId: String? = nil, validateOnly: Bool? = nil, fields: String? = nil) {
            self.ignoreConflicts = ignoreConflicts
            self.semanticGovernancePolicyId = semanticGovernancePolicyId
            self.validateOnly = validateOnly
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var agent: String?
        @Named("agentIdentity")
        public var agentIdentity: String?
        @Named("agentResponseCustomization")
        public var agentResponseCustomization: Google.VertexAI.GoogleCloudAiplatformV1AgentResponseCustomization?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("dryRun")
        public var dryRun: Bool?
        public var etag: String?
        @Named("mcpTools")
        public var mcpTools: [Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyMcpTool]?
        public var name: String?
        @Named("naturalLanguageConstraint")
        public var naturalLanguageConstraint: String?
        @Named("toolCallRule")
        public var toolCallRule: Google.VertexAI.GoogleCloudAiplatformV1ToolCallRule?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agent: String? = nil,
            agentIdentity: String? = nil,
            agentResponseCustomization: Google.VertexAI.GoogleCloudAiplatformV1AgentResponseCustomization? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            dryRun: Bool? = nil,
            etag: String? = nil,
            mcpTools: [Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyMcpTool]? = nil,
            name: String? = nil,
            naturalLanguageConstraint: String? = nil,
            toolCallRule: Google.VertexAI.GoogleCloudAiplatformV1ToolCallRule? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agent = agent
            self.agentIdentity = agentIdentity
            self.agentResponseCustomization = agentResponseCustomization
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.dryRun = dryRun
            self.etag = etag
            self.mcpTools = mcpTools
            self.name = name
            self.naturalLanguageConstraint = naturalLanguageConstraint
            self.toolCallRule = toolCallRule
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("ignoreConflicts")
        public var ignoreConflicts: Bool?
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        @Named("validateOnly")
        public var validateOnly: Bool?
        public var fields: String?

        public init(ignoreConflicts: Bool? = nil, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, validateOnly: Bool? = nil, fields: String? = nil) {
            self.ignoreConflicts = ignoreConflicts
            self.updateMask = updateMask
            self.validateOnly = validateOnly
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var agent: String?
        @Named("agentIdentity")
        public var agentIdentity: String?
        @Named("agentResponseCustomization")
        public var agentResponseCustomization: Google.VertexAI.GoogleCloudAiplatformV1AgentResponseCustomization?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("dryRun")
        public var dryRun: Bool?
        public var etag: String?
        @Named("mcpTools")
        public var mcpTools: [Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyMcpTool]?
        public var name: String?
        @Named("naturalLanguageConstraint")
        public var naturalLanguageConstraint: String?
        @Named("toolCallRule")
        public var toolCallRule: Google.VertexAI.GoogleCloudAiplatformV1ToolCallRule?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agent: String? = nil,
            agentIdentity: String? = nil,
            agentResponseCustomization: Google.VertexAI.GoogleCloudAiplatformV1AgentResponseCustomization? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            dryRun: Bool? = nil,
            etag: String? = nil,
            mcpTools: [Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyMcpTool]? = nil,
            name: String? = nil,
            naturalLanguageConstraint: String? = nil,
            toolCallRule: Google.VertexAI.GoogleCloudAiplatformV1ToolCallRule? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agent = agent
            self.agentIdentity = agentIdentity
            self.agentResponseCustomization = agentResponseCustomization
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.dryRun = dryRun
            self.etag = etag
            self.mcpTools = mcpTools
            self.name = name
            self.naturalLanguageConstraint = naturalLanguageConstraint
            self.toolCallRule = toolCallRule
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var etag: String?
        public var fields: String?

        public init(etag: String? = nil, fields: String? = nil) {
            self.etag = etag
            self.fields = fields
        }
    }
}
