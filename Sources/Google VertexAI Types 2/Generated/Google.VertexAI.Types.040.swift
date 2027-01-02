import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BigQueryRequestSet: Hashable, Sendable, JSON.Coded {
        @Named("candidateResponseColumns")
        public var candidateResponseColumns: [String: String]?
        @Named("promptColumn")
        public var promptColumn: String?
        @Named("rubricsColumn")
        public var rubricsColumn: String?
        @Named("samplingConfig")
        public var samplingConfig: Google.VertexAI.GoogleCloudAiplatformV1BigQueryRequestSetSamplingConfig?
        public var uri: String?

        public init(
            candidateResponseColumns: [String: String]? = nil,
            promptColumn: String? = nil,
            rubricsColumn: String? = nil,
            samplingConfig: Google.VertexAI.GoogleCloudAiplatformV1BigQueryRequestSetSamplingConfig? = nil,
            uri: String? = nil
        ) {
            self.candidateResponseColumns = candidateResponseColumns
            self.promptColumn = promptColumn
            self.rubricsColumn = rubricsColumn
            self.samplingConfig = samplingConfig
            self.uri = uri
        }
    }
}
