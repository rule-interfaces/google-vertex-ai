import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BigQuerySource: Hashable, Sendable, JSON.Coded {
        @Named("inputUri")
        public var inputUri: String?

        public init(inputUri: String? = nil) {
            self.inputUri = inputUri
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ImportFeatureValuesRequestFeatureSpec: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("sourceField")
        public var sourceField: String?

        public init(id: String? = nil, sourceField: String? = nil) {
            self.id = id
            self.sourceField = sourceField
        }
    }
}
