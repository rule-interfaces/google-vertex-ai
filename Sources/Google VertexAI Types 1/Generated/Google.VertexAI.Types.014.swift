import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Persona: Hashable, Sendable, JSON.Coded {
        @Named("avatarUrl")
        public var avatarUrl: String?
        @Named("displayName")
        public var displayName: String?
        public var personality: String?
        public var role: String?
        @Named("voiceName")
        public var voiceName: String?

        public init(avatarUrl: String? = nil, displayName: String? = nil, personality: String? = nil, role: String? = nil, voiceName: String? = nil) {
            self.avatarUrl = avatarUrl
            self.displayName = displayName
            self.personality = personality
            self.role = role
            self.voiceName = voiceName
        }
    }
}
