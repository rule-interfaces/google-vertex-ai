public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrainingPipelines: TrainingPipelines.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts8.TrainingPipelines.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts8.TrainingPipelines: HTTP.Interface {}
