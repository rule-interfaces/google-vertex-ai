public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServingProfiles: ServingProfiles.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts8.ServingProfiles.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts8.ServingProfiles: HTTP.Interface {}
