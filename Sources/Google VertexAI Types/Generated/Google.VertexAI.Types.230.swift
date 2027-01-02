import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpec: Hashable, Sendable, JSON.Coded {
        public var metric: Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMetricSpec?
        @Named("multiTrialAlgorithm")
        public var multiTrialAlgorithm: Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpec.MultiTrialAlgorithm?
        @Named("searchTrialSpec")
        public var searchTrialSpec: Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecSearchTrialSpec?
        @Named("trainTrialSpec")
        public var trainTrialSpec: Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecTrainTrialSpec?

        @inline(never)
        public init(
            metric: Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMetricSpec? = nil,
            multiTrialAlgorithm: Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpec.MultiTrialAlgorithm? = nil,
            searchTrialSpec: Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecSearchTrialSpec? = nil,
            trainTrialSpec: Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecTrainTrialSpec? = nil
        ) {
            self.metric = metric
            self.multiTrialAlgorithm = multiTrialAlgorithm
            self.searchTrialSpec = searchTrialSpec
            self.trainTrialSpec = trainTrialSpec
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpec.MultiTrialAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MULTI_TRIAL_ALGORITHM_UNSPECIFIED": .multiTrialAlgorithmUnspecified
            case "REINFORCEMENT_LEARNING": .reinforcementLearning
            case "GRID_SEARCH": .gridSearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .multiTrialAlgorithmUnspecified: "MULTI_TRIAL_ALGORITHM_UNSPECIFIED"
        case .reinforcementLearning: "REINFORCEMENT_LEARNING"
        case .gridSearch: "GRID_SEARCH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpec {
    public enum MultiTrialAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case multiTrialAlgorithmUnspecified
        case reinforcementLearning
        case gridSearch
        case other(String)
    }
}
