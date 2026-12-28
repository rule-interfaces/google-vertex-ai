import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Probe: Hashable, Sendable, JSON.Coded {
        public var exec: Google.VertexAI.GoogleCloudAiplatformV1ProbeExecAction?
        @Named("failureThreshold")
        public var failureThreshold: Int32?
        public var grpc: Google.VertexAI.GoogleCloudAiplatformV1ProbeGrpcAction?
        @Named("httpGet")
        public var httpGet: Google.VertexAI.GoogleCloudAiplatformV1ProbeHttpGetAction?
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Int32?
        @Named("periodSeconds")
        public var periodSeconds: Int32?
        @Named("successThreshold")
        public var successThreshold: Int32?
        @Named("tcpSocket")
        public var tcpSocket: Google.VertexAI.GoogleCloudAiplatformV1ProbeTcpSocketAction?
        @Named("timeoutSeconds")
        public var timeoutSeconds: Int32?

        public init(
            exec: Google.VertexAI.GoogleCloudAiplatformV1ProbeExecAction? = nil,
            failureThreshold: Int32? = nil,
            grpc: Google.VertexAI.GoogleCloudAiplatformV1ProbeGrpcAction? = nil,
            httpGet: Google.VertexAI.GoogleCloudAiplatformV1ProbeHttpGetAction? = nil,
            initialDelaySeconds: Int32? = nil,
            periodSeconds: Int32? = nil,
            successThreshold: Int32? = nil,
            tcpSocket: Google.VertexAI.GoogleCloudAiplatformV1ProbeTcpSocketAction? = nil,
            timeoutSeconds: Int32? = nil
        ) {
            self.exec = exec
            self.failureThreshold = failureThreshold
            self.grpc = grpc
            self.httpGet = httpGet
            self.initialDelaySeconds = initialDelaySeconds
            self.periodSeconds = periodSeconds
            self.successThreshold = successThreshold
            self.tcpSocket = tcpSocket
            self.timeoutSeconds = timeoutSeconds
        }
    }
}
