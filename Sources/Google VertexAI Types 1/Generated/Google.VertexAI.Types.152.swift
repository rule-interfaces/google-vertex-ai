import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelGardenSource: Hashable, Sendable, JSON.Coded {
        @Named("publicModelName")
        public var publicModelName: String?
        @Named("skipHfModelCache")
        public var skipHfModelCache: Bool?
        @Named("versionId")
        public var versionId: String?

        public init(publicModelName: String? = nil, skipHfModelCache: Bool? = nil, versionId: String? = nil) {
            self.publicModelName = publicModelName
            self.skipHfModelCache = skipHfModelCache
            self.versionId = versionId
        }
    }
}
