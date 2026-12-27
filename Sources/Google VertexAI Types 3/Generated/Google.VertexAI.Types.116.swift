import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1OnlineEvaluatorCloudObservability: Hashable, Sendable, JSON.Coded {
        @Named("logView")
        public var logView: String?
        @Named("openTelemetry")
        public var openTelemetry: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityOpenTelemetry?
        @Named("sessionScope")
        public var sessionScope: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilitySessionScope?
        @Named("traceScope")
        public var traceScope: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityTraceScope?
        @Named("traceView")
        public var traceView: String?

        public init(
            logView: String? = nil,
            openTelemetry: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityOpenTelemetry? = nil,
            sessionScope: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilitySessionScope? = nil,
            traceScope: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityTraceScope? = nil,
            traceView: String? = nil
        ) {
            self.logView = logView
            self.openTelemetry = openTelemetry
            self.sessionScope = sessionScope
            self.traceScope = traceScope
            self.traceView = traceView
        }
    }
}
