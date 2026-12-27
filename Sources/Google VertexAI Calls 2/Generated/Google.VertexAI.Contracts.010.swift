public import Coder
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct Featurestore: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featurestoreId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func featurestore(_ featurestoreId: String) -> Google.VertexAI.Path.Project.Location.Featurestore {
        .init(contract: contract, projectId: projectId, locationId: locationId, featurestoreId: featurestoreId)
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore {
    public func batchReadFeatureValues(
        destination: Google.VertexAI.GoogleCloudAiplatformV1FeatureValueDestination,
        entityTypeSpecs: [Google.VertexAI.GoogleCloudAiplatformV1BatchReadFeatureValuesRequestEntityTypeSpec],
        bigqueryReadInstances: Google.VertexAI.GoogleCloudAiplatformV1BigQuerySource? = nil,
        csvReadInstances: Google.VertexAI.GoogleCloudAiplatformV1CsvSource? = nil,
        passThroughFields: [Google.VertexAI.GoogleCloudAiplatformV1BatchReadFeatureValuesRequestPassThroughField]? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.batchReadFeatureValues(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.BatchReadFeatureValues(
                destination: destination,
                entityTypeSpecs: entityTypeSpecs,
                bigqueryReadInstances: bigqueryReadInstances,
                csvReadInstances: csvReadInstances,
                passThroughFields: passThroughFields,
                startTime: startTime
            )
        )
    }

    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Featurestore {
        try await self.contract.projects.locations.featurestores.get(projectId: self.projectId, locationId: self.locationId, featurestoreId: self.featurestoreId)
    }

    public func update(
        _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.update(projectId: self.projectId, locationId: self.locationId, featurestoreId: self.featurestoreId, query, request)
    }

    public func delete(force: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.featurestores.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.DeleteQuery(force: force)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featurestores.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.featurestores.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.featurestores.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.TestIamPermissionsQuery(permissions: permissions)
        )
    }
}
