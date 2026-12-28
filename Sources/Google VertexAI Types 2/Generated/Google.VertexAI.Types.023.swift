public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleTypeMoney: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String?
        public var nanos: Int32?
        public var units: Coder::Coder.Text<Int64>?

        public init(currencyCode: String? = nil, nanos: Int32? = nil, units: Coder::Coder.Text<Int64>? = nil) {
            self.currencyCode = currencyCode
            self.nanos = nanos
            self.units = units
        }
    }
}
