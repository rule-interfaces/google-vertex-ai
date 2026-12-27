import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ResourcesConsumed: Hashable, Sendable, JSON.Coded {
        @Named("replicaHours")
        public var replicaHours: Double?

        public init(replicaHours: Double? = nil) {
            self.replicaHours = replicaHours
        }
    }
}
