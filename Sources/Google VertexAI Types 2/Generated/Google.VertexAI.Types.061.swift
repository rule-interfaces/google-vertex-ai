import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DeleteFeatureValuesRequestSelectTimeRangeAndFeature: Hashable, Sendable, JSON.Coded {
        @Named("featureSelector")
        public var featureSelector: Google.VertexAI.GoogleCloudAiplatformV1FeatureSelector?
        @Named("skipOnlineStorageDelete")
        public var skipOnlineStorageDelete: Bool?
        @Named("timeRange")
        public var timeRange: Google.VertexAI.GoogleTypeInterval?

        public init(featureSelector: Google.VertexAI.GoogleCloudAiplatformV1FeatureSelector? = nil, skipOnlineStorageDelete: Bool? = nil, timeRange: Google.VertexAI.GoogleTypeInterval? = nil) {
            self.featureSelector = featureSelector
            self.skipOnlineStorageDelete = skipOnlineStorageDelete
            self.timeRange = timeRange
        }
    }
}
