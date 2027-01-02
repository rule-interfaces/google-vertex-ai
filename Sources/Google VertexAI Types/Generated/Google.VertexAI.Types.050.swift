import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Metric: Hashable, Sendable, JSON.Coded {
        @Named("aggregationMetrics")
        public var aggregationMetrics: [Google.VertexAI.GoogleCloudAiplatformV1Metric.AggregationMetrics]?
        @Named("bleuSpec")
        public var bleuSpec: Google.VertexAI.GoogleCloudAiplatformV1BleuSpec?
        @Named("computationBasedMetricSpec")
        public var computationBasedMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1ComputationBasedMetricSpec?
        @Named("customCodeExecutionSpec")
        public var customCodeExecutionSpec: Google.VertexAI.GoogleCloudAiplatformV1CustomCodeExecutionSpec?
        @Named("exactMatchSpec")
        public var exactMatchSpec: JSON?
        @Named("llmBasedMetricSpec")
        public var llmBasedMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1LLMBasedMetricSpec?
        public var metadata: Google.VertexAI.GoogleCloudAiplatformV1MetricMetadata?
        @Named("pairwiseMetricSpec")
        public var pairwiseMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricSpec?
        @Named("pointwiseMetricSpec")
        public var pointwiseMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1PointwiseMetricSpec?
        @Named("predefinedMetricSpec")
        public var predefinedMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1PredefinedMetricSpec?
        @Named("rougeSpec")
        public var rougeSpec: Google.VertexAI.GoogleCloudAiplatformV1RougeSpec?

        @inline(never)
        public init(
            aggregationMetrics: [Google.VertexAI.GoogleCloudAiplatformV1Metric.AggregationMetrics]? = nil,
            bleuSpec: Google.VertexAI.GoogleCloudAiplatformV1BleuSpec? = nil,
            computationBasedMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1ComputationBasedMetricSpec? = nil,
            customCodeExecutionSpec: Google.VertexAI.GoogleCloudAiplatformV1CustomCodeExecutionSpec? = nil,
            exactMatchSpec: JSON? = nil,
            llmBasedMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1LLMBasedMetricSpec? = nil,
            metadata: Google.VertexAI.GoogleCloudAiplatformV1MetricMetadata? = nil,
            pairwiseMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricSpec? = nil,
            pointwiseMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1PointwiseMetricSpec? = nil,
            predefinedMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1PredefinedMetricSpec? = nil,
            rougeSpec: Google.VertexAI.GoogleCloudAiplatformV1RougeSpec? = nil
        ) {
            self.aggregationMetrics = aggregationMetrics
            self.bleuSpec = bleuSpec
            self.computationBasedMetricSpec = computationBasedMetricSpec
            self.customCodeExecutionSpec = customCodeExecutionSpec
            self.exactMatchSpec = exactMatchSpec
            self.llmBasedMetricSpec = llmBasedMetricSpec
            self.metadata = metadata
            self.pairwiseMetricSpec = pairwiseMetricSpec
            self.pointwiseMetricSpec = pointwiseMetricSpec
            self.predefinedMetricSpec = predefinedMetricSpec
            self.rougeSpec = rougeSpec
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Metric.AggregationMetrics {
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

extension Google.VertexAI.GoogleCloudAiplatformV1Metric {
    public enum AggregationMetrics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
