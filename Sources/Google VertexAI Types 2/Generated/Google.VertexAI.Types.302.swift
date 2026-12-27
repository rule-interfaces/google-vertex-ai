import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SharePointSourcesSharePointSource: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String?
        @Named("clientSecret")
        public var clientSecret: Google.VertexAI.GoogleCloudAiplatformV1ApiAuthApiKeyConfig?
        @Named("driveId")
        public var driveId: String?
        @Named("driveName")
        public var driveName: String?
        @Named("fileId")
        public var fileId: String?
        @Named("sharepointFolderId")
        public var sharepointFolderId: String?
        @Named("sharepointFolderPath")
        public var sharepointFolderPath: String?
        @Named("sharepointSiteName")
        public var sharepointSiteName: String?
        @Named("tenantId")
        public var tenantId: String?

        public init(
            clientId: String? = nil,
            clientSecret: Google.VertexAI.GoogleCloudAiplatformV1ApiAuthApiKeyConfig? = nil,
            driveId: String? = nil,
            driveName: String? = nil,
            fileId: String? = nil,
            sharepointFolderId: String? = nil,
            sharepointFolderPath: String? = nil,
            sharepointSiteName: String? = nil,
            tenantId: String? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.driveId = driveId
            self.driveName = driveName
            self.fileId = fileId
            self.sharepointFolderId = sharepointFolderId
            self.sharepointFolderPath = sharepointFolderPath
            self.sharepointSiteName = sharepointSiteName
            self.tenantId = tenantId
        }
    }
}
