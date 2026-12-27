import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ImportRagFilesConfig: Hashable, Sendable, JSON.Coded {
        @Named("gcsSource")
        public var gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource?
        @Named("googleDriveSource")
        public var googleDriveSource: Google.VertexAI.GoogleCloudAiplatformV1GoogleDriveSource?
        @Named("importResultBigquerySink")
        public var importResultBigquerySink: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination?
        @Named("importResultGcsSink")
        public var importResultGcsSink: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination?
        @Named("jiraSource")
        public var jiraSource: Google.VertexAI.GoogleCloudAiplatformV1JiraSource?
        @Named("maxEmbeddingRequestsPerMin")
        public var maxEmbeddingRequestsPerMin: Int32?
        @Named("partialFailureBigquerySink")
        public var partialFailureBigquerySink: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination?
        @Named("partialFailureGcsSink")
        public var partialFailureGcsSink: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination?
        @Named("ragFileParsingConfig")
        public var ragFileParsingConfig: Google.VertexAI.GoogleCloudAiplatformV1RagFileParsingConfig?
        @Named("ragFileTransformationConfig")
        public var ragFileTransformationConfig: Google.VertexAI.GoogleCloudAiplatformV1RagFileTransformationConfig?
        @Named("rebuildAnnIndex")
        public var rebuildAnnIndex: Bool?
        @Named("sharePointSources")
        public var sharePointSources: Google.VertexAI.GoogleCloudAiplatformV1SharePointSources?
        @Named("slackSource")
        public var slackSource: Google.VertexAI.GoogleCloudAiplatformV1SlackSource?

        public init(
            gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource? = nil,
            googleDriveSource: Google.VertexAI.GoogleCloudAiplatformV1GoogleDriveSource? = nil,
            importResultBigquerySink: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination? = nil,
            importResultGcsSink: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
            jiraSource: Google.VertexAI.GoogleCloudAiplatformV1JiraSource? = nil,
            maxEmbeddingRequestsPerMin: Int32? = nil,
            partialFailureBigquerySink: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination? = nil,
            partialFailureGcsSink: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
            ragFileParsingConfig: Google.VertexAI.GoogleCloudAiplatformV1RagFileParsingConfig? = nil,
            ragFileTransformationConfig: Google.VertexAI.GoogleCloudAiplatformV1RagFileTransformationConfig? = nil,
            rebuildAnnIndex: Bool? = nil,
            sharePointSources: Google.VertexAI.GoogleCloudAiplatformV1SharePointSources? = nil,
            slackSource: Google.VertexAI.GoogleCloudAiplatformV1SlackSource? = nil
        ) {
            self.gcsSource = gcsSource
            self.googleDriveSource = googleDriveSource
            self.importResultBigquerySink = importResultBigquerySink
            self.importResultGcsSink = importResultGcsSink
            self.jiraSource = jiraSource
            self.maxEmbeddingRequestsPerMin = maxEmbeddingRequestsPerMin
            self.partialFailureBigquerySink = partialFailureBigquerySink
            self.partialFailureGcsSink = partialFailureGcsSink
            self.ragFileParsingConfig = ragFileParsingConfig
            self.ragFileTransformationConfig = ragFileTransformationConfig
            self.rebuildAnnIndex = rebuildAnnIndex
            self.sharePointSources = sharePointSources
            self.slackSource = slackSource
        }
    }
}
