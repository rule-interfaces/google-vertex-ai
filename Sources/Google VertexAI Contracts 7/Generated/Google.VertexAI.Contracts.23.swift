public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7.MemoryBanks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memories: Memories.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.MemoryBanks.Memories.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.MemoryBanks.Memories: HTTP.Interface {}
