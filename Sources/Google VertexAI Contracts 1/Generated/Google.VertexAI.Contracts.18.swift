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

extension GoogleVertexAIContracts1.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SemanticGovernancePolicyEngine: SemanticGovernancePolicyEngine.Interface, Sendable {
        public protocol Interface {
            func get(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyEngine
            func update(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func deprovision(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.DeprovisionQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Deprovision
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "semanticGovernancePolicyEngine"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "semanticGovernancePolicyEngine"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Update.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Deprovision: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "semanticGovernancePolicyEngine:deprovision"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.DeprovisionQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Deprovision.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("gatewayConfigs")
        public var gatewayConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1GatewayConfig]?
        @Named("ipAddress")
        public var ipAddress: String?
        public var name: String?
        @Named("pscForwardingRule")
        public var pscForwardingRule: String?
        @Named("pscServiceAttachment")
        public var pscServiceAttachment: String?
        public var state: GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Update.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            gatewayConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1GatewayConfig]? = nil,
            ipAddress: String? = nil,
            name: String? = nil,
            pscForwardingRule: String? = nil,
            pscServiceAttachment: String? = nil,
            state: GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Update.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.gatewayConfigs = gatewayConfigs
            self.ipAddress = ipAddress
            self.name = name
            self.pscForwardingRule = pscForwardingRule
            self.pscServiceAttachment = pscServiceAttachment
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeprovisionQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deprovision: Hashable, Sendable, JSON.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Update.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "PROVISIONING": .provisioning
            case "ACTIVE": .active
            case "DEPROVISIONING": .deprovisioning
            case "INACTIVE": .inactive
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .provisioning: "PROVISIONING"
        case .active: "ACTIVE"
        case .deprovisioning: "DEPROVISIONING"
        case .inactive: "INACTIVE"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case provisioning
        case active
        case deprovisioning
        case inactive
        case failed
        case other(String)
    }
}
