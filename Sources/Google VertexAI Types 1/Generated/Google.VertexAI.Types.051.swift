public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelDeploymentMonitoringScheduleConfig: Hashable, Sendable, JSON.Coded {
        @Named("monitorInterval")
        public var monitorInterval: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("monitorWindow")
        public var monitorWindow: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(monitorInterval: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, monitorWindow: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil) {
            self.monitorInterval = monitorInterval
            self.monitorWindow = monitorWindow
        }
    }
}
