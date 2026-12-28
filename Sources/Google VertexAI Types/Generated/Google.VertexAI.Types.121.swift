import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ResourceRuntimeSpec: Hashable, Sendable, JSON.Coded {
        @Named("raySpec")
        public var raySpec: Google.VertexAI.GoogleCloudAiplatformV1RaySpec?
        @Named("serviceAccountSpec")
        public var serviceAccountSpec: Google.VertexAI.GoogleCloudAiplatformV1ServiceAccountSpec?

        public init(raySpec: Google.VertexAI.GoogleCloudAiplatformV1RaySpec? = nil, serviceAccountSpec: Google.VertexAI.GoogleCloudAiplatformV1ServiceAccountSpec? = nil) {
            self.raySpec = raySpec
            self.serviceAccountSpec = serviceAccountSpec
        }
    }
}
