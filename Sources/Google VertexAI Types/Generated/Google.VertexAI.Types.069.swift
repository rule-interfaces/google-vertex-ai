import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DeleteFeatureValuesRequestSelectEntity: Hashable, Sendable, JSON.Coded {
        @Named("entityIdSelector")
        public var entityIdSelector: Google.VertexAI.GoogleCloudAiplatformV1EntityIdSelector?

        public init(entityIdSelector: Google.VertexAI.GoogleCloudAiplatformV1EntityIdSelector? = nil) {
            self.entityIdSelector = entityIdSelector
        }
    }
}
