public import IETF_RFC_9110

extension Google.VertexAI {
    @frozen public struct Key: Sendable, Hashable {
        public let value: IETF.RFC.`9110`.Field.Value

        public init(_ text: String) throws(IETF.RFC.`9110`.Field.Error) {
            self.value = try IETF.RFC.`9110`.Field.Value(text)
        }
    }
}
