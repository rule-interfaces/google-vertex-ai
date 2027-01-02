import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListDetectorRevisionsResponse: Hashable, Sendable, JSON.Coded {
        public var detectors: [Google.VertexAI.GoogleCloudAiplatformV1Detector]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(detectors: [Google.VertexAI.GoogleCloudAiplatformV1Detector]? = nil, nextPageToken: String? = nil) {
            self.detectors = detectors
            self.nextPageToken = nextPageToken
        }
    }
}
