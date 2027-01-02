import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EnvVar: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var value: String?

        public init(name: String? = nil, value: String? = nil) {
            self.name = name
            self.value = value
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Port: Hashable, Sendable, JSON.Coded {
        @Named("containerPort")
        public var containerPort: Int32?

        public init(containerPort: Int32? = nil) {
            self.containerPort = containerPort
        }
    }
}
