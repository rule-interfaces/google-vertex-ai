import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1IndexDatapointCrowdingTag: Hashable, Sendable, JSON.Coded {
        @Named("crowdingAttribute")
        public var crowdingAttribute: String?

        public init(crowdingAttribute: String? = nil) {
            self.crowdingAttribute = crowdingAttribute
        }
    }
}
