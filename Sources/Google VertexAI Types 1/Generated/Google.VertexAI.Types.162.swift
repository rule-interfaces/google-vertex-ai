import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookExecutionJobCustomEnvironmentSpecShieldedInstanceConfig: Hashable, Sendable, JSON.Coded {
        @Named("enableIntegrityMonitoring")
        public var enableIntegrityMonitoring: Bool?
        @Named("enableSecureBoot")
        public var enableSecureBoot: Bool?
        @Named("enableVtpm")
        public var enableVtpm: Bool?

        public init(enableIntegrityMonitoring: Bool? = nil, enableSecureBoot: Bool? = nil, enableVtpm: Bool? = nil) {
            self.enableIntegrityMonitoring = enableIntegrityMonitoring
            self.enableSecureBoot = enableSecureBoot
            self.enableVtpm = enableVtpm
        }
    }
}
