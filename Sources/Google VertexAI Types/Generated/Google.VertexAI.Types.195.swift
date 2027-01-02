import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExplanationParameters: Hashable, Sendable, JSON.Coded {
        public var examples: Google.VertexAI.GoogleCloudAiplatformV1Examples?
        @Named("integratedGradientsAttribution")
        public var integratedGradientsAttribution: Google.VertexAI.GoogleCloudAiplatformV1IntegratedGradientsAttribution?
        @Named("outputIndices")
        public var outputIndices: [JSON]?
        @Named("sampledShapleyAttribution")
        public var sampledShapleyAttribution: Google.VertexAI.GoogleCloudAiplatformV1SampledShapleyAttribution?
        @Named("topK")
        public var topK: Int32?
        @Named("xraiAttribution")
        public var xraiAttribution: Google.VertexAI.GoogleCloudAiplatformV1XraiAttribution?

        public init(
            examples: Google.VertexAI.GoogleCloudAiplatformV1Examples? = nil,
            integratedGradientsAttribution: Google.VertexAI.GoogleCloudAiplatformV1IntegratedGradientsAttribution? = nil,
            outputIndices: [JSON]? = nil,
            sampledShapleyAttribution: Google.VertexAI.GoogleCloudAiplatformV1SampledShapleyAttribution? = nil,
            topK: Int32? = nil,
            xraiAttribution: Google.VertexAI.GoogleCloudAiplatformV1XraiAttribution? = nil
        ) {
            self.examples = examples
            self.integratedGradientsAttribution = integratedGradientsAttribution
            self.outputIndices = outputIndices
            self.sampledShapleyAttribution = sampledShapleyAttribution
            self.topK = topK
            self.xraiAttribution = xraiAttribution
        }
    }
}
