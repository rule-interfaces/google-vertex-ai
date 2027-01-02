import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GcsSource: Hashable, Sendable, JSON.Coded {
        public var uris: [String]?

        public init(uris: [String]? = nil) {
            self.uris = uris
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BigQueryDestination: Hashable, Sendable, JSON.Coded {
        @Named("outputUri")
        public var outputUri: String?

        public init(outputUri: String? = nil) {
            self.outputUri = outputUri
        }
    }
}
