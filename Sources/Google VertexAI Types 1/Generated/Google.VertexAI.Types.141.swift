import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1IndexDatapointRestriction: Hashable, Sendable, JSON.Coded {
        @Named("allowList")
        public var allowList: [String]?
        @Named("denyList")
        public var denyList: [String]?
        public var namespace: String?

        public init(allowList: [String]? = nil, denyList: [String]? = nil, namespace: String? = nil) {
            self.allowList = allowList
            self.denyList = denyList
            self.namespace = namespace
        }
    }
}
