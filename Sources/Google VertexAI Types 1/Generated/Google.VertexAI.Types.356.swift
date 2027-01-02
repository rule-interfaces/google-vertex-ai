import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BlurBaselineConfig: Hashable, Sendable, JSON.Coded {
        @Named("maxBlurSigma")
        public var maxBlurSigma: Google.ProtocolBuffers.Floating?

        public init(maxBlurSigma: Google.ProtocolBuffers.Floating? = nil) {
            self.maxBlurSigma = maxBlurSigma
        }
    }
}
