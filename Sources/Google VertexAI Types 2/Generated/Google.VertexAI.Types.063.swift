import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureSelector: Hashable, Sendable, JSON.Coded {
        @Named("idMatcher")
        public var idMatcher: Google.VertexAI.GoogleCloudAiplatformV1IdMatcher?

        public init(idMatcher: Google.VertexAI.GoogleCloudAiplatformV1IdMatcher? = nil) {
            self.idMatcher = idMatcher
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AvroSource: Hashable, Sendable, JSON.Coded {
        @Named("gcsSource")
        public var gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource?

        public init(gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource? = nil) {
            self.gcsSource = gcsSource
        }
    }
}
