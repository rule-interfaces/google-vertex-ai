public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SpecialistPools: SpecialistPools.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts8.SpecialistPools.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts8.SpecialistPools: HTTP.Interface {}
