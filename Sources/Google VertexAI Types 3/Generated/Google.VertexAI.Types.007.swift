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
    public struct GoogleCloudAiplatformV1RagFile: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("directUploadSource")
        public var directUploadSource: JSON?
        @Named("displayName")
        public var displayName: String?
        @Named("fileStatus")
        public var fileStatus: Google.VertexAI.GoogleCloudAiplatformV1FileStatus?
        @Named("gcsSource")
        public var gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource?
        @Named("googleDriveSource")
        public var googleDriveSource: Google.VertexAI.GoogleCloudAiplatformV1GoogleDriveSource?
        @Named("jiraSource")
        public var jiraSource: Google.VertexAI.GoogleCloudAiplatformV1JiraSource?
        public var name: String?
        @Named("sharePointSources")
        public var sharePointSources: Google.VertexAI.GoogleCloudAiplatformV1SharePointSources?
        @Named("slackSource")
        public var slackSource: Google.VertexAI.GoogleCloudAiplatformV1SlackSource?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("userMetadata")
        public var userMetadata: String?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            directUploadSource: JSON? = nil,
            displayName: String? = nil,
            fileStatus: Google.VertexAI.GoogleCloudAiplatformV1FileStatus? = nil,
            gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource? = nil,
            googleDriveSource: Google.VertexAI.GoogleCloudAiplatformV1GoogleDriveSource? = nil,
            jiraSource: Google.VertexAI.GoogleCloudAiplatformV1JiraSource? = nil,
            name: String? = nil,
            sharePointSources: Google.VertexAI.GoogleCloudAiplatformV1SharePointSources? = nil,
            slackSource: Google.VertexAI.GoogleCloudAiplatformV1SlackSource? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userMetadata: String? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.directUploadSource = directUploadSource
            self.displayName = displayName
            self.fileStatus = fileStatus
            self.gcsSource = gcsSource
            self.googleDriveSource = googleDriveSource
            self.jiraSource = jiraSource
            self.name = name
            self.sharePointSources = sharePointSources
            self.slackSource = slackSource
            self.updateTime = updateTime
            self.userMetadata = userMetadata
        }
    }
}
