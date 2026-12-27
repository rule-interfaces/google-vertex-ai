public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func media(
                projectId: String,
                locationId: String,
                publisherId: String,
                fileId: String,
                _ headers: GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download.Request.MediaHeaders
            ) async throws(Google.VertexAI.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]>
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download.Media: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "files"
        \.fileId
        "content"
        HTTP.Query.Pair("alt", "media")
        HTTP.Header.record(GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download.Request.MediaHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Octets>, Google.VertexAI.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Octets()), or: Google.VertexAI.Failure.refusal)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download.Request {
    public struct MediaHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download.Request.MediaHeaders {
    public static var names: [String] { ["Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(range: values.range)
    }

    public var values: Values { .init(range: range) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download.Request.MediaHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Range")
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}
