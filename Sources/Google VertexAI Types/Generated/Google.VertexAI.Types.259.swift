import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1IntegratedGradientsAttribution: Hashable, Sendable, JSON.Coded {
        @Named("blurBaselineConfig")
        public var blurBaselineConfig: Google.VertexAI.GoogleCloudAiplatformV1BlurBaselineConfig?
        @Named("smoothGradConfig")
        public var smoothGradConfig: Google.VertexAI.GoogleCloudAiplatformV1SmoothGradConfig?
        @Named("stepCount")
        public var stepCount: Int32?

        public init(
            blurBaselineConfig: Google.VertexAI.GoogleCloudAiplatformV1BlurBaselineConfig? = nil,
            smoothGradConfig: Google.VertexAI.GoogleCloudAiplatformV1SmoothGradConfig? = nil,
            stepCount: Int32? = nil
        ) {
            self.blurBaselineConfig = blurBaselineConfig
            self.smoothGradConfig = smoothGradConfig
            self.stepCount = stepCount
        }
    }
}
