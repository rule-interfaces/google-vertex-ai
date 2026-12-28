public import Byte
public import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Stream
public import IETF_RFC_4648
public import JSON

extension Google.VertexAI.Path.Project.Location.Publisher {
    public struct Model: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let publisherId: String
        package let modelId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher {
    public func model(_ modelId: String) -> Google.VertexAI.Path.Project.Location.Publisher.Model {
        .init(contract: contract, projectId: projectId, locationId: locationId, publisherId: publisherId, modelId: modelId)
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher.Model {
    public func batchEmbedContents(
        requests: [Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequest]
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchEmbedContentsResponse {
        try await self.contract.projects.locations.publishers.models.batchEmbedContents(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            modelId: self.modelId,
            GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.BatchEmbedContents(requests: requests)
        )
    }

    public func computeTokens(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
        instances: [JSON]? = nil,
        model: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ComputeTokensResponse {
        try await self.contract.projects.locations.publishers.models.computeTokens(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            modelId: self.modelId,
            GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.ComputeTokens(contents: contents, instances: instances, model: model)
        )
    }

    public func countTokens(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        instances: [JSON]? = nil,
        model: String? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CountTokensResponse {
        try await self.contract.projects.locations.publishers.models.countTokens(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            modelId: self.modelId,
            Self.countTokensRequest(contents: contents, generationConfig: generationConfig, instances: instances, model: model, systemInstruction: systemInstruction, tools: tools)
        )
    }

    @inline(never)
    private static func countTokensRequest(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        instances: [JSON]? = nil,
        model: String? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) -> GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.CountTokens {
        GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.CountTokens(
            contents: contents,
            generationConfig: generationConfig,
            instances: instances,
            model: model,
            systemInstruction: systemInstruction,
            tools: tools
        )
    }

    public func detectContent(content: Google.VertexAI.GoogleCloudAiplatformV1Content) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponse {
        try await self.contract.projects.locations.publishers.models.detectContent(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            modelId: self.modelId,
            GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.DetectContent(content: content)
        )
    }

    public func embedContent(
        autoTruncate: Bool? = nil,
        content: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        embedContentConfig: Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequestEmbedContentConfig? = nil,
        labels: [String: String]? = nil,
        model: String? = nil,
        outputDimensionality: Int32? = nil,
        taskType: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.EmbedContent.TaskType? = nil,
        title: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EmbedContentResponse {
        try await self.contract.projects.locations.publishers.models.embedContent(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            modelId: self.modelId,
            GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.EmbedContent(
                autoTruncate: autoTruncate,
                content: content,
                embedContentConfig: embedContentConfig,
                labels: labels,
                model: model,
                outputDimensionality: outputDimensionality,
                taskType: taskType,
                title: title
            )
        )
    }

    public func fetchPredictOperation(operationName: String) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.publishers.models.fetchPredictOperation(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            modelId: self.modelId,
            GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.FetchPredictOperation(operationName: operationName)
        )
    }

    public func generateContent(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
        cachedContent: String? = nil,
        continuationToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        labels: [String: String]? = nil,
        modelArmorConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelArmorConfig? = nil,
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentRequestOutputConfig? = nil,
        safetySettings: [Google.VertexAI.GoogleCloudAiplatformV1SafetySetting]? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse {
        try await self.contract.projects.locations.publishers.models.generateContent(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            modelId: self.modelId,
            Self.generateContentRequest(
                contents: contents,
                cachedContent: cachedContent,
                continuationToken: continuationToken,
                generationConfig: generationConfig,
                labels: labels,
                modelArmorConfig: modelArmorConfig,
                outputConfig: outputConfig,
                safetySettings: safetySettings,
                systemInstruction: systemInstruction,
                toolConfig: toolConfig,
                tools: tools
            )
        )
    }

    @inline(never)
    private static func generateContentRequest(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
        cachedContent: String? = nil,
        continuationToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        labels: [String: String]? = nil,
        modelArmorConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelArmorConfig? = nil,
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentRequestOutputConfig? = nil,
        safetySettings: [Google.VertexAI.GoogleCloudAiplatformV1SafetySetting]? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) -> GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.GenerateContent {
        GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.GenerateContent(
            contents: contents,
            cachedContent: cachedContent,
            continuationToken: continuationToken,
            generationConfig: generationConfig,
            labels: labels,
            modelArmorConfig: modelArmorConfig,
            outputConfig: outputConfig,
            safetySettings: safetySettings,
            systemInstruction: systemInstruction,
            toolConfig: toolConfig,
            tools: tools
        )
    }

    public func predict(instances: [JSON], labels: [String: String]? = nil, parameters: JSON? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PredictResponse {
        try await self.contract.projects.locations.publishers.models.predict(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            modelId: self.modelId,
            GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.Predict(instances: instances, labels: labels, parameters: parameters)
        )
    }

    public func predictLongRunning(instances: [JSON], labels: [String: String]? = nil, parameters: JSON? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.publishers.models.predictLongRunning(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            modelId: self.modelId,
            GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.PredictLongRunning(instances: instances, labels: labels, parameters: parameters)
        )
    }

    public func rawPredict(_ request: HTTP.Body.Media) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.publishers.models.rawPredict(projectId: self.projectId, locationId: self.locationId, publisherId: self.publisherId, modelId: self.modelId, request)
    }

    public func serverStreamingPredict(
        inputs: [Google.VertexAI.GoogleCloudAiplatformV1Tensor]? = nil,
        parameters: Google.VertexAI.GoogleCloudAiplatformV1Tensor? = nil
    ) async throws(Google.VertexAI.Failure) -> [Google.VertexAI.GoogleCloudAiplatformV1StreamingPredictResponse] {
        try await self.contract.projects.locations.publishers.models.serverStreamingPredict(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            modelId: self.modelId,
            GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.ServerStreamingPredict(inputs: inputs, parameters: parameters)
        )
    }

    public func streamGenerateContent(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
        cachedContent: String? = nil,
        continuationToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        labels: [String: String]? = nil,
        modelArmorConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelArmorConfig? = nil,
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentRequestOutputConfig? = nil,
        safetySettings: [Google.VertexAI.GoogleCloudAiplatformV1SafetySetting]? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) async throws(Google.VertexAI.Failure) -> HTTP.Stream<Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse, Google.VertexAI.Failure> {
        try await self.contract.projects.locations.publishers.models.streamGenerateContent(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            modelId: self.modelId,
            Self.streamGenerateContentRequest(
                contents: contents,
                cachedContent: cachedContent,
                continuationToken: continuationToken,
                generationConfig: generationConfig,
                labels: labels,
                modelArmorConfig: modelArmorConfig,
                outputConfig: outputConfig,
                safetySettings: safetySettings,
                systemInstruction: systemInstruction,
                toolConfig: toolConfig,
                tools: tools
            )
        )
    }

    @inline(never)
    private static func streamGenerateContentRequest(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
        cachedContent: String? = nil,
        continuationToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        labels: [String: String]? = nil,
        modelArmorConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelArmorConfig? = nil,
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentRequestOutputConfig? = nil,
        safetySettings: [Google.VertexAI.GoogleCloudAiplatformV1SafetySetting]? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) -> GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.StreamGenerateContent {
        GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.StreamGenerateContent(
            contents: contents,
            cachedContent: cachedContent,
            continuationToken: continuationToken,
            generationConfig: generationConfig,
            labels: labels,
            modelArmorConfig: modelArmorConfig,
            outputConfig: outputConfig,
            safetySettings: safetySettings,
            systemInstruction: systemInstruction,
            toolConfig: toolConfig,
            tools: tools
        )
    }

    public func streamRawPredict(_ request: HTTP.Body.Media) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.publishers.models.streamRawPredict(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            modelId: self.modelId,
            request
        )
    }
}
