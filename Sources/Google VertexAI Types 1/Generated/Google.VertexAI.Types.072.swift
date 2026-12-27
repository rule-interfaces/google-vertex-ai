import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EventActions: Hashable, Sendable, JSON.Coded {
        @Named("artifactDelta")
        public var artifactDelta: [String: Int32]?
        public var escalate: Bool?
        @Named("requestedAuthConfigs")
        public var requestedAuthConfigs: [String: JSON]?
        @Named("skipSummarization")
        public var skipSummarization: Bool?
        @Named("stateDelta")
        public var stateDelta: [String: JSON]?
        @Named("transferAgent")
        public var transferAgent: String?

        public init(
            artifactDelta: [String: Int32]? = nil,
            escalate: Bool? = nil,
            requestedAuthConfigs: [String: JSON]? = nil,
            skipSummarization: Bool? = nil,
            stateDelta: [String: JSON]? = nil,
            transferAgent: String? = nil
        ) {
            self.artifactDelta = artifactDelta
            self.escalate = escalate
            self.requestedAuthConfigs = requestedAuthConfigs
            self.skipSummarization = skipSummarization
            self.stateDelta = stateDelta
            self.transferAgent = transferAgent
        }
    }
}
