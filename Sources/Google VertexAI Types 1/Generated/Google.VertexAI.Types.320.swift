import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ErrorAnalysisAnnotationAttributedItem: Hashable, Sendable, JSON.Coded {
        @Named("annotationResourceName")
        public var annotationResourceName: String?
        public var distance: Double?

        public init(annotationResourceName: String? = nil, distance: Double? = nil) {
            self.annotationResourceName = annotationResourceName
            self.distance = distance
        }
    }
}
