import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ListAnnotationsResponse: Hashable, Sendable, JSON.Coded {
        public var annotations: [Google.VertexAI.GoogleCloudAiplatformV1Annotation]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(annotations: [Google.VertexAI.GoogleCloudAiplatformV1Annotation]? = nil, nextPageToken: String? = nil) {
            self.annotations = annotations
            self.nextPageToken = nextPageToken
        }
    }
}
