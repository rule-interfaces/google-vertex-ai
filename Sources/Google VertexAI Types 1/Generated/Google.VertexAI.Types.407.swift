import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PublisherModelResourceReference: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("resourceName")
        public var resourceName: String?
        public var uri: String?
        @Named("useCase")
        public var useCase: String?

        public init(description: String? = nil, resourceName: String? = nil, uri: String? = nil, useCase: String? = nil) {
            self.description = description
            self.resourceName = resourceName
            self.uri = uri
            self.useCase = useCase
        }
    }
}
