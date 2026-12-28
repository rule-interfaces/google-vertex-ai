import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AnalyzedInvocation: Hashable, Sendable, JSON.Coded {
        public var assessment: Google.VertexAI.GoogleCloudAiplatformV1Assessment?
        @Named("invocationId")
        public var invocationId: String?
        @Named("invocationState")
        public var invocationState: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedInvocation.InvocationState?
        public var name: String?

        public init(
            assessment: Google.VertexAI.GoogleCloudAiplatformV1Assessment? = nil,
            invocationId: String? = nil,
            invocationState: Google.VertexAI.GoogleCloudAiplatformV1AnalyzedInvocation.InvocationState? = nil,
            name: String? = nil
        ) {
            self.assessment = assessment
            self.invocationId = invocationId
            self.invocationState = invocationState
            self.name = name
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AnalyzedInvocation.InvocationState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INVOCATION_STATE_UNSPECIFIED": .invocationStateUnspecified
            case "INVOCATION_STATE_ANOMALOUS": .invocationStateAnomalous
            case "INVOCATION_STATE_NOT_ANOMALOUS": .invocationStateNotAnomalous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invocationStateUnspecified: "INVOCATION_STATE_UNSPECIFIED"
        case .invocationStateAnomalous: "INVOCATION_STATE_ANOMALOUS"
        case .invocationStateNotAnomalous: "INVOCATION_STATE_NOT_ANOMALOUS"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AnalyzedInvocation {
    public enum InvocationState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invocationStateUnspecified
        case invocationStateAnomalous
        case invocationStateNotAnomalous
        case other(String)
    }
}
