import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1DocumentDelta: Hashable, Sendable, JSON.Coded {
        public var data: IETF.RFC.`4648`.Base64.Bytes?
        @Named("mimeType")
        public var mimeType: Google.VertexAI.GenaiVertexV1DocumentDelta.MimeType?
        public var uri: String?

        public init(data: IETF.RFC.`4648`.Base64.Bytes? = nil, mimeType: Google.VertexAI.GenaiVertexV1DocumentDelta.MimeType? = nil, uri: String? = nil) {
            self.data = data
            self.mimeType = mimeType
            self.uri = uri
        }
    }
}

extension Google.VertexAI.GenaiVertexV1DocumentDelta.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "TYPE_PDF": .typePdf
            case "TYPE_CSV": .typeCsv
            case "TYPE_PPTX": .typePptx
            case "TYPE_PPT": .typePpt
            case "TYPE_ODP": .typeOdp
            case "TYPE_DOCX": .typeDocx
            case "TYPE_DOC": .typeDoc
            case "TYPE_DOTX": .typeDotx
            case "TYPE_ODT": .typeOdt
            case "TYPE_XLSX": .typeXlsx
            case "TYPE_XLS": .typeXls
            case "TYPE_ODS": .typeOds
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .typePdf: "TYPE_PDF"
        case .typeCsv: "TYPE_CSV"
        case .typePptx: "TYPE_PPTX"
        case .typePpt: "TYPE_PPT"
        case .typeOdp: "TYPE_ODP"
        case .typeDocx: "TYPE_DOCX"
        case .typeDoc: "TYPE_DOC"
        case .typeDotx: "TYPE_DOTX"
        case .typeOdt: "TYPE_ODT"
        case .typeXlsx: "TYPE_XLSX"
        case .typeXls: "TYPE_XLS"
        case .typeOds: "TYPE_ODS"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1DocumentDelta {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case typePdf
        case typeCsv
        case typePptx
        case typePpt
        case typeOdp
        case typeDocx
        case typeDoc
        case typeDotx
        case typeOdt
        case typeXlsx
        case typeXls
        case typeOds
        case other(String)
    }
}
