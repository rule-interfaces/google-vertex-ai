import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DestinationFeatureSetting: Hashable, Sendable, JSON.Coded {
        @Named("destinationField")
        public var destinationField: String?
        @Named("featureId")
        public var featureId: String?

        public init(destinationField: String? = nil, featureId: String? = nil) {
            self.destinationField = destinationField
            self.featureId = featureId
        }
    }
}
