import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerateMemoriesRequestDirectMemoriesSource: Hashable, Sendable, JSON.Coded {
        @Named("directMemories")
        public var directMemories: [Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectMemoriesSourceDirectMemory]?

        public init(directMemories: [Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectMemoriesSourceDirectMemory]? = nil) {
            self.directMemories = directMemories
        }
    }
}
