import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1UserActionReference: Hashable, Sendable, JSON.Coded {
        @Named("dataLabelingJob")
        public var dataLabelingJob: String?
        public var method: String?
        public var operation: String?

        public init(dataLabelingJob: String? = nil, method: String? = nil, operation: String? = nil) {
            self.dataLabelingJob = dataLabelingJob
            self.method = method
            self.operation = operation
        }
    }
}
