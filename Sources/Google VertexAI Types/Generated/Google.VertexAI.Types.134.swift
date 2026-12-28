import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineSpec: Hashable, Sendable, JSON.Coded {
        @Named("agentFramework")
        public var agentFramework: String?
        @Named("buildSpec")
        public var buildSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecBuildSpec?
        @Named("classMethods")
        public var classMethods: [[String: JSON]]?
        @Named("containerSpec")
        public var containerSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecContainerSpec?
        @Named("deploymentSpec")
        public var deploymentSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecDeploymentSpec?
        @Named("effectiveIdentity")
        public var effectiveIdentity: String?
        @Named("identityType")
        public var identityType: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpec.IdentityType?
        @Named("packageSpec")
        public var packageSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecPackageSpec?
        @Named("serviceAccount")
        public var serviceAccount: String?
        @Named("sourceCodeSpec")
        public var sourceCodeSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpec?

        @inline(never)
        public init(
            agentFramework: String? = nil,
            buildSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecBuildSpec? = nil,
            classMethods: [[String: JSON]]? = nil,
            containerSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecContainerSpec? = nil,
            deploymentSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecDeploymentSpec? = nil,
            effectiveIdentity: String? = nil,
            identityType: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpec.IdentityType? = nil,
            packageSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecPackageSpec? = nil,
            serviceAccount: String? = nil,
            sourceCodeSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpec? = nil
        ) {
            self.agentFramework = agentFramework
            self.buildSpec = buildSpec
            self.classMethods = classMethods
            self.containerSpec = containerSpec
            self.deploymentSpec = deploymentSpec
            self.effectiveIdentity = effectiveIdentity
            self.identityType = identityType
            self.packageSpec = packageSpec
            self.serviceAccount = serviceAccount
            self.sourceCodeSpec = sourceCodeSpec
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpec.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IDENTITY_TYPE_UNSPECIFIED": .identityTypeUnspecified
            case "SERVICE_ACCOUNT": .serviceAccount
            case "AGENT_IDENTITY": .agentIdentity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .identityTypeUnspecified: "IDENTITY_TYPE_UNSPECIFIED"
        case .serviceAccount: "SERVICE_ACCOUNT"
        case .agentIdentity: "AGENT_IDENTITY"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpec {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case identityTypeUnspecified
        case serviceAccount
        case agentIdentity
        case other(String)
    }
}
