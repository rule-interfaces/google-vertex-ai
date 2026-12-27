public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MemoryBanks: MemoryBanks.Interface, Sendable {
        public protocol Interface {
            var memories: GoogleVertexAIContracts7.MemoryBanks.Memories { get }
            var operations: GoogleVertexAIContracts7.MemoryBanks.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.MemoryBanks: HTTP.Interface {}
