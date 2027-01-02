import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecMetricSpecSafetyMetricConfig: Hashable, Sendable, JSON.Coded {
        @Named("desiredMinSafeTrialsFraction")
        public var desiredMinSafeTrialsFraction: Google.ProtocolBuffers.Floating?
        @Named("safetyThreshold")
        public var safetyThreshold: Google.ProtocolBuffers.Floating?

        public init(desiredMinSafeTrialsFraction: Google.ProtocolBuffers.Floating? = nil, safetyThreshold: Google.ProtocolBuffers.Floating? = nil) {
            self.desiredMinSafeTrialsFraction = desiredMinSafeTrialsFraction
            self.safetyThreshold = safetyThreshold
        }
    }
}
