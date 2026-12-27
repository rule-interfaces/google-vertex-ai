import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookEucConfig: Hashable, Sendable, JSON.Coded {
        @Named("bypassActasCheck")
        public var bypassActasCheck: Bool?
        @Named("eucDisabled")
        public var eucDisabled: Bool?

        public init(bypassActasCheck: Bool? = nil, eucDisabled: Bool? = nil) {
            self.bypassActasCheck = bypassActasCheck
            self.eucDisabled = eucDisabled
        }
    }
}
