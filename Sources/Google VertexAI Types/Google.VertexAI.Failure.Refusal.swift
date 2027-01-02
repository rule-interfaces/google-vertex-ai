import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Google.VertexAI.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Google.VertexAI.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Google.VertexAI.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Google.VertexAI.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Google.VertexAI.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Content.coder.parse(content.span).error
            } catch {
                do throws(JSON.Error) {
                    explanation = try [Content].coder.parse(content.span).first?.error
                } catch {
                    explanation = nil
                }
            }
        }
        input.content = nil
        return .refused(input.status, explanation)
    }

    public func serialize(_ output: Google.VertexAI.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let explanation) = output else { throw .unprintable }
        buffer.status = status
        guard let explanation else {
            buffer.content = nil
            return
        }
        let text: [Byte]
        do throws(JSON.Error) {
            text = try Content.coder.serialize(Content(error: explanation))
        } catch {
            throw .unprintable
        }
        buffer.content = text
    }
}

extension Google.VertexAI.Failure.Refusal: Swift.Equatable {}
extension Google.VertexAI.Failure.Refusal: Swift.Hashable {}
