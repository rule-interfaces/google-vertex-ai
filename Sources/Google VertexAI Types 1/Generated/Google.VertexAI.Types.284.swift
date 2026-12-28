import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExamplesRestrictionsNamespace: Hashable, Sendable, JSON.Coded {
        public var allow: [String]?
        public var deny: [String]?
        @Named("namespaceName")
        public var namespaceName: String?

        public init(allow: [String]? = nil, deny: [String]? = nil, namespaceName: String? = nil) {
            self.allow = allow
            self.deny = deny
            self.namespaceName = namespaceName
        }
    }
}
