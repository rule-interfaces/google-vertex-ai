public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PublisherModelCallToActionOpenNotebooks: Hashable, Sendable, JSON.Coded {
        public var notebooks: [Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences]?

        public init(notebooks: [Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences]? = nil) {
            self.notebooks = notebooks
        }
    }
}
