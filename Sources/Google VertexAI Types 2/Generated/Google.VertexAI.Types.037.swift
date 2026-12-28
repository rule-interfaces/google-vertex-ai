import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PrivateServiceConnectConfig: Hashable, Sendable, JSON.Coded {
        @Named("enablePrivateServiceConnect")
        public var enablePrivateServiceConnect: Bool?
        @Named("projectAllowlist")
        public var projectAllowlist: [String]?
        @Named("pscAutomationConfigs")
        public var pscAutomationConfigs: [Google.VertexAI.GoogleCloudAiplatformV1PSCAutomationConfig]?
        @Named("serviceAttachment")
        public var serviceAttachment: String?

        public init(
            enablePrivateServiceConnect: Bool? = nil,
            projectAllowlist: [String]? = nil,
            pscAutomationConfigs: [Google.VertexAI.GoogleCloudAiplatformV1PSCAutomationConfig]? = nil,
            serviceAttachment: String? = nil
        ) {
            self.enablePrivateServiceConnect = enablePrivateServiceConnect
            self.projectAllowlist = projectAllowlist
            self.pscAutomationConfigs = pscAutomationConfigs
            self.serviceAttachment = serviceAttachment
        }
    }
}
