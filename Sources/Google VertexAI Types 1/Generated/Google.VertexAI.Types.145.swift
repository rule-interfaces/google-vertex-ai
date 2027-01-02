import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1IntermediateExtractedMemory: Hashable, Sendable, JSON.Coded {
        public var context: String?
        public var fact: String?
        @Named("structuredData")
        public var structuredData: [String: JSON]?

        public init(context: String? = nil, fact: String? = nil, structuredData: [String: JSON]? = nil) {
            self.context = context
            self.fact = fact
            self.structuredData = structuredData
        }
    }
}
