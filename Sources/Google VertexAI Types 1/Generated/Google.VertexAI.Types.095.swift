public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagManagedDbConfigSpanner: Hashable, Sendable, JSON.Coded {
        public var basic: JSON?
        public var scaled: JSON?
        public var unprovisioned: JSON?

        public init(basic: JSON? = nil, scaled: JSON? = nil, unprovisioned: JSON? = nil) {
            self.basic = basic
            self.scaled = scaled
            self.unprovisioned = unprovisioned
        }
    }
}
