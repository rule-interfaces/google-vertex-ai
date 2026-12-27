public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagManagedDbConfig: Hashable, Sendable, JSON.Coded {
        public var basic: JSON?
        public var scaled: JSON?
        public var serverless: JSON?
        public var spanner: Google.VertexAI.GoogleCloudAiplatformV1RagManagedDbConfigSpanner?
        public var unprovisioned: JSON?

        public init(basic: JSON? = nil, scaled: JSON? = nil, serverless: JSON? = nil, spanner: Google.VertexAI.GoogleCloudAiplatformV1RagManagedDbConfigSpanner? = nil, unprovisioned: JSON? = nil) {
            self.basic = basic
            self.scaled = scaled
            self.serverless = serverless
            self.spanner = spanner
            self.unprovisioned = unprovisioned
        }
    }
}
