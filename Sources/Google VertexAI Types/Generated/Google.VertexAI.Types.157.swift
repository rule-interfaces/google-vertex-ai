import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluateDatasetRun: Hashable, Sendable, JSON.Coded {
        @Named("checkpointId")
        public var checkpointId: String?
        public var error: Google.VertexAI.GoogleRpcStatus?
        @Named("evaluateDatasetResponse")
        public var evaluateDatasetResponse: Google.VertexAI.GoogleCloudAiplatformV1EvaluateDatasetResponse?
        @Named("evaluationRun")
        public var evaluationRun: String?
        @Named("operationName")
        public var operationName: String?

        public init(
            checkpointId: String? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            evaluateDatasetResponse: Google.VertexAI.GoogleCloudAiplatformV1EvaluateDatasetResponse? = nil,
            evaluationRun: String? = nil,
            operationName: String? = nil
        ) {
            self.checkpointId = checkpointId
            self.error = error
            self.evaluateDatasetResponse = evaluateDatasetResponse
            self.evaluationRun = evaluationRun
            self.operationName = operationName
        }
    }
}
