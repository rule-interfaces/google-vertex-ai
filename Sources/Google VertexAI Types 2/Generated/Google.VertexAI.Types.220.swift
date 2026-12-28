import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PairwiseMetricSpec: Hashable, Sendable, JSON.Coded {
        @Named("baselineResponseFieldName")
        public var baselineResponseFieldName: String?
        @Named("candidateResponseFieldName")
        public var candidateResponseFieldName: String?
        @Named("customOutputFormatConfig")
        public var customOutputFormatConfig: Google.VertexAI.GoogleCloudAiplatformV1CustomOutputFormatConfig?
        @Named("metricPromptTemplate")
        public var metricPromptTemplate: String?
        @Named("systemInstruction")
        public var systemInstruction: String?

        public init(
            baselineResponseFieldName: String? = nil,
            candidateResponseFieldName: String? = nil,
            customOutputFormatConfig: Google.VertexAI.GoogleCloudAiplatformV1CustomOutputFormatConfig? = nil,
            metricPromptTemplate: String? = nil,
            systemInstruction: String? = nil
        ) {
            self.baselineResponseFieldName = baselineResponseFieldName
            self.candidateResponseFieldName = candidateResponseFieldName
            self.customOutputFormatConfig = customOutputFormatConfig
            self.metricPromptTemplate = metricPromptTemplate
            self.systemInstruction = systemInstruction
        }
    }
}
