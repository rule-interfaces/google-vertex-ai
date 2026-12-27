import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelOriginalModelInfo: Hashable, Sendable, JSON.Coded {
        public var model: String?

        public init(model: String? = nil) {
            self.model = model
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PredictSchemata: Hashable, Sendable, JSON.Coded {
        @Named("instanceSchemaUri")
        public var instanceSchemaUri: String?
        @Named("parametersSchemaUri")
        public var parametersSchemaUri: String?
        @Named("predictionSchemaUri")
        public var predictionSchemaUri: String?

        public init(instanceSchemaUri: String? = nil, parametersSchemaUri: String? = nil, predictionSchemaUri: String? = nil) {
            self.instanceSchemaUri = instanceSchemaUri
            self.parametersSchemaUri = parametersSchemaUri
            self.predictionSchemaUri = predictionSchemaUri
        }
    }
}
