public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_VertexAI_Types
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

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SandboxEnvironmentTemplates: SandboxEnvironmentTemplates.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations { get }
            func list(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSandboxEnvironmentTemplatesResponse
            func create(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.CreateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                sandboxEnvironmentTemplateId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplate
            func delete(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                sandboxEnvironmentTemplateId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates: HTTP.Interface {}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironmentTemplates"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironmentTemplates"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.Create.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironmentTemplates"
        \.sandboxEnvironmentTemplateId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironmentTemplates"
        \.sandboxEnvironmentTemplateId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates {
    public enum Request {}
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request {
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

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("customContainerEnvironment")
        public var customContainerEnvironment: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateCustomContainerEnvironment?
        @Named("defaultContainerEnvironment")
        public var defaultContainerEnvironment: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateDefaultContainerEnvironment?
        @Named("displayName")
        public var displayName: String?
        @Named("egressControlConfig")
        public var egressControlConfig: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateEgressControlConfig?
        @Named("ingressControlConfig")
        public var ingressControlConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig?
        public var name: String?
        public var state: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.Create.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customContainerEnvironment: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateCustomContainerEnvironment? = nil,
            defaultContainerEnvironment: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateDefaultContainerEnvironment? = nil,
            displayName: String? = nil,
            egressControlConfig: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateEgressControlConfig? = nil,
            ingressControlConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig? = nil,
            name: String? = nil,
            state: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.Create.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.customContainerEnvironment = customContainerEnvironment
            self.defaultContainerEnvironment = defaultContainerEnvironment
            self.displayName = displayName
            self.egressControlConfig = egressControlConfig
            self.ingressControlConfig = ingressControlConfig
            self.name = name
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNSPECIFIED": .unspecified
            case "PROVISIONING": .provisioning
            case "ACTIVE": .active
            case "DEPROVISIONING": .deprovisioning
            case "DELETED": .deleted
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "UNSPECIFIED"
        case .provisioning: "PROVISIONING"
        case .active: "ACTIVE"
        case .deprovisioning: "DEPROVISIONING"
        case .deleted: "DELETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case provisioning
        case active
        case deprovisioning
        case deleted
        case failed
        case other(String)
    }
}
