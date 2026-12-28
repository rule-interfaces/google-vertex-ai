import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecMetricSpecSafetyMetricConfig: Hashable, Sendable, JSON.Coded {
        @Named("desiredMinSafeTrialsFraction")
        public var desiredMinSafeTrialsFraction: Double?
        @Named("safetyThreshold")
        public var safetyThreshold: Double?

        public init(desiredMinSafeTrialsFraction: Double? = nil, safetyThreshold: Double? = nil) {
            self.desiredMinSafeTrialsFraction = desiredMinSafeTrialsFraction
            self.safetyThreshold = safetyThreshold
        }
    }
}
