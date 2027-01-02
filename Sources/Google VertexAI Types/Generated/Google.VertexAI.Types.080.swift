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
    public struct GoogleCloudAiplatformV1DeployedIndex: Hashable, Sendable, JSON.Coded {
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
        public var deploymentTier: Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex.DeploymentTier?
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
            deploymentTier: Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex.DeploymentTier? = nil,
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

extension Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex.DeploymentTier {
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

extension Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex {
    public enum DeploymentTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deploymentTierUnspecified
        case storage
        case other(String)
    }
}
