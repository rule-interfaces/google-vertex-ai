public import IETF_RFC_3986

extension Google.VertexAI {
    public static func origin(location: String) -> IETF.RFC.`3986`.URI? {
        guard !location.isEmpty,
            location.utf8.allSatisfy({ byte in
                (UInt8(ascii: "a")...UInt8(ascii: "z")).contains(byte)
                    || (UInt8(ascii: "0")...UInt8(ascii: "9")).contains(byte)
                    || byte == UInt8(ascii: "-")
            })
        else { return nil }
        let host =
            switch location {
            case "global": "aiplatform.googleapis.com"
            case "us", "eu": "aiplatform.\(location).rep.googleapis.com"
            default: "\(location)-aiplatform.googleapis.com"
            }
        return IETF.RFC.`3986`.URI(unchecked: "https://\(host)")
    }
}
