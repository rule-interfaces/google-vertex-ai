public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SandboxEnvironmentSnapshot: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var owner: String?
        @Named("parentSnapshot")
        public var parentSnapshot: String?
        @Named("postSnapshotAction")
        public var postSnapshotAction: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSnapshot.PostSnapshotAction?
        @Named("sizeBytes")
        public var sizeBytes: Coder::Coder.Text<Int64>?
        @Named("sourceSandboxEnvironment")
        public var sourceSandboxEnvironment: String?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            owner: String? = nil,
            parentSnapshot: String? = nil,
            postSnapshotAction: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSnapshot.PostSnapshotAction? = nil,
            sizeBytes: Coder::Coder.Text<Int64>? = nil,
            sourceSandboxEnvironment: String? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.expireTime = expireTime
            self.name = name
            self.owner = owner
            self.parentSnapshot = parentSnapshot
            self.postSnapshotAction = postSnapshotAction
            self.sizeBytes = sizeBytes
            self.sourceSandboxEnvironment = sourceSandboxEnvironment
            self.ttl = ttl
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSnapshot.PostSnapshotAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POST_SNAPSHOT_ACTION_UNSPECIFIED": .postSnapshotActionUnspecified
            case "RUNNING": .running
            case "PAUSE": .pause
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postSnapshotActionUnspecified: "POST_SNAPSHOT_ACTION_UNSPECIFIED"
        case .running: "RUNNING"
        case .pause: "PAUSE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSnapshot {
    public enum PostSnapshotAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postSnapshotActionUnspecified
        case running
        case pause
        case other(String)
    }
}
