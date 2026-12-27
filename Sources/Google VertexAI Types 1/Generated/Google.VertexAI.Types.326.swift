public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RayClusterAutoscalingSpec: Hashable, Sendable, JSON.Coded {
        @Named("idleTimeoutMinutes")
        public var idleTimeoutMinutes: Coder::Coder.Text<Int64>?
        @Named("upscalingSpeed")
        public var upscalingSpeed: Coder::Coder.Text<Int64>?

        public init(idleTimeoutMinutes: Coder::Coder.Text<Int64>? = nil, upscalingSpeed: Coder::Coder.Text<Int64>? = nil) {
            self.idleTimeoutMinutes = idleTimeoutMinutes
            self.upscalingSpeed = upscalingSpeed
        }
    }
}
