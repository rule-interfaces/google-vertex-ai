import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GcsDestination: Hashable, Sendable, JSON.Coded {
        @Named("outputUriPrefix")
        public var outputUriPrefix: String?

        public init(outputUriPrefix: String? = nil) {
            self.outputUriPrefix = outputUriPrefix
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewBigQuerySource: Hashable, Sendable, JSON.Coded {
        @Named("entityIdColumns")
        public var entityIdColumns: [String]?
        public var uri: String?

        public init(entityIdColumns: [String]? = nil, uri: String? = nil) {
            self.entityIdColumns = entityIdColumns
            self.uri = uri
        }
    }
}
