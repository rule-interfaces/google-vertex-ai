public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PublisherModelCallToActionViewRestApi: Hashable, Sendable, JSON.Coded {
        public var documentations: [Google.VertexAI.GoogleCloudAiplatformV1PublisherModelDocumentation]?
        public var title: String?

        public init(documentations: [Google.VertexAI.GoogleCloudAiplatformV1PublisherModelDocumentation]? = nil, title: String? = nil) {
            self.documentations = documentations
            self.title = title
        }
    }
}
