import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EntityIdSelector: Hashable, Sendable, JSON.Coded {
        @Named("csvSource")
        public var csvSource: Google.VertexAI.GoogleCloudAiplatformV1CsvSource?
        @Named("entityIdField")
        public var entityIdField: String?

        public init(csvSource: Google.VertexAI.GoogleCloudAiplatformV1CsvSource? = nil, entityIdField: String? = nil) {
            self.csvSource = csvSource
            self.entityIdField = entityIdField
        }
    }
}
