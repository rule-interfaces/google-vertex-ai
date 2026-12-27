import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Assessment: Hashable, Sendable, JSON.Coded {
        @Named("detectorFindings")
        public var detectorFindings: [Google.VertexAI.GoogleCloudAiplatformV1AssessmentDetectorFinding]?

        public init(detectorFindings: [Google.VertexAI.GoogleCloudAiplatformV1AssessmentDetectorFinding]? = nil) {
            self.detectorFindings = detectorFindings
        }
    }
}
