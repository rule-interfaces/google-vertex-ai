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
    public struct GoogleCloudAiplatformV1FeatureOnlineStore: Hashable, Sendable, JSON.Coded {
        public var bigtable: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreBigtable?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dedicatedServingEndpoint")
        public var dedicatedServingEndpoint: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreDedicatedServingEndpoint?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        public var optimized: JSON?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStore.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            bigtable: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreBigtable? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dedicatedServingEndpoint: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreDedicatedServingEndpoint? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            optimized: JSON? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStore.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.bigtable = bigtable
            self.createTime = createTime
            self.dedicatedServingEndpoint = dedicatedServingEndpoint
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.labels = labels
            self.name = name
            self.optimized = optimized
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStore.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "STABLE": .stable
            case "UPDATING": .updating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .stable: "STABLE"
        case .updating: "UPDATING"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStore {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case stable
        case updating
        case other(String)
    }
}
