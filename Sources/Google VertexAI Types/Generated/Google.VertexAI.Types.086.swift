public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerateMemoriesRequestDirectContentsSource: Hashable, Sendable, JSON.Coded {
        public var events: [Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectContentsSourceEvent]?

        public init(events: [Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectContentsSourceEvent]? = nil) {
            self.events = events
        }
    }
}
