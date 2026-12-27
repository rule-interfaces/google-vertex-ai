import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ObservabilityConfig: Hashable, Sendable, JSON.Coded {
        @Named("artifactGcsBucket")
        public var artifactGcsBucket: String?
        @Named("observabilityEnabled")
        public var observabilityEnabled: Bool?
        @Named("sensitiveLoggingEnabled")
        public var sensitiveLoggingEnabled: Bool?

        public init(artifactGcsBucket: String? = nil, observabilityEnabled: Bool? = nil, sensitiveLoggingEnabled: Bool? = nil) {
            self.artifactGcsBucket = artifactGcsBucket
            self.observabilityEnabled = observabilityEnabled
            self.sensitiveLoggingEnabled = sensitiveLoggingEnabled
        }
    }
}
