import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecMetricSpec: Hashable, Sendable, JSON.Coded {
        public var goal: Google.VertexAI.GoogleCloudAiplatformV1StudySpecMetricSpec.Goal?
        @Named("metricId")
        public var metricId: String?
        @Named("safetyConfig")
        public var safetyConfig: Google.VertexAI.GoogleCloudAiplatformV1StudySpecMetricSpecSafetyMetricConfig?

        public init(
            goal: Google.VertexAI.GoogleCloudAiplatformV1StudySpecMetricSpec.Goal? = nil,
            metricId: String? = nil,
            safetyConfig: Google.VertexAI.GoogleCloudAiplatformV1StudySpecMetricSpecSafetyMetricConfig? = nil
        ) {
            self.goal = goal
            self.metricId = metricId
            self.safetyConfig = safetyConfig
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1StudySpecMetricSpec.Goal {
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

extension Google.VertexAI.GoogleCloudAiplatformV1StudySpecMetricSpec {
    public enum Goal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case goalTypeUnspecified
        case maximize
        case minimize
        case other(String)
    }
}
