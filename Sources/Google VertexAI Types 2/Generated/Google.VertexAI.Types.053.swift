public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureView: Hashable, Sendable, JSON.Coded {
        @Named("bigQuerySource")
        public var bigQuerySource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigQuerySource?
        @Named("bigtableMetadata")
        public var bigtableMetadata: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigtableMetadata?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        @Named("featureRegistrySource")
        public var featureRegistrySource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewFeatureRegistrySource?
        @Named("indexConfig")
        public var indexConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfig?
        public var labels: [String: String]?
        public var name: String?
        @Named("optimizedConfig")
        public var optimizedConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewOptimizedConfig?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("serviceAccountEmail")
        public var serviceAccountEmail: String?
        @Named("serviceAgentType")
        public var serviceAgentType: Google.VertexAI.GoogleCloudAiplatformV1FeatureView.ServiceAgentType?
        @Named("syncConfig")
        public var syncConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSyncConfig?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("vertexRagSource")
        public var vertexRagSource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewVertexRagSource?

        public init(
            bigQuerySource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigQuerySource? = nil,
            bigtableMetadata: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigtableMetadata? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            etag: String? = nil,
            featureRegistrySource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewFeatureRegistrySource? = nil,
            indexConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfig? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            optimizedConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewOptimizedConfig? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            serviceAccountEmail: String? = nil,
            serviceAgentType: Google.VertexAI.GoogleCloudAiplatformV1FeatureView.ServiceAgentType? = nil,
            syncConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSyncConfig? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            vertexRagSource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewVertexRagSource? = nil
        ) {
            self.bigQuerySource = bigQuerySource
            self.bigtableMetadata = bigtableMetadata
            self.createTime = createTime
            self.etag = etag
            self.featureRegistrySource = featureRegistrySource
            self.indexConfig = indexConfig
            self.labels = labels
            self.name = name
            self.optimizedConfig = optimizedConfig
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.serviceAccountEmail = serviceAccountEmail
            self.serviceAgentType = serviceAgentType
            self.syncConfig = syncConfig
            self.updateTime = updateTime
            self.vertexRagSource = vertexRagSource
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FeatureView.ServiceAgentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVICE_AGENT_TYPE_UNSPECIFIED": .serviceAgentTypeUnspecified
            case "SERVICE_AGENT_TYPE_PROJECT": .serviceAgentTypeProject
            case "SERVICE_AGENT_TYPE_FEATURE_VIEW": .serviceAgentTypeFeatureView
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serviceAgentTypeUnspecified: "SERVICE_AGENT_TYPE_UNSPECIFIED"
        case .serviceAgentTypeProject: "SERVICE_AGENT_TYPE_PROJECT"
        case .serviceAgentTypeFeatureView: "SERVICE_AGENT_TYPE_FEATURE_VIEW"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FeatureView {
    public enum ServiceAgentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serviceAgentTypeUnspecified
        case serviceAgentTypeProject
        case serviceAgentTypeFeatureView
        case other(String)
    }
}
