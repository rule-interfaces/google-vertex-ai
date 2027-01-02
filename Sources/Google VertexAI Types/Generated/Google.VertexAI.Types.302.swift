import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SmoothGradConfig: Hashable, Sendable, JSON.Coded {
        @Named("featureNoiseSigma")
        public var featureNoiseSigma: Google.VertexAI.GoogleCloudAiplatformV1FeatureNoiseSigma?
        @Named("noiseSigma")
        public var noiseSigma: Google.ProtocolBuffers.Floating?
        @Named("noisySampleCount")
        public var noisySampleCount: Int32?

        public init(featureNoiseSigma: Google.VertexAI.GoogleCloudAiplatformV1FeatureNoiseSigma? = nil, noiseSigma: Google.ProtocolBuffers.Floating? = nil, noisySampleCount: Int32? = nil) {
            self.featureNoiseSigma = featureNoiseSigma
            self.noiseSigma = noiseSigma
            self.noisySampleCount = noisySampleCount
        }
    }
}
