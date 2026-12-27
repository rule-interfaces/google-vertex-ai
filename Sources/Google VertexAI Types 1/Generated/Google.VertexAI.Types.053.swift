import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BatchImportEvaluatedAnnotationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("importedEvaluatedAnnotationsCount")
        public var importedEvaluatedAnnotationsCount: Int32?

        public init(importedEvaluatedAnnotationsCount: Int32? = nil) {
            self.importedEvaluatedAnnotationsCount = importedEvaluatedAnnotationsCount
        }
    }
}
