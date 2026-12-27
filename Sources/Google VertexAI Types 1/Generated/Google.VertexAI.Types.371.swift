public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1VideoConfig: Hashable, Sendable, JSON.Coded {
        public var task: Google.VertexAI.GenaiVertexV1VideoConfig.Task?

        public init(task: Google.VertexAI.GenaiVertexV1VideoConfig.Task? = nil) {
            self.task = task
        }
    }
}

extension Google.VertexAI.GenaiVertexV1VideoConfig.Task {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TASK_UNSPECIFIED": .taskUnspecified
            case "TEXT_TO_VIDEO": .textToVideo
            case "IMAGE_TO_VIDEO": .imageToVideo
            case "REFERENCE_TO_VIDEO": .referenceToVideo
            case "EDIT": .edit
            case "EXTEND": .extend
            case "UPSCALE": .upscale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .taskUnspecified: "TASK_UNSPECIFIED"
        case .textToVideo: "TEXT_TO_VIDEO"
        case .imageToVideo: "IMAGE_TO_VIDEO"
        case .referenceToVideo: "REFERENCE_TO_VIDEO"
        case .edit: "EDIT"
        case .extend: "EXTEND"
        case .upscale: "UPSCALE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1VideoConfig {
    public enum Task: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taskUnspecified
        case textToVideo
        case imageToVideo
        case referenceToVideo
        case edit
        case extend
        case upscale
        case other(String)
    }
}
