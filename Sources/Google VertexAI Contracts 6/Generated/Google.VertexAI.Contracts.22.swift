public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts6.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnnotationSpecs: AnnotationSpecs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts6.Datasets.AnnotationSpecs: HTTP.Interface {}
