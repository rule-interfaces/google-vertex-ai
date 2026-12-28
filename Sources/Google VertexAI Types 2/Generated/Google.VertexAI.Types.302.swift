import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1VertexAISearch: Hashable, Sendable, JSON.Coded {
        @Named("dataStoreSpecs")
        public var dataStoreSpecs: [Google.VertexAI.GoogleCloudAiplatformV1VertexAISearchDataStoreSpec]?
        public var datastore: String?
        public var engine: String?
        public var filter: String?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(
            dataStoreSpecs: [Google.VertexAI.GoogleCloudAiplatformV1VertexAISearchDataStoreSpec]? = nil,
            datastore: String? = nil,
            engine: String? = nil,
            filter: String? = nil,
            maxResults: Int32? = nil
        ) {
            self.dataStoreSpecs = dataStoreSpecs
            self.datastore = datastore
            self.engine = engine
            self.filter = filter
            self.maxResults = maxResults
        }
    }
}
