import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BlurBaselineConfig: Hashable, Sendable, JSON.Coded {
        @Named("maxBlurSigma")
        public var maxBlurSigma: Double?

        public init(maxBlurSigma: Double? = nil) {
            self.maxBlurSigma = maxBlurSigma
        }
    }
}
