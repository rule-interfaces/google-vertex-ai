public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecDiscreteValueCondition: Hashable, Sendable, JSON.Coded {
        public var values: [Google.ProtocolBuffers.Floating]?

        public init(values: [Google.ProtocolBuffers.Floating]? = nil) {
            self.values = values
        }
    }
}
