import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AgentIdentity: Hashable, Sendable, JSON.Coded {
        public var email: String?
        @Named("gaiaId")
        public var gaiaId: String?
        public var tenant: Google.VertexAI.GoogleCloudAiplatformV1Tenant?

        public init(email: String? = nil, gaiaId: String? = nil, tenant: Google.VertexAI.GoogleCloudAiplatformV1Tenant? = nil) {
            self.email = email
            self.gaiaId = gaiaId
            self.tenant = tenant
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AllowedTeammates: Hashable, Sendable, JSON.Coded {
        public var teammates: [Google.VertexAI.GoogleCloudAiplatformV1Teammate]?

        public init(teammates: [Google.VertexAI.GoogleCloudAiplatformV1Teammate]? = nil) {
            self.teammates = teammates
        }
    }
}
