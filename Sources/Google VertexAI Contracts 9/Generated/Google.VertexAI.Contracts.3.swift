public import Google_VertexAI_Contracts_1
public import Google_VertexAI_Contracts_2
public import Google_VertexAI_Contracts_3
public import Google_VertexAI_Contracts_4
public import Google_VertexAI_Contracts_5
public import Google_VertexAI_Contracts_6
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var locations: GoogleVertexAIContracts9.Projects.Locations { get }
            var cacheConfig: GoogleVertexAIContracts9.Projects.CacheConfig { get }
        }
    }
}

extension GoogleVertexAIContracts9.Projects: HTTP.Interface {}
