public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SavedQuery: Hashable, Sendable, JSON.Coded {
        @Named("annotationFilter")
        public var annotationFilter: String?
        @Named("annotationSpecCount")
        public var annotationSpecCount: Int32?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        public var etag: String?
        public var metadata: JSON?
        public var name: String?
        @Named("problemType")
        public var problemType: String?
        @Named("supportAutomlTraining")
        public var supportAutomlTraining: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            annotationFilter: String? = nil,
            annotationSpecCount: Int32? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            problemType: String? = nil,
            supportAutomlTraining: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.annotationFilter = annotationFilter
            self.annotationSpecCount = annotationSpecCount
            self.createTime = createTime
            self.displayName = displayName
            self.etag = etag
            self.metadata = metadata
            self.name = name
            self.problemType = problemType
            self.supportAutomlTraining = supportAutomlTraining
            self.updateTime = updateTime
        }
    }
}
