import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExplanationMetadataInputMetadataFeatureValueDomain: Hashable, Sendable, JSON.Coded {
        @Named("maxValue")
        public var maxValue: Double?
        @Named("minValue")
        public var minValue: Double?
        @Named("originalMean")
        public var originalMean: Double?
        @Named("originalStddev")
        public var originalStddev: Double?

        public init(maxValue: Double? = nil, minValue: Double? = nil, originalMean: Double? = nil, originalStddev: Double? = nil) {
            self.maxValue = maxValue
            self.minValue = minValue
            self.originalMean = originalMean
            self.originalStddev = originalStddev
        }
    }
}
