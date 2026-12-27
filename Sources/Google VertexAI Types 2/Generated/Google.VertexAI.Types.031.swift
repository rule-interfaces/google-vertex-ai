import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ImportDataConfig: Hashable, Sendable, JSON.Coded {
        @Named("annotationLabels")
        public var annotationLabels: [String: String]?
        @Named("dataItemLabels")
        public var dataItemLabels: [String: String]?
        @Named("gcsSource")
        public var gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource?
        @Named("importSchemaUri")
        public var importSchemaUri: String?

        public init(
            annotationLabels: [String: String]? = nil,
            dataItemLabels: [String: String]? = nil,
            gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource? = nil,
            importSchemaUri: String? = nil
        ) {
            self.annotationLabels = annotationLabels
            self.dataItemLabels = dataItemLabels
            self.gcsSource = gcsSource
            self.importSchemaUri = importSchemaUri
        }
    }
}
