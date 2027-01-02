import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ColabImage: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("releaseName")
        public var releaseName: String?

        public init(description: String? = nil, releaseName: String? = nil) {
            self.description = description
            self.releaseName = releaseName
        }
    }
}
