import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ErrorAnalysisAnnotationAttributedItem: Hashable, Sendable, JSON.Coded {
        @Named("annotationResourceName")
        public var annotationResourceName: String?
        public var distance: Google.ProtocolBuffers.Floating?

        public init(annotationResourceName: String? = nil, distance: Google.ProtocolBuffers.Floating? = nil) {
            self.annotationResourceName = annotationResourceName
            self.distance = distance
        }
    }
}
