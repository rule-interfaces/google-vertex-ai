public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Detector: Hashable, Sendable, JSON.Coded {
        @Named("customDetectorConfig")
        public var customDetectorConfig: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfig?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var name: String?
        @Named("revisionCreateTime")
        public var revisionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("revisionId")
        public var revisionId: String?
        @Named("selectedRevisionId")
        public var selectedRevisionId: String?
        public var state: Google.VertexAI.GoogleCloudAiplatformV1Detector.State?

        public init(
            customDetectorConfig: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfig? = nil,
            description: String? = nil,
            displayName: String? = nil,
            name: String? = nil,
            revisionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revisionId: String? = nil,
            selectedRevisionId: String? = nil,
            state: Google.VertexAI.GoogleCloudAiplatformV1Detector.State? = nil
        ) {
            self.customDetectorConfig = customDetectorConfig
            self.description = description
            self.displayName = displayName
            self.name = name
            self.revisionCreateTime = revisionCreateTime
            self.revisionId = revisionId
            self.selectedRevisionId = selectedRevisionId
            self.state = state
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Detector.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Detector {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case disabled
        case other(String)
    }
}
