public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SandboxEnvironmentTemplate: Hashable, Sendable, JSON.Coded {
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
        public var state: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplate.State?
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
            state: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplate.State? = nil,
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

extension Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplate.State {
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

extension Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplate {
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
