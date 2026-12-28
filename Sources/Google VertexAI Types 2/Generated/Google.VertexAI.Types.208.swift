import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DataItemView: Hashable, Sendable, JSON.Coded {
        public var annotations: [Google.VertexAI.GoogleCloudAiplatformV1Annotation]?
        @Named("dataItem")
        public var dataItem: Google.VertexAI.GoogleCloudAiplatformV1DataItem?
        @Named("hasTruncatedAnnotations")
        public var hasTruncatedAnnotations: Bool?

        public init(annotations: [Google.VertexAI.GoogleCloudAiplatformV1Annotation]? = nil, dataItem: Google.VertexAI.GoogleCloudAiplatformV1DataItem? = nil, hasTruncatedAnnotations: Bool? = nil) {
            self.annotations = annotations
            self.dataItem = dataItem
            self.hasTruncatedAnnotations = hasTruncatedAnnotations
        }
    }
}
