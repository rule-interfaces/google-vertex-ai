public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Artifact: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var etag: String?
        public var labels: [String: String]?
        public var metadata: [String: JSON]?
        public var name: String?
        @Named("schemaTitle")
        public var schemaTitle: String?
        @Named("schemaVersion")
        public var schemaVersion: String?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1Artifact.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uri: String?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            metadata: [String: JSON]? = nil,
            name: String? = nil,
            schemaTitle: String? = nil,
            schemaVersion: String? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1Artifact.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uri: String? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.etag = etag
            self.labels = labels
            self.metadata = metadata
            self.name = name
            self.schemaTitle = schemaTitle
            self.schemaVersion = schemaVersion
            self.state = state
            self.updateTime = updateTime
            self.uri = uri
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Artifact.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "PENDING": .pending
            case "LIVE": .live
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .pending: "PENDING"
        case .live: "LIVE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Artifact {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case pending
        case live
        case other(String)
    }
}
