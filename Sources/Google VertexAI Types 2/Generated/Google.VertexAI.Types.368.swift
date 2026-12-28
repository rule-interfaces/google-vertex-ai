import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1VertexAISearchDataStoreSpec: Hashable, Sendable, JSON.Coded {
        @Named("dataStore")
        public var dataStore: String?
        public var filter: String?

        public init(dataStore: String? = nil, filter: String? = nil) {
            self.dataStore = dataStore
            self.filter = filter
        }
    }
}
