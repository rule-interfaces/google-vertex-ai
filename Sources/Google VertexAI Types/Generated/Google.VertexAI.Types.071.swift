import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReadFeatureValuesResponse: Hashable, Sendable, JSON.Coded {
        @Named("entityView")
        public var entityView: Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponseEntityView?
        public var header: Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponseHeader?

        public init(
            entityView: Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponseEntityView? = nil,
            header: Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponseHeader? = nil
        ) {
            self.entityView = entityView
            self.header = header
        }
    }
}
