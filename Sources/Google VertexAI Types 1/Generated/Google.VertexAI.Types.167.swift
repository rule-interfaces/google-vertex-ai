import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PostStartupScriptConfig: Hashable, Sendable, JSON.Coded {
        @Named("postStartupScript")
        public var postStartupScript: String?
        @Named("postStartupScriptBehavior")
        public var postStartupScriptBehavior: Google.VertexAI.GoogleCloudAiplatformV1PostStartupScriptConfig.PostStartupScriptBehavior?
        @Named("postStartupScriptUrl")
        public var postStartupScriptUrl: String?

        public init(
            postStartupScript: String? = nil,
            postStartupScriptBehavior: Google.VertexAI.GoogleCloudAiplatformV1PostStartupScriptConfig.PostStartupScriptBehavior? = nil,
            postStartupScriptUrl: String? = nil
        ) {
            self.postStartupScript = postStartupScript
            self.postStartupScriptBehavior = postStartupScriptBehavior
            self.postStartupScriptUrl = postStartupScriptUrl
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PostStartupScriptConfig.PostStartupScriptBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POST_STARTUP_SCRIPT_BEHAVIOR_UNSPECIFIED": .postStartupScriptBehaviorUnspecified
            case "RUN_ONCE": .runOnce
            case "RUN_EVERY_START": .runEveryStart
            case "DOWNLOAD_AND_RUN_EVERY_START": .downloadAndRunEveryStart
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postStartupScriptBehaviorUnspecified: "POST_STARTUP_SCRIPT_BEHAVIOR_UNSPECIFIED"
        case .runOnce: "RUN_ONCE"
        case .runEveryStart: "RUN_EVERY_START"
        case .downloadAndRunEveryStart: "DOWNLOAD_AND_RUN_EVERY_START"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PostStartupScriptConfig {
    public enum PostStartupScriptBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postStartupScriptBehaviorUnspecified
        case runOnce
        case runEveryStart
        case downloadAndRunEveryStart
        case other(String)
    }
}
