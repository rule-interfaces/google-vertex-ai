import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMetricSpec: Hashable, Sendable, JSON.Coded {
        public var goal: Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMetricSpec.Goal?
        @Named("metricId")
        public var metricId: String?

        public init(goal: Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMetricSpec.Goal? = nil, metricId: String? = nil) {
            self.goal = goal
            self.metricId = metricId
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMetricSpec.Goal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GOAL_TYPE_UNSPECIFIED": .goalTypeUnspecified
            case "MAXIMIZE": .maximize
            case "MINIMIZE": .minimize
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .goalTypeUnspecified: "GOAL_TYPE_UNSPECIFIED"
        case .maximize: "MAXIMIZE"
        case .minimize: "MINIMIZE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMetricSpec {
    public enum Goal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case goalTypeUnspecified
        case maximize
        case minimize
        case other(String)
    }
}
