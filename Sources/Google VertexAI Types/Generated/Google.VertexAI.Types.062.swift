import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewDirectWriteRequestDataKeyAndFeatureValues: Hashable, Sendable, JSON.Coded {
        @Named("dataKey")
        public var dataKey: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDataKey?
        public var features: [Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDirectWriteRequestDataKeyAndFeatureValuesFeature]?

        public init(
            dataKey: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDataKey? = nil,
            features: [Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDirectWriteRequestDataKeyAndFeatureValuesFeature]? = nil
        ) {
            self.dataKey = dataKey
            self.features = features
        }
    }
}
