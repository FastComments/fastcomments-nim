# APIQuestionConfig
## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
| **id** | **String** |  | [default to null] |
| **tenantId** | **String** |  | [default to null] |
| **name** | **String** |  | [default to null] |
| **question** | **String** |  | [default to null] |
| **helpText** | **String** |  | [optional] [default to null] |
| **createdAt** | **Date** |  | [optional] [default to null] |
| **createdBy** | **String** |  | [optional] [default to null] |
| **usedCount** | **Double** |  | [optional] [default to null] |
| **lastUsed** | **Date** |  | [optional] [default to null] |
| **type** | **String** | One of nps, slider, star, thumbs, choice, multi, emoji, scale. Answers: nps 0-10, slider min-max, star 1-numStars, thumbs 1 (up) or 0 (down), choice &#x3D; option index, multi &#x3D; option indexes (values), emoji/scale &#x3D; option index + 1. | [default to null] |
| **numStars** | **Double** |  | [optional] [default to null] |
| **min** | **Double** |  | [optional] [default to null] |
| **max** | **Double** |  | [optional] [default to null] |
| **defaultValue** | **Double** |  | [optional] [default to null] |
| **labelNegative** | **String** |  | [optional] [default to null] |
| **labelPositive** | **String** |  | [optional] [default to null] |
| **customOptions** | [**List**](APIQuestionConfigOption.md) | Option labels for choice, multi, emoji and scale questions. | [optional] [default to null] |
| **subQuestionIds** | **List** |  | [optional] [default to null] |
| **alwaysShowSubQuestions** | **Boolean** |  | [optional] [default to null] |
| **subQuestionConditions** | [**List**](SubQuestionCondition.md) | Sub-questions listed here only show when this question&#39;s answer matches. Others always show. | [optional] [default to null] |
| **commentBoxCondition** | [**QuestionCondition**](QuestionCondition.md) | When set, the comment box only shows when this question&#39;s answer matches. | [optional] [default to null] |
| **commentBoxPrompt** | **String** | Placeholder for the comment box when commentBoxCondition reveals it. | [optional] [default to null] |
| **reportingOrder** | **Double** |  | [optional] [default to null] |

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

