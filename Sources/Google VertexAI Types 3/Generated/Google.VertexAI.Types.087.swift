public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1IngestionDirectContentsSource: Hashable, Sendable, JSON.Coded {
        public var events: [Google.VertexAI.GoogleCloudAiplatformV1IngestionDirectContentsSourceEvent]?

        public init(events: [Google.VertexAI.GoogleCloudAiplatformV1IngestionDirectContentsSourceEvent]? = nil) {
            self.events = events
        }
    }
}
