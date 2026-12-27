import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualitySpec: Hashable, Sendable, JSON.Coded {
        @Named("useReference")
        public var useReference: Bool?
        public var version: Int32?

        public init(useReference: Bool? = nil, version: Int32? = nil) {
            self.useReference = useReference
            self.version = version
        }
    }
}
