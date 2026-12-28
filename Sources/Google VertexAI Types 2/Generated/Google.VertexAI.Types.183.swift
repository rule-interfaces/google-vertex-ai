public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagVectorDbConfigRagManagedDb: Hashable, Sendable, JSON.Coded {
        public var ann: Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfigRagManagedDbANN?
        public var knn: JSON?

        public init(ann: Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfigRagManagedDbANN? = nil, knn: JSON? = nil) {
            self.ann = ann
            self.knn = knn
        }
    }
}
