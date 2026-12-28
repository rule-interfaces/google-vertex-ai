import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SandboxEnvironmentTemplateEgressControlConfig: Hashable, Sendable, JSON.Coded {
        @Named("dnsPeeringConfigs")
        public var dnsPeeringConfigs: [Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateEgressControlConfigDnsPeeringConfig]?
        @Named("internetAccess")
        public var internetAccess: Bool?
        @Named("networkAttachment")
        public var networkAttachment: String?

        public init(
            dnsPeeringConfigs: [Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateEgressControlConfigDnsPeeringConfig]? = nil,
            internetAccess: Bool? = nil,
            networkAttachment: String? = nil
        ) {
            self.dnsPeeringConfigs = dnsPeeringConfigs
            self.internetAccess = internetAccess
            self.networkAttachment = networkAttachment
        }
    }
}
