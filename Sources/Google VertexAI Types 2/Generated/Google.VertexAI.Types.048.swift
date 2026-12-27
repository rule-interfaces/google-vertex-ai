public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureGroup: Hashable, Sendable, JSON.Coded {
        @Named("bigQuery")
        public var bigQuery: Google.VertexAI.GoogleCloudAiplatformV1FeatureGroupBigQuery?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        @Named("serviceAccountEmail")
        public var serviceAccountEmail: String?
        @Named("serviceAgentType")
        public var serviceAgentType: Google.VertexAI.GoogleCloudAiplatformV1FeatureGroup.ServiceAgentType?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            bigQuery: Google.VertexAI.GoogleCloudAiplatformV1FeatureGroupBigQuery? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            serviceAccountEmail: String? = nil,
            serviceAgentType: Google.VertexAI.GoogleCloudAiplatformV1FeatureGroup.ServiceAgentType? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.bigQuery = bigQuery
            self.createTime = createTime
            self.description = description
            self.etag = etag
            self.labels = labels
            self.name = name
            self.serviceAccountEmail = serviceAccountEmail
            self.serviceAgentType = serviceAgentType
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FeatureGroup.ServiceAgentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVICE_AGENT_TYPE_UNSPECIFIED": .serviceAgentTypeUnspecified
            case "SERVICE_AGENT_TYPE_PROJECT": .serviceAgentTypeProject
            case "SERVICE_AGENT_TYPE_FEATURE_GROUP": .serviceAgentTypeFeatureGroup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serviceAgentTypeUnspecified: "SERVICE_AGENT_TYPE_UNSPECIFIED"
        case .serviceAgentTypeProject: "SERVICE_AGENT_TYPE_PROJECT"
        case .serviceAgentTypeFeatureGroup: "SERVICE_AGENT_TYPE_FEATURE_GROUP"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FeatureGroup {
    public enum ServiceAgentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serviceAgentTypeUnspecified
        case serviceAgentTypeProject
        case serviceAgentTypeFeatureGroup
        case other(String)
    }
}
