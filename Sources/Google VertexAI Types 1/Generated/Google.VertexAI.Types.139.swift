import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecDecayCurveAutomatedStoppingSpec: Hashable, Sendable, JSON.Coded {
        @Named("useElapsedDuration")
        public var useElapsedDuration: Bool?

        public init(useElapsedDuration: Bool? = nil) {
            self.useElapsedDuration = useElapsedDuration
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecMedianAutomatedStoppingSpec: Hashable, Sendable, JSON.Coded {
        @Named("useElapsedDuration")
        public var useElapsedDuration: Bool?

        public init(useElapsedDuration: Bool? = nil) {
            self.useElapsedDuration = useElapsedDuration
        }
    }
}
