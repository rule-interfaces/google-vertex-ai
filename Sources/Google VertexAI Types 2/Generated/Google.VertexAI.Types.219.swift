import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MetricMetadata: Hashable, Sendable, JSON.Coded {
        @Named("otherMetadata")
        public var otherMetadata: [String: JSON]?
        @Named("scoreRange")
        public var scoreRange: Google.VertexAI.GoogleCloudAiplatformV1MetricMetadataScoreRange?
        public var title: String?

        public init(otherMetadata: [String: JSON]? = nil, scoreRange: Google.VertexAI.GoogleCloudAiplatformV1MetricMetadataScoreRange? = nil, title: String? = nil) {
            self.otherMetadata = otherMetadata
            self.scoreRange = scoreRange
            self.title = title
        }
    }
}
