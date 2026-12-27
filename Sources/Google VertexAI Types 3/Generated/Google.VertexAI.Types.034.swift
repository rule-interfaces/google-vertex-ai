public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DeploymentResourcePool: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dedicatedResources")
        public var dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1DedicatedResources?
        @Named("disableContainerLogging")
        public var disableContainerLogging: Bool?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var name: String?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("serviceAccount")
        public var serviceAccount: String?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1DedicatedResources? = nil,
            disableContainerLogging: Bool? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            name: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            serviceAccount: String? = nil
        ) {
            self.createTime = createTime
            self.dedicatedResources = dedicatedResources
            self.disableContainerLogging = disableContainerLogging
            self.encryptionSpec = encryptionSpec
            self.name = name
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.serviceAccount = serviceAccount
        }
    }
}
