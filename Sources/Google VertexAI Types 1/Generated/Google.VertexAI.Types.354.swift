import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExplanationMetadataInputMetadataFeatureValueDomain: Hashable, Sendable, JSON.Coded {
        @Named("maxValue")
        public var maxValue: Google.ProtocolBuffers.Floating?
        @Named("minValue")
        public var minValue: Google.ProtocolBuffers.Floating?
        @Named("originalMean")
        public var originalMean: Google.ProtocolBuffers.Floating?
        @Named("originalStddev")
        public var originalStddev: Google.ProtocolBuffers.Floating?

        public init(
            maxValue: Google.ProtocolBuffers.Floating? = nil,
            minValue: Google.ProtocolBuffers.Floating? = nil,
            originalMean: Google.ProtocolBuffers.Floating? = nil,
            originalStddev: Google.ProtocolBuffers.Floating? = nil
        ) {
            self.maxValue = maxValue
            self.minValue = minValue
            self.originalMean = originalMean
            self.originalStddev = originalStddev
        }
    }
}
