public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Schedule {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let scheduleId: String
    }
}

extension Google.VertexAI.Path.Schedule {
    public var operations: Google.VertexAI.Path.Schedule.Operations { .init(contract: contract, scheduleId: scheduleId) }
}

extension Google.VertexAI.Path.Schedule.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.schedules.operations.list(
            scheduleId: self.scheduleId,
            GoogleVertexAIContracts8.Schedules.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
