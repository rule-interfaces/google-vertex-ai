import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PipelineJobRuntimeConfig: Hashable, Sendable, JSON.Coded {
        @Named("failurePolicy")
        public var failurePolicy: Google.VertexAI.GoogleCloudAiplatformV1PipelineJobRuntimeConfig.FailurePolicy?
        @Named("gcsOutputDirectory")
        public var gcsOutputDirectory: String?
        @Named("inputArtifacts")
        public var inputArtifacts: [String: Google.VertexAI.GoogleCloudAiplatformV1PipelineJobRuntimeConfigInputArtifact]?
        @Named("parameterValues")
        public var parameterValues: JSON?
        public var parameters: [String: Google.VertexAI.GoogleCloudAiplatformV1Value]?

        public init(
            failurePolicy: Google.VertexAI.GoogleCloudAiplatformV1PipelineJobRuntimeConfig.FailurePolicy? = nil,
            gcsOutputDirectory: String? = nil,
            inputArtifacts: [String: Google.VertexAI.GoogleCloudAiplatformV1PipelineJobRuntimeConfigInputArtifact]? = nil,
            parameterValues: JSON? = nil,
            parameters: [String: Google.VertexAI.GoogleCloudAiplatformV1Value]? = nil
        ) {
            self.failurePolicy = failurePolicy
            self.gcsOutputDirectory = gcsOutputDirectory
            self.inputArtifacts = inputArtifacts
            self.parameterValues = parameterValues
            self.parameters = parameters
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PipelineJobRuntimeConfig.FailurePolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PIPELINE_FAILURE_POLICY_UNSPECIFIED": .pipelineFailurePolicyUnspecified
            case "PIPELINE_FAILURE_POLICY_FAIL_SLOW": .pipelineFailurePolicyFailSlow
            case "PIPELINE_FAILURE_POLICY_FAIL_FAST": .pipelineFailurePolicyFailFast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pipelineFailurePolicyUnspecified: "PIPELINE_FAILURE_POLICY_UNSPECIFIED"
        case .pipelineFailurePolicyFailSlow: "PIPELINE_FAILURE_POLICY_FAIL_SLOW"
        case .pipelineFailurePolicyFailFast: "PIPELINE_FAILURE_POLICY_FAIL_FAST"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PipelineJobRuntimeConfig {
    public enum FailurePolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pipelineFailurePolicyUnspecified
        case pipelineFailurePolicyFailSlow
        case pipelineFailurePolicyFailFast
        case other(String)
    }
}
