import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Segment: Hashable, Sendable, JSON.Coded {
        @Named("endIndex")
        public var endIndex: Int32?
        @Named("partIndex")
        public var partIndex: Int32?
        @Named("startIndex")
        public var startIndex: Int32?
        public var text: String?

        public init(endIndex: Int32? = nil, partIndex: Int32? = nil, startIndex: Int32? = nil, text: String? = nil) {
            self.endIndex = endIndex
            self.partIndex = partIndex
            self.startIndex = startIndex
            self.text = text
        }
    }
}
