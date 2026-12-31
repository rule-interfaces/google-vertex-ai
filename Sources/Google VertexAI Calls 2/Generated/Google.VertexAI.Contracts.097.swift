public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.OnlineEvaluator {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let onlineEvaluatorId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.OnlineEvaluator {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.OnlineEvaluator.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, onlineEvaluatorId: onlineEvaluatorId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Project.Location.OnlineEvaluator.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.onlineEvaluators.operations.cancel(
            projectId: self.projectId,
            locationId: self.locationId,
            onlineEvaluatorId: self.onlineEvaluatorId,
            operationId: self.operationId
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.onlineEvaluators.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            onlineEvaluatorId: self.onlineEvaluatorId,
            operationId: self.operationId,
            GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.onlineEvaluators.operations.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            onlineEvaluatorId: self.onlineEvaluatorId,
            operationId: self.operationId
        )
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.onlineEvaluators.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            onlineEvaluatorId: self.onlineEvaluatorId,
            operationId: self.operationId,
            GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
