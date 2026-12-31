public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleVertexAIContracts3.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MemoryBanks: MemoryBanks.Interface, Sendable {
        public protocol Interface {
            var memories: GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories { get }
            var operations: GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations { get }
            func ingestEvents(
                projectId: String,
                locationId: String,
                memoryBankId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request.IngestEventsQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request.IngestEvents
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MemoryBanks: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.IngestEvents: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "memoryBanks"
        HTTP.Segment.Value<String>(ending: ":ingestEvents")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request.IngestEventsQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request.IngestEvents.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MemoryBanks {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct IngestEventsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestEvents: Hashable, Sendable, JSON.Coded {
        public var scope: [String: String]
        @Named("directContentsSource")
        public var directContentsSource: Google.VertexAI.GoogleCloudAiplatformV1IngestionDirectContentsSource?
        @Named("disableMemoryRevisions")
        public var disableMemoryRevisions: Bool?
        @Named("forceFlush")
        public var forceFlush: Bool?
        @Named("generationTriggerConfig")
        public var generationTriggerConfig: Google.VertexAI.GoogleCloudAiplatformV1MemoryGenerationTriggerConfig?
        public var metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]?
        @Named("metadataMergeStrategy")
        public var metadataMergeStrategy: GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request.IngestEvents.MetadataMergeStrategy?
        @Named("revisionExpireTime")
        public var revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("revisionLabels")
        public var revisionLabels: [String: String]?
        @Named("revisionTtl")
        public var revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("streamId")
        public var streamId: String?

        public init(
            scope: [String: String],
            directContentsSource: Google.VertexAI.GoogleCloudAiplatformV1IngestionDirectContentsSource? = nil,
            disableMemoryRevisions: Bool? = nil,
            forceFlush: Bool? = nil,
            generationTriggerConfig: Google.VertexAI.GoogleCloudAiplatformV1MemoryGenerationTriggerConfig? = nil,
            metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]? = nil,
            metadataMergeStrategy: GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request.IngestEvents.MetadataMergeStrategy? = nil,
            revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revisionLabels: [String: String]? = nil,
            revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            streamId: String? = nil
        ) {
            self.scope = scope
            self.directContentsSource = directContentsSource
            self.disableMemoryRevisions = disableMemoryRevisions
            self.forceFlush = forceFlush
            self.generationTriggerConfig = generationTriggerConfig
            self.metadata = metadata
            self.metadataMergeStrategy = metadataMergeStrategy
            self.revisionExpireTime = revisionExpireTime
            self.revisionLabels = revisionLabels
            self.revisionTtl = revisionTtl
            self.streamId = streamId
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request.IngestEvents.MetadataMergeStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METADATA_MERGE_STRATEGY_UNSPECIFIED": .metadataMergeStrategyUnspecified
            case "OVERWRITE": .overwrite
            case "MERGE": .merge
            case "REQUIRE_EXACT_MATCH": .requireExactMatch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metadataMergeStrategyUnspecified: "METADATA_MERGE_STRATEGY_UNSPECIFIED"
        case .overwrite: "OVERWRITE"
        case .merge: "MERGE"
        case .requireExactMatch: "REQUIRE_EXACT_MATCH"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request.IngestEvents {
    public enum MetadataMergeStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metadataMergeStrategyUnspecified
        case overwrite
        case merge
        case requireExactMatch
        case other(String)
    }
}
