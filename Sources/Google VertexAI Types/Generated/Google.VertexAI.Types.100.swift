public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelContainerSpec: Hashable, Sendable, JSON.Coded {
        public var args: [String]?
        public var command: [String]?
        @Named("deploymentTimeout")
        public var deploymentTimeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var env: [Google.VertexAI.GoogleCloudAiplatformV1EnvVar]?
        @Named("grpcPorts")
        public var grpcPorts: [Google.VertexAI.GoogleCloudAiplatformV1Port]?
        @Named("healthProbe")
        public var healthProbe: Google.VertexAI.GoogleCloudAiplatformV1Probe?
        @Named("healthRoute")
        public var healthRoute: String?
        @Named("imageUri")
        public var imageUri: String?
        @Named("invokeRoutePrefix")
        public var invokeRoutePrefix: String?
        @Named("livenessProbe")
        public var livenessProbe: Google.VertexAI.GoogleCloudAiplatformV1Probe?
        public var ports: [Google.VertexAI.GoogleCloudAiplatformV1Port]?
        @Named("predictRoute")
        public var predictRoute: String?
        @Named("sharedMemorySizeMb")
        public var sharedMemorySizeMb: Coder::Coder.Text<Int64>?
        @Named("startupProbe")
        public var startupProbe: Google.VertexAI.GoogleCloudAiplatformV1Probe?

        @inline(never)
        public init(
            args: [String]? = nil,
            command: [String]? = nil,
            deploymentTimeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            env: [Google.VertexAI.GoogleCloudAiplatformV1EnvVar]? = nil,
            grpcPorts: [Google.VertexAI.GoogleCloudAiplatformV1Port]? = nil,
            healthProbe: Google.VertexAI.GoogleCloudAiplatformV1Probe? = nil,
            healthRoute: String? = nil,
            imageUri: String? = nil,
            invokeRoutePrefix: String? = nil,
            livenessProbe: Google.VertexAI.GoogleCloudAiplatformV1Probe? = nil,
            ports: [Google.VertexAI.GoogleCloudAiplatformV1Port]? = nil,
            predictRoute: String? = nil,
            sharedMemorySizeMb: Coder::Coder.Text<Int64>? = nil,
            startupProbe: Google.VertexAI.GoogleCloudAiplatformV1Probe? = nil
        ) {
            self.args = args
            self.command = command
            self.deploymentTimeout = deploymentTimeout
            self.env = env
            self.grpcPorts = grpcPorts
            self.healthProbe = healthProbe
            self.healthRoute = healthRoute
            self.imageUri = imageUri
            self.invokeRoutePrefix = invokeRoutePrefix
            self.livenessProbe = livenessProbe
            self.ports = ports
            self.predictRoute = predictRoute
            self.sharedMemorySizeMb = sharedMemorySizeMb
            self.startupProbe = startupProbe
        }
    }
}
