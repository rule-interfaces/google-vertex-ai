import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SampleConfig: Hashable, Sendable, JSON.Coded {
        @Named("followingBatchSamplePercentage")
        public var followingBatchSamplePercentage: Int32?
        @Named("initialBatchSamplePercentage")
        public var initialBatchSamplePercentage: Int32?
        @Named("sampleStrategy")
        public var sampleStrategy: Google.VertexAI.GoogleCloudAiplatformV1SampleConfig.SampleStrategy?

        public init(
            followingBatchSamplePercentage: Int32? = nil,
            initialBatchSamplePercentage: Int32? = nil,
            sampleStrategy: Google.VertexAI.GoogleCloudAiplatformV1SampleConfig.SampleStrategy? = nil
        ) {
            self.followingBatchSamplePercentage = followingBatchSamplePercentage
            self.initialBatchSamplePercentage = initialBatchSamplePercentage
            self.sampleStrategy = sampleStrategy
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SampleConfig.SampleStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SAMPLE_STRATEGY_UNSPECIFIED": .sampleStrategyUnspecified
            case "UNCERTAINTY": .uncertainty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sampleStrategyUnspecified: "SAMPLE_STRATEGY_UNSPECIFIED"
        case .uncertainty: "UNCERTAINTY"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SampleConfig {
    public enum SampleStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sampleStrategyUnspecified
        case uncertainty
        case other(String)
    }
}
