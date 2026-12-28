import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RagVectorDbConfigRagManagedDbANN: Hashable, Sendable, JSON.Coded {
        @Named("leafCount")
        public var leafCount: Int32?
        @Named("treeDepth")
        public var treeDepth: Int32?

        public init(leafCount: Int32? = nil, treeDepth: Int32? = nil) {
            self.leafCount = leafCount
            self.treeDepth = treeDepth
        }
    }
}
