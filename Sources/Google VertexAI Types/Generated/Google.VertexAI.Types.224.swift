public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RetrieveMemoriesResponseRetrievedMemory: Hashable, Sendable, JSON.Coded {
        public var distance: Google.ProtocolBuffers.Floating?
        public var memory: Google.VertexAI.GoogleCloudAiplatformV1Memory?

        public init(distance: Google.ProtocolBuffers.Floating? = nil, memory: Google.VertexAI.GoogleCloudAiplatformV1Memory? = nil) {
            self.distance = distance
            self.memory = memory
        }
    }
}
