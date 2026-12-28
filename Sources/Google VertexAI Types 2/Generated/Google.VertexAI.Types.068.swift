public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Featurestore: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        @Named("onlineServingConfig")
        public var onlineServingConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreOnlineServingConfig?
        @Named("onlineStorageTtlDays")
        public var onlineStorageTtlDays: Int32?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1Featurestore.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            onlineServingConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreOnlineServingConfig? = nil,
            onlineStorageTtlDays: Int32? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1Featurestore.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.labels = labels
            self.name = name
            self.onlineServingConfig = onlineServingConfig
            self.onlineStorageTtlDays = onlineStorageTtlDays
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Featurestore.State {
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

extension Google.VertexAI.GoogleCloudAiplatformV1Featurestore {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case stable
        case updating
        case other(String)
    }
}
