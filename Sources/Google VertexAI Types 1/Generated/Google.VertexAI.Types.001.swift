public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ClaudeFile: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var downloadable: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filename: String?
        public var id: String?
        public var mimeType: String?
        public var sizeBytes: Int32?
        public var type: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            downloadable: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filename: String? = nil,
            id: String? = nil,
            mimeType: String? = nil,
            sizeBytes: Int32? = nil,
            type: String? = nil
        ) {
            self.createdAt = createdAt
            self.downloadable = downloadable
            self.expiresAt = expiresAt
            self.filename = filename
            self.id = id
            self.mimeType = mimeType
            self.sizeBytes = sizeBytes
            self.type = type
        }
    }
}
