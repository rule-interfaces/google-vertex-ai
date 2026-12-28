import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureNoiseSigma: Hashable, Sendable, JSON.Coded {
        @Named("noiseSigma")
        public var noiseSigma: [Google.VertexAI.GoogleCloudAiplatformV1FeatureNoiseSigmaNoiseSigmaForFeature]?

        public init(noiseSigma: [Google.VertexAI.GoogleCloudAiplatformV1FeatureNoiseSigmaNoiseSigmaForFeature]? = nil) {
            self.noiseSigma = noiseSigma
        }
    }
}
