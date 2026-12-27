import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AggregationResult: Hashable, Sendable, JSON.Coded {
        @Named("aggregationMetric")
        public var aggregationMetric: Google.VertexAI.GoogleCloudAiplatformV1AggregationResult.AggregationMetric?
        @Named("bleuMetricValue")
        public var bleuMetricValue: Google.VertexAI.GoogleCloudAiplatformV1BleuMetricValue?
        @Named("customCodeExecutionResult")
        public var customCodeExecutionResult: Google.VertexAI.GoogleCloudAiplatformV1CustomCodeExecutionResult?
        @Named("exactMatchMetricValue")
        public var exactMatchMetricValue: Google.VertexAI.GoogleCloudAiplatformV1ExactMatchMetricValue?
        @Named("pairwiseMetricResult")
        public var pairwiseMetricResult: Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricResult?
        @Named("pointwiseMetricResult")
        public var pointwiseMetricResult: Google.VertexAI.GoogleCloudAiplatformV1PointwiseMetricResult?
        @Named("rougeMetricValue")
        public var rougeMetricValue: Google.VertexAI.GoogleCloudAiplatformV1RougeMetricValue?

        public init(
            aggregationMetric: Google.VertexAI.GoogleCloudAiplatformV1AggregationResult.AggregationMetric? = nil,
            bleuMetricValue: Google.VertexAI.GoogleCloudAiplatformV1BleuMetricValue? = nil,
            customCodeExecutionResult: Google.VertexAI.GoogleCloudAiplatformV1CustomCodeExecutionResult? = nil,
            exactMatchMetricValue: Google.VertexAI.GoogleCloudAiplatformV1ExactMatchMetricValue? = nil,
            pairwiseMetricResult: Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricResult? = nil,
            pointwiseMetricResult: Google.VertexAI.GoogleCloudAiplatformV1PointwiseMetricResult? = nil,
            rougeMetricValue: Google.VertexAI.GoogleCloudAiplatformV1RougeMetricValue? = nil
        ) {
            self.aggregationMetric = aggregationMetric
            self.bleuMetricValue = bleuMetricValue
            self.customCodeExecutionResult = customCodeExecutionResult
            self.exactMatchMetricValue = exactMatchMetricValue
            self.pairwiseMetricResult = pairwiseMetricResult
            self.pointwiseMetricResult = pointwiseMetricResult
            self.rougeMetricValue = rougeMetricValue
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AggregationResult.AggregationMetric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AGGREGATION_METRIC_UNSPECIFIED": .aggregationMetricUnspecified
            case "AVERAGE": .average
            case "MODE": .mode
            case "STANDARD_DEVIATION": .standardDeviation
            case "VARIANCE": .variance
            case "MINIMUM": .minimum
            case "MAXIMUM": .maximum
            case "MEDIAN": .median
            case "PERCENTILE_P90": .percentileP90
            case "PERCENTILE_P95": .percentileP95
            case "PERCENTILE_P99": .percentileP99
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aggregationMetricUnspecified: "AGGREGATION_METRIC_UNSPECIFIED"
        case .average: "AVERAGE"
        case .mode: "MODE"
        case .standardDeviation: "STANDARD_DEVIATION"
        case .variance: "VARIANCE"
        case .minimum: "MINIMUM"
        case .maximum: "MAXIMUM"
        case .median: "MEDIAN"
        case .percentileP90: "PERCENTILE_P90"
        case .percentileP95: "PERCENTILE_P95"
        case .percentileP99: "PERCENTILE_P99"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AggregationResult {
    public enum AggregationMetric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aggregationMetricUnspecified
        case average
        case mode
        case standardDeviation
        case variance
        case minimum
        case maximum
        case median
        case percentileP90
        case percentileP95
        case percentileP99
        case other(String)
    }
}
