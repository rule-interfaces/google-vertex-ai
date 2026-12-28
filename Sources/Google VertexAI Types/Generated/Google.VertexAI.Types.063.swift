import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewDirectWriteResponse: Hashable, Sendable, JSON.Coded {
        public var status: Google.VertexAI.GoogleRpcStatus?
        @Named("writeResponses")
        public var writeResponses: [Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDirectWriteResponseWriteResponse]?

        public init(status: Google.VertexAI.GoogleRpcStatus? = nil, writeResponses: [Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDirectWriteResponseWriteResponse]? = nil) {
            self.status = status
            self.writeResponses = writeResponses
        }
    }
}
