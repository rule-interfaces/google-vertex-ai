import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityOpenTelemetry: Hashable, Sendable, JSON.Coded {
        @Named("semconvVersion")
        public var semconvVersion: String?

        public init(semconvVersion: String? = nil) {
            self.semconvVersion = semconvVersion
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1OnlineEvaluatorConfigRandomSampling: Hashable, Sendable, JSON.Coded {
        public var percentage: Int32?

        public init(percentage: Int32? = nil) {
            self.percentage = percentage
        }
    }
}
