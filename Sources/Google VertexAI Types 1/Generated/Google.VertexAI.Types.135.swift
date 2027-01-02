public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecConvexAutomatedStoppingSpec: Hashable, Sendable, JSON.Coded {
        @Named("learningRateParameterName")
        public var learningRateParameterName: String?
        @Named("maxStepCount")
        public var maxStepCount: Coder::Coder.Text<Int64>?
        @Named("minMeasurementCount")
        public var minMeasurementCount: Coder::Coder.Text<Int64>?
        @Named("minStepCount")
        public var minStepCount: Coder::Coder.Text<Int64>?
        @Named("updateAllStoppedTrials")
        public var updateAllStoppedTrials: Bool?
        @Named("useElapsedDuration")
        public var useElapsedDuration: Bool?

        public init(
            learningRateParameterName: String? = nil,
            maxStepCount: Coder::Coder.Text<Int64>? = nil,
            minMeasurementCount: Coder::Coder.Text<Int64>? = nil,
            minStepCount: Coder::Coder.Text<Int64>? = nil,
            updateAllStoppedTrials: Bool? = nil,
            useElapsedDuration: Bool? = nil
        ) {
            self.learningRateParameterName = learningRateParameterName
            self.maxStepCount = maxStepCount
            self.minMeasurementCount = minMeasurementCount
            self.minStepCount = minStepCount
            self.updateAllStoppedTrials = updateAllStoppedTrials
            self.useElapsedDuration = useElapsedDuration
        }
    }
}
