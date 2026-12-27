public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureStatsAnomaly: Hashable, Sendable, JSON.Coded {
        @Named("anomalyDetectionThreshold")
        public var anomalyDetectionThreshold: Double?
        @Named("anomalyUri")
        public var anomalyUri: String?
        @Named("distributionDeviation")
        public var distributionDeviation: Double?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var score: Double?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("statsUri")
        public var statsUri: String?

        public init(
            anomalyDetectionThreshold: Double? = nil,
            anomalyUri: String? = nil,
            distributionDeviation: Double? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            score: Double? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            statsUri: String? = nil
        ) {
            self.anomalyDetectionThreshold = anomalyDetectionThreshold
            self.anomalyUri = anomalyUri
            self.distributionDeviation = distributionDeviation
            self.endTime = endTime
            self.score = score
            self.startTime = startTime
            self.statsUri = statsUri
        }
    }
}
