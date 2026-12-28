public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelDeploymentMonitoringJobLatestMonitoringPipelineMetadata: Hashable, Sendable, JSON.Coded {
        @Named("runTime")
        public var runTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Google.VertexAI.GoogleRpcStatus?

        public init(runTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, status: Google.VertexAI.GoogleRpcStatus? = nil) {
            self.runTime = runTime
            self.status = status
        }
    }
}
