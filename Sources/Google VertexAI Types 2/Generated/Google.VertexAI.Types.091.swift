import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelMonitoringAlertConfig: Hashable, Sendable, JSON.Coded {
        @Named("emailAlertConfig")
        public var emailAlertConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringAlertConfigEmailAlertConfig?
        @Named("enableLogging")
        public var enableLogging: Bool?
        @Named("notificationChannels")
        public var notificationChannels: [String]?

        public init(emailAlertConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringAlertConfigEmailAlertConfig? = nil, enableLogging: Bool? = nil, notificationChannels: [String]? = nil) {
            self.emailAlertConfig = emailAlertConfig
            self.enableLogging = enableLogging
            self.notificationChannels = notificationChannels
        }
    }
}
