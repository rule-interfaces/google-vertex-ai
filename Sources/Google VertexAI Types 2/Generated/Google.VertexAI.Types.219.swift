import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PointwiseMetricSpec: Hashable, Sendable, JSON.Coded {
        @Named("customOutputFormatConfig")
        public var customOutputFormatConfig: Google.VertexAI.GoogleCloudAiplatformV1CustomOutputFormatConfig?
        @Named("metricPromptTemplate")
        public var metricPromptTemplate: String?
        @Named("systemInstruction")
        public var systemInstruction: String?

        public init(customOutputFormatConfig: Google.VertexAI.GoogleCloudAiplatformV1CustomOutputFormatConfig? = nil, metricPromptTemplate: String? = nil, systemInstruction: String? = nil) {
            self.customOutputFormatConfig = customOutputFormatConfig
            self.metricPromptTemplate = metricPromptTemplate
            self.systemInstruction = systemInstruction
        }
    }
}
