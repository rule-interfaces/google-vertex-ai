public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookExecutionJobDirectNotebookSource: Hashable, Sendable, JSON.Coded {
        public var content: IETF.RFC.`4648`.Base64.Bytes?

        public init(content: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.content = content
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookExecutionJobGcsNotebookSource: Hashable, Sendable, JSON.Coded {
        public var generation: String?
        public var uri: String?

        public init(generation: String? = nil, uri: String? = nil) {
            self.generation = generation
            self.uri = uri
        }
    }
}
