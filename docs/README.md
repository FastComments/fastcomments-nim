# Documentation for fastcomments

<a name="documentation-for-api-endpoints"></a>
## Documentation for API Endpoints

All URIs are relative to *https://fastcomments.com*

| Class | Method | HTTP request | Description |
|------------ | ------------- | ------------- | -------------|
| *DefaultApi* | [**addDomainConfig**](Apis/DefaultApi.md#addDomainConfig) | **POST** /api/v1/domain-configs |  |
*DefaultApi* | [**addHashTag**](Apis/DefaultApi.md#addHashTag) | **POST** /api/v1/hash-tags |  |
*DefaultApi* | [**addHashTagsBulk**](Apis/DefaultApi.md#addHashTagsBulk) | **POST** /api/v1/hash-tags/bulk |  |
*DefaultApi* | [**addPage**](Apis/DefaultApi.md#addPage) | **POST** /api/v1/pages |  |
*DefaultApi* | [**addSSOUser**](Apis/DefaultApi.md#addSSOUser) | **POST** /api/v1/sso-users |  |
*DefaultApi* | [**aggregate**](Apis/DefaultApi.md#aggregate) | **POST** /api/v1/aggregate | Aggregates documents by grouping them (if groupBy is provided) and applying multiple operations. Different operations (e.g. sum, countDistinct, avg, etc.) are supported. |
*DefaultApi* | [**aggregateQuestionResults**](Apis/DefaultApi.md#aggregateQuestionResults) | **GET** /api/v1/question-results-aggregation |  |
*DefaultApi* | [**blockUserFromComment**](Apis/DefaultApi.md#blockUserFromComment) | **POST** /api/v1/comments/{id}/block |  |
*DefaultApi* | [**bulkAggregateQuestionResults**](Apis/DefaultApi.md#bulkAggregateQuestionResults) | **POST** /api/v1/question-results-aggregation/bulk |  |
*DefaultApi* | [**changeTicketState**](Apis/DefaultApi.md#changeTicketState) | **PATCH** /api/v1/tickets/{id}/state |  |
*DefaultApi* | [**combineCommentsWithQuestionResults**](Apis/DefaultApi.md#combineCommentsWithQuestionResults) | **GET** /api/v1/question-results-aggregation/combine/comments |  |
*DefaultApi* | [**createAgentTenant**](Apis/DefaultApi.md#createAgentTenant) | **POST** /api/v1/agent-tenants | Creates a new trial account for an AI agent without a human signup. No API key is needed to call this.  The response contains the tenant id, an API key that works immediately against the REST API and the MCP server, and a claim URL. Give the claim URL to the human you are working for: opening it while logged in to FastComments attaches the account to them. Unclaimed accounts, and their keys, are deleted 72 hours after creation. Until claimed, the account has the standard trial limits. |
*DefaultApi* | [**createEmailTemplate**](Apis/DefaultApi.md#createEmailTemplate) | **POST** /api/v1/email-templates |  |
*DefaultApi* | [**createFeedPost**](Apis/DefaultApi.md#createFeedPost) | **POST** /api/v1/feed-posts |  |
*DefaultApi* | [**createModerator**](Apis/DefaultApi.md#createModerator) | **POST** /api/v1/moderators |  |
*DefaultApi* | [**createPollVote**](Apis/DefaultApi.md#createPollVote) | **POST** /api/v1/poll-votes | Record a vote on a poll, or move an existing one to a different option. A voter has at most one vote per poll, so calling this again for the same voter moves their vote rather than adding one.  This obeys the site's poll settings: if voting is set to logged-in users only, a vote with just an anonUserId is rejected, and anonymous votes are rate limited per IP per poll. |
*DefaultApi* | [**createQuestionConfig**](Apis/DefaultApi.md#createQuestionConfig) | **POST** /api/v1/question-configs |  |
*DefaultApi* | [**createQuestionResult**](Apis/DefaultApi.md#createQuestionResult) | **POST** /api/v1/question-results |  |
*DefaultApi* | [**createSubscription**](Apis/DefaultApi.md#createSubscription) | **POST** /api/v1/subscriptions |  |
*DefaultApi* | [**createTenant**](Apis/DefaultApi.md#createTenant) | **POST** /api/v1/tenants |  |
*DefaultApi* | [**createTenantPackage**](Apis/DefaultApi.md#createTenantPackage) | **POST** /api/v1/tenant-packages |  |
*DefaultApi* | [**createTenantUser**](Apis/DefaultApi.md#createTenantUser) | **POST** /api/v1/tenant-users |  |
*DefaultApi* | [**createTicket**](Apis/DefaultApi.md#createTicket) | **POST** /api/v1/tickets |  |
*DefaultApi* | [**createUserBadge**](Apis/DefaultApi.md#createUserBadge) | **POST** /api/v1/user-badges |  |
*DefaultApi* | [**createVote**](Apis/DefaultApi.md#createVote) | **POST** /api/v1/votes |  |
*DefaultApi* | [**createWebhook**](Apis/DefaultApi.md#createWebhook) | **POST** /api/v1/webhooks | Subscribes a URL to a comment event (REST hook subscribe). Subscribing the same URL to the same event and domain again returns the existing subscription. Deliveries are HMAC signed, see the webhooks guide; the legacy `token` header is never sent to API subscriptions. |
*DefaultApi* | [**deleteComment**](Apis/DefaultApi.md#deleteComment) | **DELETE** /api/v1/comments/{id} |  |
*DefaultApi* | [**deleteDomainConfig**](Apis/DefaultApi.md#deleteDomainConfig) | **DELETE** /api/v1/domain-configs/{domain} |  |
*DefaultApi* | [**deleteEmailTemplate**](Apis/DefaultApi.md#deleteEmailTemplate) | **DELETE** /api/v1/email-templates/{id} |  |
*DefaultApi* | [**deleteEmailTemplateRenderError**](Apis/DefaultApi.md#deleteEmailTemplateRenderError) | **DELETE** /api/v1/email-templates/{id}/render-errors/{errorId} |  |
*DefaultApi* | [**deleteHashTag**](Apis/DefaultApi.md#deleteHashTag) | **DELETE** /api/v1/hash-tags/{tag} |  |
*DefaultApi* | [**deleteModerator**](Apis/DefaultApi.md#deleteModerator) | **DELETE** /api/v1/moderators/{id} |  |
*DefaultApi* | [**deleteNotificationCount**](Apis/DefaultApi.md#deleteNotificationCount) | **DELETE** /api/v1/notification-count/{id} |  |
*DefaultApi* | [**deletePage**](Apis/DefaultApi.md#deletePage) | **DELETE** /api/v1/pages/{id} |  |
*DefaultApi* | [**deletePendingWebhookEvent**](Apis/DefaultApi.md#deletePendingWebhookEvent) | **DELETE** /api/v1/pending-webhook-events/{id} |  |
*DefaultApi* | [**deletePoll**](Apis/DefaultApi.md#deletePoll) | **DELETE** /api/v1/polls/{commentId} | Remove a poll from its comment, along with every vote cast on it. The comment itself is left alone. |
*DefaultApi* | [**deletePollVote**](Apis/DefaultApi.md#deletePollVote) | **DELETE** /api/v1/poll-votes/{id} | Retract a vote. The option it was cast on gives its tally back. |
*DefaultApi* | [**deleteQuestionConfig**](Apis/DefaultApi.md#deleteQuestionConfig) | **DELETE** /api/v1/question-configs/{id} |  |
*DefaultApi* | [**deleteQuestionResult**](Apis/DefaultApi.md#deleteQuestionResult) | **DELETE** /api/v1/question-results/{id} |  |
*DefaultApi* | [**deleteSSOUser**](Apis/DefaultApi.md#deleteSSOUser) | **DELETE** /api/v1/sso-users/{id} |  |
*DefaultApi* | [**deleteSubscription**](Apis/DefaultApi.md#deleteSubscription) | **DELETE** /api/v1/subscriptions/{id} |  |
*DefaultApi* | [**deleteTenant**](Apis/DefaultApi.md#deleteTenant) | **DELETE** /api/v1/tenants/{id} |  |
*DefaultApi* | [**deleteTenantPackage**](Apis/DefaultApi.md#deleteTenantPackage) | **DELETE** /api/v1/tenant-packages/{id} |  |
*DefaultApi* | [**deleteTenantUser**](Apis/DefaultApi.md#deleteTenantUser) | **DELETE** /api/v1/tenant-users/{id} |  |
*DefaultApi* | [**deleteUserBadge**](Apis/DefaultApi.md#deleteUserBadge) | **DELETE** /api/v1/user-badges/{id} |  |
*DefaultApi* | [**deleteVote**](Apis/DefaultApi.md#deleteVote) | **DELETE** /api/v1/votes/{id} |  |
*DefaultApi* | [**deleteWebhook**](Apis/DefaultApi.md#deleteWebhook) | **DELETE** /api/v1/webhooks/{id} | Unsubscribes (REST hook unsubscribe). Only subscriptions created through this API can be deleted here; dashboard-managed webhooks are edited in the dashboard. |
*DefaultApi* | [**flagComment**](Apis/DefaultApi.md#flagComment) | **POST** /api/v1/comments/{id}/flag |  |
*DefaultApi* | [**getAuditLogs**](Apis/DefaultApi.md#getAuditLogs) | **GET** /api/v1/audit-logs |  |
*DefaultApi* | [**getBatchJob**](Apis/DefaultApi.md#getBatchJob) | **GET** /api/v1/batch-jobs/{id} | Status, progress and, once done, the result of one batch job. |
*DefaultApi* | [**getBatchJobs**](Apis/DefaultApi.md#getBatchJobs) | **GET** /api/v1/batch-jobs | The tenant's batch jobs (imports, exports, page migrations...), newest first. |
*DefaultApi* | [**getCachedNotificationCount**](Apis/DefaultApi.md#getCachedNotificationCount) | **GET** /api/v1/notification-count/{id} |  |
*DefaultApi* | [**getComment**](Apis/DefaultApi.md#getComment) | **GET** /api/v1/comments/{id} |  |
*DefaultApi* | [**getComments**](Apis/DefaultApi.md#getComments) | **GET** /api/v1/comments |  |
*DefaultApi* | [**getDomainConfig**](Apis/DefaultApi.md#getDomainConfig) | **GET** /api/v1/domain-configs/{domain} |  |
*DefaultApi* | [**getDomainConfigs**](Apis/DefaultApi.md#getDomainConfigs) | **GET** /api/v1/domain-configs |  |
*DefaultApi* | [**getEmailTemplate**](Apis/DefaultApi.md#getEmailTemplate) | **GET** /api/v1/email-templates/{id} |  |
*DefaultApi* | [**getEmailTemplateDefinitions**](Apis/DefaultApi.md#getEmailTemplateDefinitions) | **GET** /api/v1/email-templates/definitions |  |
*DefaultApi* | [**getEmailTemplateRenderErrors**](Apis/DefaultApi.md#getEmailTemplateRenderErrors) | **GET** /api/v1/email-templates/{id}/render-errors |  |
*DefaultApi* | [**getEmailTemplates**](Apis/DefaultApi.md#getEmailTemplates) | **GET** /api/v1/email-templates |  |
*DefaultApi* | [**getFeedPosts**](Apis/DefaultApi.md#getFeedPosts) | **GET** /api/v1/feed-posts |  req tenantId afterId |
*DefaultApi* | [**getHashTags**](Apis/DefaultApi.md#getHashTags) | **GET** /api/v1/hash-tags |  |
*DefaultApi* | [**getMe**](Apis/DefaultApi.md#getMe) | **GET** /api/v1/me | Identifies the credential in use: the tenant it belongs to and, for OAuth tokens, the user who authorized it. Integrations use this to test a connection and label it. |
*DefaultApi* | [**getModerator**](Apis/DefaultApi.md#getModerator) | **GET** /api/v1/moderators/{id} |  |
*DefaultApi* | [**getModerators**](Apis/DefaultApi.md#getModerators) | **GET** /api/v1/moderators |  |
*DefaultApi* | [**getNotificationCount**](Apis/DefaultApi.md#getNotificationCount) | **GET** /api/v1/notifications/count |  |
*DefaultApi* | [**getNotifications**](Apis/DefaultApi.md#getNotifications) | **GET** /api/v1/notifications |  |
*DefaultApi* | [**getPageByURLId**](Apis/DefaultApi.md#getPageByURLId) | **GET** /api/v1/pages/by-url-id |  |
*DefaultApi* | [**getPageLikes**](Apis/DefaultApi.md#getPageLikes) | **GET** /api/v1/pages/likes | Like count for a page, optionally with the users who liked it. |
*DefaultApi* | [**getPageReacts**](Apis/DefaultApi.md#getPageReacts) | **GET** /api/v1/pages/reacts | Custom react counts for a page, optionally with the users who reacted. |
*DefaultApi* | [**getPages**](Apis/DefaultApi.md#getPages) | **GET** /api/v1/pages |  |
*DefaultApi* | [**getPendingWebhookEventCount**](Apis/DefaultApi.md#getPendingWebhookEventCount) | **GET** /api/v1/pending-webhook-events/count |  |
*DefaultApi* | [**getPendingWebhookEvents**](Apis/DefaultApi.md#getPendingWebhookEvents) | **GET** /api/v1/pending-webhook-events |  |
*DefaultApi* | [**getPoll**](Apis/DefaultApi.md#getPoll) | **GET** /api/v1/polls/{commentId} |  |
*DefaultApi* | [**getPollVote**](Apis/DefaultApi.md#getPollVote) | **GET** /api/v1/poll-votes/{id} |  |
*DefaultApi* | [**getPollVotes**](Apis/DefaultApi.md#getPollVotes) | **GET** /api/v1/poll-votes | The individual votes behind one poll's tallies, oldest first.  A poll belongs to a comment, so votes are always read one poll at a time - commentId is required. That keeps every query on the indexes the collection already has.  Obeys the poll's privacy: an anonymous poll's votes cannot be read (poll-anonymous), here or by id. |
*DefaultApi* | [**getQuestionConfig**](Apis/DefaultApi.md#getQuestionConfig) | **GET** /api/v1/question-configs/{id} |  |
*DefaultApi* | [**getQuestionConfigs**](Apis/DefaultApi.md#getQuestionConfigs) | **GET** /api/v1/question-configs |  |
*DefaultApi* | [**getQuestionResult**](Apis/DefaultApi.md#getQuestionResult) | **GET** /api/v1/question-results/{id} |  |
*DefaultApi* | [**getQuestionResults**](Apis/DefaultApi.md#getQuestionResults) | **GET** /api/v1/question-results |  |
*DefaultApi* | [**getSSOUserByEmail**](Apis/DefaultApi.md#getSSOUserByEmail) | **GET** /api/v1/sso-users/by-email/{email} |  |
*DefaultApi* | [**getSSOUserById**](Apis/DefaultApi.md#getSSOUserById) | **GET** /api/v1/sso-users/by-id/{id} |  |
*DefaultApi* | [**getSSOUsers**](Apis/DefaultApi.md#getSSOUsers) | **GET** /api/v1/sso-users |  |
*DefaultApi* | [**getSubscriptions**](Apis/DefaultApi.md#getSubscriptions) | **GET** /api/v1/subscriptions |  |
*DefaultApi* | [**getTenant**](Apis/DefaultApi.md#getTenant) | **GET** /api/v1/tenants/{id} |  |
*DefaultApi* | [**getTenantDailyUsages**](Apis/DefaultApi.md#getTenantDailyUsages) | **GET** /api/v1/tenant-daily-usage |  |
*DefaultApi* | [**getTenantPackage**](Apis/DefaultApi.md#getTenantPackage) | **GET** /api/v1/tenant-packages/{id} |  |
*DefaultApi* | [**getTenantPackages**](Apis/DefaultApi.md#getTenantPackages) | **GET** /api/v1/tenant-packages |  |
*DefaultApi* | [**getTenantUser**](Apis/DefaultApi.md#getTenantUser) | **GET** /api/v1/tenant-users/{id} |  |
*DefaultApi* | [**getTenantUsers**](Apis/DefaultApi.md#getTenantUsers) | **GET** /api/v1/tenant-users |  |
*DefaultApi* | [**getTenants**](Apis/DefaultApi.md#getTenants) | **GET** /api/v1/tenants |  |
*DefaultApi* | [**getTicket**](Apis/DefaultApi.md#getTicket) | **GET** /api/v1/tickets/{id} |  |
*DefaultApi* | [**getTickets**](Apis/DefaultApi.md#getTickets) | **GET** /api/v1/tickets |  |
*DefaultApi* | [**getUser**](Apis/DefaultApi.md#getUser) | **GET** /api/v1/users/{id} |  |
*DefaultApi* | [**getUserBadge**](Apis/DefaultApi.md#getUserBadge) | **GET** /api/v1/user-badges/{id} |  |
*DefaultApi* | [**getUserBadgeProgressById**](Apis/DefaultApi.md#getUserBadgeProgressById) | **GET** /api/v1/user-badge-progress/{id} |  |
*DefaultApi* | [**getUserBadgeProgressByUserId**](Apis/DefaultApi.md#getUserBadgeProgressByUserId) | **GET** /api/v1/user-badge-progress/user/{userId} |  |
*DefaultApi* | [**getUserBadgeProgressList**](Apis/DefaultApi.md#getUserBadgeProgressList) | **GET** /api/v1/user-badge-progress |  |
*DefaultApi* | [**getUserBadges**](Apis/DefaultApi.md#getUserBadges) | **GET** /api/v1/user-badges |  |
*DefaultApi* | [**getVotes**](Apis/DefaultApi.md#getVotes) | **GET** /api/v1/votes |  |
*DefaultApi* | [**getVotesForUser**](Apis/DefaultApi.md#getVotesForUser) | **GET** /api/v1/votes/for-user |  |
*DefaultApi* | [**getWebhookSamplePayloads**](Apis/DefaultApi.md#getWebhookSamplePayloads) | **GET** /api/v1/webhooks/sample-payloads | Recent comments in exactly the shape webhook deliveries use, for building integrations (for example Zapier sample data). Every event delivers the same comment object, so `event` only has to be valid. |
*DefaultApi* | [**getWebhooks**](Apis/DefaultApi.md#getWebhooks) | **GET** /api/v1/webhooks | Lists the webhooks configured for the tenant, both dashboard-managed rows and API subscriptions. |
*DefaultApi* | [**migratePages**](Apis/DefaultApi.md#migratePages) | **POST** /api/v1/pages/migrations | Queues a batch job that moves comments, pages and related records from one urlId or domain to another. \"urlId\" migrations only match the exact urlId. \"domain\" migrations find/replace the value inside every urlId and url. Poll GET /api/v1/batch-jobs/{batchJobId}: once it is done it carries per-migration results and an undoId. |
*DefaultApi* | [**patchDomainConfig**](Apis/DefaultApi.md#patchDomainConfig) | **PATCH** /api/v1/domain-configs/{domainToUpdate} |  |
*DefaultApi* | [**patchHashTag**](Apis/DefaultApi.md#patchHashTag) | **PATCH** /api/v1/hash-tags/{tag} |  |
*DefaultApi* | [**patchPage**](Apis/DefaultApi.md#patchPage) | **PATCH** /api/v1/pages/{id} |  |
*DefaultApi* | [**patchPoll**](Apis/DefaultApi.md#patchPoll) | **PATCH** /api/v1/polls/{commentId} | Edit a poll in place, keeping its tallies: change the question, relabel an option, close or reopen it, or change who may see the voters. Options are addressed by id - to add, remove or reorder them, PUT the full list. |
*DefaultApi* | [**patchSSOUser**](Apis/DefaultApi.md#patchSSOUser) | **PATCH** /api/v1/sso-users/{id} |  |
*DefaultApi* | [**putDomainConfig**](Apis/DefaultApi.md#putDomainConfig) | **PUT** /api/v1/domain-configs/{domainToUpdate} |  |
*DefaultApi* | [**putPoll**](Apis/DefaultApi.md#putPoll) | **PUT** /api/v1/polls/{commentId} | Attach a poll to a comment, or set the full state of the poll it already has.  Options are matched by id: an option sent with the id of an existing option keeps its votes (and takes the new label and position), an option sent without an id is added, and existing options left out of the list are removed along with the votes cast on them.  Keeping no existing option ids on a poll that has votes deletes all of them, so that needs replaceVotes=true. |
*DefaultApi* | [**putSSOUser**](Apis/DefaultApi.md#putSSOUser) | **PUT** /api/v1/sso-users/{id} |  |
*DefaultApi* | [**renderEmailTemplate**](Apis/DefaultApi.md#renderEmailTemplate) | **POST** /api/v1/email-templates/render |  |
*DefaultApi* | [**replaceTenantPackage**](Apis/DefaultApi.md#replaceTenantPackage) | **PUT** /api/v1/tenant-packages/{id} |  |
*DefaultApi* | [**replaceTenantUser**](Apis/DefaultApi.md#replaceTenantUser) | **PUT** /api/v1/tenant-users/{id} |  |
*DefaultApi* | [**saveComment**](Apis/DefaultApi.md#saveComment) | **POST** /api/v1/comments |  |
*DefaultApi* | [**saveCommentsBulk**](Apis/DefaultApi.md#saveCommentsBulk) | **POST** /api/v1/comments/bulk |  |
*DefaultApi* | [**sendInvite**](Apis/DefaultApi.md#sendInvite) | **POST** /api/v1/moderators/{id}/send-invite |  |
*DefaultApi* | [**sendLoginLink**](Apis/DefaultApi.md#sendLoginLink) | **POST** /api/v1/tenant-users/{id}/send-login-link |  |
*DefaultApi* | [**unBlockUserFromComment**](Apis/DefaultApi.md#unBlockUserFromComment) | **POST** /api/v1/comments/{id}/un-block |  |
*DefaultApi* | [**unFlagComment**](Apis/DefaultApi.md#unFlagComment) | **POST** /api/v1/comments/{id}/un-flag |  |
*DefaultApi* | [**undoPageMigrations**](Apis/DefaultApi.md#undoPageMigrations) | **POST** /api/v1/pages/migrations/{undoId}/undo | Queues a batch job that reverses every migration from one migrate-pages job, newest first. Available for 90 days. Records changed since the migration are left alone, so a later edit is never overwritten. Poll GET /api/v1/batch-jobs/{batchJobId} for the restored/skipped counts. |
*DefaultApi* | [**updateComment**](Apis/DefaultApi.md#updateComment) | **PATCH** /api/v1/comments/{id} |  |
*DefaultApi* | [**updateEmailTemplate**](Apis/DefaultApi.md#updateEmailTemplate) | **PATCH** /api/v1/email-templates/{id} |  |
*DefaultApi* | [**updateFeedPost**](Apis/DefaultApi.md#updateFeedPost) | **PATCH** /api/v1/feed-posts/{id} |  |
*DefaultApi* | [**updateModerator**](Apis/DefaultApi.md#updateModerator) | **PATCH** /api/v1/moderators/{id} |  |
*DefaultApi* | [**updateNotification**](Apis/DefaultApi.md#updateNotification) | **PATCH** /api/v1/notifications/{id} |  |
*DefaultApi* | [**updateQuestionConfig**](Apis/DefaultApi.md#updateQuestionConfig) | **PATCH** /api/v1/question-configs/{id} |  |
*DefaultApi* | [**updateQuestionResult**](Apis/DefaultApi.md#updateQuestionResult) | **PATCH** /api/v1/question-results/{id} |  |
*DefaultApi* | [**updateSubscription**](Apis/DefaultApi.md#updateSubscription) | **PATCH** /api/v1/subscriptions/{id} |  |
*DefaultApi* | [**updateTenant**](Apis/DefaultApi.md#updateTenant) | **PATCH** /api/v1/tenants/{id} |  |
*DefaultApi* | [**updateTenantPackage**](Apis/DefaultApi.md#updateTenantPackage) | **PATCH** /api/v1/tenant-packages/{id} |  |
*DefaultApi* | [**updateTenantUser**](Apis/DefaultApi.md#updateTenantUser) | **PATCH** /api/v1/tenant-users/{id} |  |
*DefaultApi* | [**updateUserBadge**](Apis/DefaultApi.md#updateUserBadge) | **PUT** /api/v1/user-badges/{id} |  |
| *ModerationApi* | [**deleteModerationVote**](Apis/ModerationApi.md#deleteModerationVote) | **DELETE** /auth/my-account/moderate-comments/mod_api/vote/{commentId}/{voteId} |  |
*ModerationApi* | [**getApiComments**](Apis/ModerationApi.md#getApiComments) | **GET** /auth/my-account/moderate-comments/mod_api/api/comments |  |
*ModerationApi* | [**getApiExportStatus**](Apis/ModerationApi.md#getApiExportStatus) | **GET** /auth/my-account/moderate-comments/mod_api/api/export/status |  |
*ModerationApi* | [**getApiIds**](Apis/ModerationApi.md#getApiIds) | **GET** /auth/my-account/moderate-comments/mod_api/api/ids |  |
*ModerationApi* | [**getBanUsersFromComment**](Apis/ModerationApi.md#getBanUsersFromComment) | **GET** /auth/my-account/moderate-comments/mod_api/ban-users/from-comment/{commentId} |  |
*ModerationApi* | [**getCommentBanStatus**](Apis/ModerationApi.md#getCommentBanStatus) | **GET** /auth/my-account/moderate-comments/mod_api/get-comment-ban-status/{commentId} |  |
*ModerationApi* | [**getCommentChildren**](Apis/ModerationApi.md#getCommentChildren) | **GET** /auth/my-account/moderate-comments/mod_api/comment-children/{commentId} |  |
*ModerationApi* | [**getCount**](Apis/ModerationApi.md#getCount) | **GET** /auth/my-account/moderate-comments/mod_api/count |  |
*ModerationApi* | [**getCounts**](Apis/ModerationApi.md#getCounts) | **GET** /auth/my-account/moderate-comments/banned-users/mod_api/counts |  |
*ModerationApi* | [**getLogs**](Apis/ModerationApi.md#getLogs) | **GET** /auth/my-account/moderate-comments/mod_api/logs/{commentId} |  |
*ModerationApi* | [**getManualBadges**](Apis/ModerationApi.md#getManualBadges) | **GET** /auth/my-account/moderate-comments/mod_api/get-manual-badges |  |
*ModerationApi* | [**getManualBadgesForUser**](Apis/ModerationApi.md#getManualBadgesForUser) | **GET** /auth/my-account/moderate-comments/mod_api/get-manual-badges-for-user |  |
*ModerationApi* | [**getModerationComment**](Apis/ModerationApi.md#getModerationComment) | **GET** /auth/my-account/moderate-comments/mod_api/comment/{commentId} |  |
*ModerationApi* | [**getModerationCommentText**](Apis/ModerationApi.md#getModerationCommentText) | **GET** /auth/my-account/moderate-comments/mod_api/get-comment-text/{commentId} |  |
*ModerationApi* | [**getPreBanSummary**](Apis/ModerationApi.md#getPreBanSummary) | **GET** /auth/my-account/moderate-comments/mod_api/pre-ban-summary/{commentId} |  |
*ModerationApi* | [**getSearchCommentsSummary**](Apis/ModerationApi.md#getSearchCommentsSummary) | **GET** /auth/my-account/moderate-comments/mod_api/search/comments/summary |  |
*ModerationApi* | [**getSearchPages**](Apis/ModerationApi.md#getSearchPages) | **GET** /auth/my-account/moderate-comments/mod_api/search/pages |  |
*ModerationApi* | [**getSearchSites**](Apis/ModerationApi.md#getSearchSites) | **GET** /auth/my-account/moderate-comments/mod_api/search/sites |  |
*ModerationApi* | [**getSearchSuggest**](Apis/ModerationApi.md#getSearchSuggest) | **GET** /auth/my-account/moderate-comments/mod_api/search/suggest |  |
*ModerationApi* | [**getSearchUsers**](Apis/ModerationApi.md#getSearchUsers) | **GET** /auth/my-account/moderate-comments/mod_api/search/users |  |
*ModerationApi* | [**getTrustFactor**](Apis/ModerationApi.md#getTrustFactor) | **GET** /auth/my-account/moderate-comments/mod_api/get-trust-factor |  |
*ModerationApi* | [**getUserBanPreference**](Apis/ModerationApi.md#getUserBanPreference) | **GET** /auth/my-account/moderate-comments/mod_api/user-ban-preference |  |
*ModerationApi* | [**getUserInternalProfile**](Apis/ModerationApi.md#getUserInternalProfile) | **GET** /auth/my-account/moderate-comments/mod_api/get-user-internal-profile |  |
*ModerationApi* | [**postAdjustCommentVotes**](Apis/ModerationApi.md#postAdjustCommentVotes) | **POST** /auth/my-account/moderate-comments/mod_api/adjust-comment-votes/{commentId} |  |
*ModerationApi* | [**postApiExport**](Apis/ModerationApi.md#postApiExport) | **POST** /auth/my-account/moderate-comments/mod_api/api/export |  |
*ModerationApi* | [**postBanUserFromComment**](Apis/ModerationApi.md#postBanUserFromComment) | **POST** /auth/my-account/moderate-comments/mod_api/ban-user/from-comment/{commentId} |  |
*ModerationApi* | [**postBanUserUndo**](Apis/ModerationApi.md#postBanUserUndo) | **POST** /auth/my-account/moderate-comments/mod_api/ban-user/undo |  |
*ModerationApi* | [**postBulkPreBanSummary**](Apis/ModerationApi.md#postBulkPreBanSummary) | **POST** /auth/my-account/moderate-comments/mod_api/bulk-pre-ban-summary |  |
*ModerationApi* | [**postCommentsByIds**](Apis/ModerationApi.md#postCommentsByIds) | **POST** /auth/my-account/moderate-comments/mod_api/comments-by-ids |  |
*ModerationApi* | [**postFlagComment**](Apis/ModerationApi.md#postFlagComment) | **POST** /auth/my-account/moderate-comments/mod_api/flag-comment/{commentId} |  |
*ModerationApi* | [**postRemoveComment**](Apis/ModerationApi.md#postRemoveComment) | **POST** /auth/my-account/moderate-comments/mod_api/remove-comment/{commentId} |  |
*ModerationApi* | [**postRestoreDeletedComment**](Apis/ModerationApi.md#postRestoreDeletedComment) | **POST** /auth/my-account/moderate-comments/mod_api/restore-deleted-comment/{commentId} |  |
*ModerationApi* | [**postSetCommentApprovalStatus**](Apis/ModerationApi.md#postSetCommentApprovalStatus) | **POST** /auth/my-account/moderate-comments/mod_api/set-comment-approval-status/{commentId} |  |
*ModerationApi* | [**postSetCommentReviewStatus**](Apis/ModerationApi.md#postSetCommentReviewStatus) | **POST** /auth/my-account/moderate-comments/mod_api/set-comment-review-status/{commentId} |  |
*ModerationApi* | [**postSetCommentSpamStatus**](Apis/ModerationApi.md#postSetCommentSpamStatus) | **POST** /auth/my-account/moderate-comments/mod_api/set-comment-spam-status/{commentId} |  |
*ModerationApi* | [**postSetCommentText**](Apis/ModerationApi.md#postSetCommentText) | **POST** /auth/my-account/moderate-comments/mod_api/set-comment-text/{commentId} |  |
*ModerationApi* | [**postUnFlagComment**](Apis/ModerationApi.md#postUnFlagComment) | **POST** /auth/my-account/moderate-comments/mod_api/un-flag-comment/{commentId} |  |
*ModerationApi* | [**postVote**](Apis/ModerationApi.md#postVote) | **POST** /auth/my-account/moderate-comments/mod_api/vote/{commentId} |  |
*ModerationApi* | [**putAwardBadge**](Apis/ModerationApi.md#putAwardBadge) | **PUT** /auth/my-account/moderate-comments/mod_api/award-badge |  |
*ModerationApi* | [**putCloseThread**](Apis/ModerationApi.md#putCloseThread) | **PUT** /auth/my-account/moderate-comments/mod_api/close-thread |  |
*ModerationApi* | [**putRemoveBadge**](Apis/ModerationApi.md#putRemoveBadge) | **PUT** /auth/my-account/moderate-comments/mod_api/remove-badge |  |
*ModerationApi* | [**putReopenThread**](Apis/ModerationApi.md#putReopenThread) | **PUT** /auth/my-account/moderate-comments/mod_api/reopen-thread |  |
*ModerationApi* | [**setTrustFactor**](Apis/ModerationApi.md#setTrustFactor) | **PUT** /auth/my-account/moderate-comments/mod_api/set-trust-factor |  |
| *PublicApi* | [**blockFromCommentPublic**](Apis/PublicApi.md#blockFromCommentPublic) | **POST** /block-from-comment/{commentId} |  |
*PublicApi* | [**checkedCommentsForBlocked**](Apis/PublicApi.md#checkedCommentsForBlocked) | **GET** /check-blocked-comments |  |
*PublicApi* | [**createCommentPublic**](Apis/PublicApi.md#createCommentPublic) | **POST** /comments/{tenantId} |  |
*PublicApi* | [**createFeedPostPublic**](Apis/PublicApi.md#createFeedPostPublic) | **POST** /feed-posts/{tenantId} |  |
*PublicApi* | [**createV1PageReact**](Apis/PublicApi.md#createV1PageReact) | **POST** /page-reacts/v1/likes/{tenantId} |  |
*PublicApi* | [**createV2PageReact**](Apis/PublicApi.md#createV2PageReact) | **POST** /page-reacts/v2/{tenantId} |  |
*PublicApi* | [**deleteCommentPublic**](Apis/PublicApi.md#deleteCommentPublic) | **DELETE** /comments/{tenantId}/{commentId} |  |
*PublicApi* | [**deleteCommentVote**](Apis/PublicApi.md#deleteCommentVote) | **DELETE** /comments/{tenantId}/{commentId}/vote/{voteId} |  |
*PublicApi* | [**deleteFeedPostPublic**](Apis/PublicApi.md#deleteFeedPostPublic) | **DELETE** /feed-posts/{tenantId}/{postId} |  |
*PublicApi* | [**deleteV1PageReact**](Apis/PublicApi.md#deleteV1PageReact) | **DELETE** /page-reacts/v1/likes/{tenantId} |  |
*PublicApi* | [**deleteV2PageReact**](Apis/PublicApi.md#deleteV2PageReact) | **DELETE** /page-reacts/v2/{tenantId} |  |
*PublicApi* | [**flagCommentPublic**](Apis/PublicApi.md#flagCommentPublic) | **POST** /flag-comment/{commentId} |  |
*PublicApi* | [**getCommentText**](Apis/PublicApi.md#getCommentText) | **GET** /comments/{tenantId}/{commentId}/text |  |
*PublicApi* | [**getCommentVoteUserNames**](Apis/PublicApi.md#getCommentVoteUserNames) | **GET** /comments/{tenantId}/{commentId}/votes |  |
*PublicApi* | [**getCommentsForUser**](Apis/PublicApi.md#getCommentsForUser) | **GET** /comments-for-user |  |
*PublicApi* | [**getCommentsPublic**](Apis/PublicApi.md#getCommentsPublic) | **GET** /comments/{tenantId} |  req tenantId urlId |
*PublicApi* | [**getEventLog**](Apis/PublicApi.md#getEventLog) | **GET** /event-log/{tenantId} |  req tenantId urlId userIdWS |
*PublicApi* | [**getFeedPostsPublic**](Apis/PublicApi.md#getFeedPostsPublic) | **GET** /feed-posts/{tenantId} |  req tenantId afterId |
*PublicApi* | [**getFeedPostsStats**](Apis/PublicApi.md#getFeedPostsStats) | **GET** /feed-posts/{tenantId}/stats |  |
*PublicApi* | [**getGifLarge**](Apis/PublicApi.md#getGifLarge) | **GET** /gifs/get-large/{tenantId} |  |
*PublicApi* | [**getGifsSearch**](Apis/PublicApi.md#getGifsSearch) | **GET** /gifs/search/{tenantId} |  |
*PublicApi* | [**getGifsTrending**](Apis/PublicApi.md#getGifsTrending) | **GET** /gifs/trending/{tenantId} |  |
*PublicApi* | [**getGlobalEventLog**](Apis/PublicApi.md#getGlobalEventLog) | **GET** /event-log/global/{tenantId} |  req tenantId urlId userIdWS |
*PublicApi* | [**getOfflineUsers**](Apis/PublicApi.md#getOfflineUsers) | **GET** /pages/{tenantId}/users/offline | Past commenters on the page who are NOT currently online. Sorted by displayName. Use this after exhausting /users/online to render a \"Members\" section. Cursor pagination on commenterName: server walks the partial {tenantId, urlId, commenterName} index from afterName forward via $gt, no $skip cost. |
*PublicApi* | [**getOnlineUsers**](Apis/PublicApi.md#getOnlineUsers) | **GET** /pages/{tenantId}/users/online | Currently-online viewers of a page: people whose websocket session is subscribed to the page right now. Returns anonCount + totalCount (room-wide subscribers, including anon viewers we don't enumerate). |
*PublicApi* | [**getPagesPublic**](Apis/PublicApi.md#getPagesPublic) | **GET** /pages/{tenantId} | List pages for a tenant. Used by the FChat desktop client to populate its room list. Requires `enableFChat` to be true on the resolved custom config for each page. Pages that require SSO are filtered against the requesting user's group access. |
*PublicApi* | [**getPollVoters**](Apis/PublicApi.md#getPollVoters) | **GET** /polls/{tenantId}/{commentId}/voters | Who voted for which option. Anonymous polls never answer, admins-only polls answer only for an admin or moderator. |
*PublicApi* | [**getTranslations**](Apis/PublicApi.md#getTranslations) | **GET** /translations/{namespace}/{component} |  |
*PublicApi* | [**getUserNotificationCount**](Apis/PublicApi.md#getUserNotificationCount) | **GET** /user-notifications/get-count |  |
*PublicApi* | [**getUserNotifications**](Apis/PublicApi.md#getUserNotifications) | **GET** /user-notifications |  |
*PublicApi* | [**getUserPresenceStatuses**](Apis/PublicApi.md#getUserPresenceStatuses) | **GET** /user-presence-status |  |
*PublicApi* | [**getUserReactsPublic**](Apis/PublicApi.md#getUserReactsPublic) | **GET** /feed-posts/{tenantId}/user-reacts |  |
*PublicApi* | [**getUsersInfo**](Apis/PublicApi.md#getUsersInfo) | **GET** /pages/{tenantId}/users/info | Bulk user info for a tenant. Given userIds, return display info from User / SSOUser. Used by the comment widget to enrich users that just appeared via a presence event. No page context: privacy is enforced uniformly (private profiles are masked). |
*PublicApi* | [**getV1PageLikes**](Apis/PublicApi.md#getV1PageLikes) | **GET** /page-reacts/v1/likes/{tenantId} |  |
*PublicApi* | [**getV2PageReactUsers**](Apis/PublicApi.md#getV2PageReactUsers) | **GET** /page-reacts/v2/{tenantId}/list |  |
*PublicApi* | [**getV2PageReacts**](Apis/PublicApi.md#getV2PageReacts) | **GET** /page-reacts/v2/{tenantId} |  |
*PublicApi* | [**lockComment**](Apis/PublicApi.md#lockComment) | **POST** /comments/{tenantId}/{commentId}/lock |  |
*PublicApi* | [**logoutPublic**](Apis/PublicApi.md#logoutPublic) | **PUT** /auth/logout |  |
*PublicApi* | [**pinComment**](Apis/PublicApi.md#pinComment) | **POST** /comments/{tenantId}/{commentId}/pin |  |
*PublicApi* | [**reactFeedPostPublic**](Apis/PublicApi.md#reactFeedPostPublic) | **POST** /feed-posts/{tenantId}/react/{postId} |  |
*PublicApi* | [**resetUserNotificationCount**](Apis/PublicApi.md#resetUserNotificationCount) | **POST** /user-notifications/reset-count |  |
*PublicApi* | [**resetUserNotifications**](Apis/PublicApi.md#resetUserNotifications) | **POST** /user-notifications/reset |  |
*PublicApi* | [**searchUsers**](Apis/PublicApi.md#searchUsers) | **GET** /user-search/{tenantId} |  |
*PublicApi* | [**setCommentText**](Apis/PublicApi.md#setCommentText) | **POST** /comments/{tenantId}/{commentId}/update-text |  |
*PublicApi* | [**translateComments**](Apis/PublicApi.md#translateComments) | **POST** /comments/{tenantId}/translations | Translates the given comments into the widget locale. Only available when the matching widget customization rule has Comment Translation set to Automatic or Manual. |
*PublicApi* | [**unBlockCommentPublic**](Apis/PublicApi.md#unBlockCommentPublic) | **DELETE** /block-from-comment/{commentId} |  |
*PublicApi* | [**unLockComment**](Apis/PublicApi.md#unLockComment) | **POST** /comments/{tenantId}/{commentId}/unlock |  |
*PublicApi* | [**unPinComment**](Apis/PublicApi.md#unPinComment) | **POST** /comments/{tenantId}/{commentId}/unpin |  |
*PublicApi* | [**updateFeedPostPublic**](Apis/PublicApi.md#updateFeedPostPublic) | **PUT** /feed-posts/{tenantId}/{postId} |  |
*PublicApi* | [**updateUserNotificationCommentSubscriptionStatus**](Apis/PublicApi.md#updateUserNotificationCommentSubscriptionStatus) | **POST** /user-notifications/{notificationId}/mark-opted/{optedInOrOut} | Enable or disable notifications for a specific comment. |
*PublicApi* | [**updateUserNotificationPageSubscriptionStatus**](Apis/PublicApi.md#updateUserNotificationPageSubscriptionStatus) | **POST** /user-notifications/set-subscription-state/{subscribedOrUnsubscribed} | Enable or disable notifications for a page. When users are subscribed to a page, notifications are created for new root comments, and also |
*PublicApi* | [**updateUserNotificationStatus**](Apis/PublicApi.md#updateUserNotificationStatus) | **POST** /user-notifications/{notificationId}/mark/{newStatus} |  |
*PublicApi* | [**uploadImage**](Apis/PublicApi.md#uploadImage) | **POST** /upload-image/{tenantId} | Upload and resize an image |
*PublicApi* | [**voteComment**](Apis/PublicApi.md#voteComment) | **POST** /comments/{tenantId}/{commentId}/vote |  |
*PublicApi* | [**votePoll**](Apis/PublicApi.md#votePoll) | **PUT** /polls/{tenantId}/{commentId}/vote |  |


<a name="documentation-for-models"></a>
## Documentation for Models

 - [APIAuditLog](./Models/APIAuditLog.md)
 - [APIBanUserChangeLog](./Models/APIBanUserChangeLog.md)
 - [APIBanUserChangedValues](./Models/APIBanUserChangedValues.md)
 - [APIBannedUser](./Models/APIBannedUser.md)
 - [APIBannedUserWithMultiMatchInfo](./Models/APIBannedUserWithMultiMatchInfo.md)
 - [APIBatchJob](./Models/APIBatchJob.md)
 - [APIBatchJob_pageMigrationResults_inner](./Models/APIBatchJob_pageMigrationResults_inner.md)
 - [APIComment](./Models/APIComment.md)
 - [APICommentBase](./Models/APICommentBase.md)
 - [APICommentBase_meta](./Models/APICommentBase_meta.md)
 - [APICommentCommonBannedUser](./Models/APICommentCommonBannedUser.md)
 - [APICreateUserBadgeResponse](./Models/APICreateUserBadgeResponse.md)
 - [APICustomEmailTemplate](./Models/APICustomEmailTemplate.md)
 - [APIDomainConfiguration](./Models/APIDomainConfiguration.md)
 - [APIEmptyResponse](./Models/APIEmptyResponse.md)
 - [APIEmptySuccessResponse](./Models/APIEmptySuccessResponse.md)
 - [APIError](./Models/APIError.md)
 - [APIFeedPost](./Models/APIFeedPost.md)
 - [APIGetCommentResponse](./Models/APIGetCommentResponse.md)
 - [APIGetCommentsResponse](./Models/APIGetCommentsResponse.md)
 - [APIGetUserBadgeProgressListResponse](./Models/APIGetUserBadgeProgressListResponse.md)
 - [APIGetUserBadgeProgressResponse](./Models/APIGetUserBadgeProgressResponse.md)
 - [APIGetUserBadgeResponse](./Models/APIGetUserBadgeResponse.md)
 - [APIGetUserBadgesResponse](./Models/APIGetUserBadgesResponse.md)
 - [APIHashTag](./Models/APIHashTag.md)
 - [APIModerateGetUserBanPreferencesResponse](./Models/APIModerateGetUserBanPreferencesResponse.md)
 - [APIModerateUserBanPreferences](./Models/APIModerateUserBanPreferences.md)
 - [APIModerator](./Models/APIModerator.md)
 - [APIPage](./Models/APIPage.md)
 - [APIPendingWebhookEvent](./Models/APIPendingWebhookEvent.md)
 - [APIPendingWebhookEventComment](./Models/APIPendingWebhookEventComment.md)
 - [APIQuestionConfig](./Models/APIQuestionConfig.md)
 - [APIQuestionConfigOption](./Models/APIQuestionConfigOption.md)
 - [APIQuestionResult](./Models/APIQuestionResult.md)
 - [APIQuestionResultComment](./Models/APIQuestionResultComment.md)
 - [APIQuestionResultValue](./Models/APIQuestionResultValue.md)
 - [APIQuestionResultWithComment](./Models/APIQuestionResultWithComment.md)
 - [APIQuestionResultsWithComments](./Models/APIQuestionResultsWithComments.md)
 - [APISSOUser](./Models/APISSOUser.md)
 - [APISaveCommentResponse](./Models/APISaveCommentResponse.md)
 - [APIStatus](./Models/APIStatus.md)
 - [APITenant](./Models/APITenant.md)
 - [APITenantDailyUsage](./Models/APITenantDailyUsage.md)
 - [APITenantPackage](./Models/APITenantPackage.md)
 - [APITenantUser](./Models/APITenantUser.md)
 - [APITicket](./Models/APITicket.md)
 - [APITicketDetail](./Models/APITicketDetail.md)
 - [APITicketFile](./Models/APITicketFile.md)
 - [APIUser](./Models/APIUser.md)
 - [APIUserBadge](./Models/APIUserBadge.md)
 - [APIUserBadgeProgress](./Models/APIUserBadgeProgress.md)
 - [APIUserNotification](./Models/APIUserNotification.md)
 - [APIUserNotificationCount](./Models/APIUserNotificationCount.md)
 - [APIUserSubscription](./Models/APIUserSubscription.md)
 - [AddDomainConfigParams](./Models/AddDomainConfigParams.md)
 - [AddDomainConfigResponse](./Models/AddDomainConfigResponse.md)
 - [AddDomainConfigResponse_anyOf](./Models/AddDomainConfigResponse_anyOf.md)
 - [AddPageAPIResponse](./Models/AddPageAPIResponse.md)
 - [AddSSOUserAPIResponse](./Models/AddSSOUserAPIResponse.md)
 - [AdjustCommentVotesParams](./Models/AdjustCommentVotesParams.md)
 - [AdjustVotesResponse](./Models/AdjustVotesResponse.md)
 - [AggregateQuestionResultsResponse](./Models/AggregateQuestionResultsResponse.md)
 - [AggregateResponse](./Models/AggregateResponse.md)
 - [AggregateTimeBucket](./Models/AggregateTimeBucket.md)
 - [AggregationAPIError](./Models/AggregationAPIError.md)
 - [AggregationItem](./Models/AggregationItem.md)
 - [AggregationOpType](./Models/AggregationOpType.md)
 - [AggregationOperation](./Models/AggregationOperation.md)
 - [AggregationRequest](./Models/AggregationRequest.md)
 - [AggregationRequest_sort](./Models/AggregationRequest_sort.md)
 - [AggregationResponse](./Models/AggregationResponse.md)
 - [AggregationResponse_stats](./Models/AggregationResponse_stats.md)
 - [AggregationValue](./Models/AggregationValue.md)
 - [AwardUserBadgeResponse](./Models/AwardUserBadgeResponse.md)
 - [BanUserFromCommentResult](./Models/BanUserFromCommentResult.md)
 - [BanUserUndoParams](./Models/BanUserUndoParams.md)
 - [BannedUserMatch](./Models/BannedUserMatch.md)
 - [BannedUserMatchType](./Models/BannedUserMatchType.md)
 - [BannedUserMatch_matchedOnValue](./Models/BannedUserMatch_matchedOnValue.md)
 - [BillingInfo](./Models/BillingInfo.md)
 - [BlockFromCommentParams](./Models/BlockFromCommentParams.md)
 - [BlockSuccess](./Models/BlockSuccess.md)
 - [BuildModerationFilterParams](./Models/BuildModerationFilterParams.md)
 - [BuildModerationFilterResponse](./Models/BuildModerationFilterResponse.md)
 - [BulkAggregateQuestionItem](./Models/BulkAggregateQuestionItem.md)
 - [BulkAggregateQuestionResultsRequest](./Models/BulkAggregateQuestionResultsRequest.md)
 - [BulkAggregateQuestionResultsResponse](./Models/BulkAggregateQuestionResultsResponse.md)
 - [BulkCreateHashTagsBody](./Models/BulkCreateHashTagsBody.md)
 - [BulkCreateHashTagsBody_tags_inner](./Models/BulkCreateHashTagsBody_tags_inner.md)
 - [BulkCreateHashTagsResponse](./Models/BulkCreateHashTagsResponse.md)
 - [BulkCreateHashTagsResponse_results_inner](./Models/BulkCreateHashTagsResponse_results_inner.md)
 - [BulkPreBanParams](./Models/BulkPreBanParams.md)
 - [BulkPreBanSummary](./Models/BulkPreBanSummary.md)
 - [ChangeCommentPinStatusResponse](./Models/ChangeCommentPinStatusResponse.md)
 - [ChangeTicketStateBody](./Models/ChangeTicketStateBody.md)
 - [ChangeTicketStateResponse](./Models/ChangeTicketStateResponse.md)
 - [CheckBlockedCommentsResponse](./Models/CheckBlockedCommentsResponse.md)
 - [CombineQuestionResultsWithCommentsResponse](./Models/CombineQuestionResultsWithCommentsResponse.md)
 - [CommentData](./Models/CommentData.md)
 - [CommentHTMLRenderingMode](./Models/CommentHTMLRenderingMode.md)
 - [CommentPoll](./Models/CommentPoll.md)
 - [CommentPollInput](./Models/CommentPollInput.md)
 - [CommentPollOption](./Models/CommentPollOption.md)
 - [CommentPollOptionInput](./Models/CommentPollOptionInput.md)
 - [CommentPollPatch](./Models/CommentPollPatch.md)
 - [CommentPollPatch_options_inner](./Models/CommentPollPatch_options_inner.md)
 - [CommentPollPutInput](./Models/CommentPollPutInput.md)
 - [CommentPollUpdate](./Models/CommentPollUpdate.md)
 - [CommentQuestionResultsRenderingType](./Models/CommentQuestionResultsRenderingType.md)
 - [CommentQuestionsRequired](./Models/CommentQuestionsRequired.md)
 - [CommentTextUpdateRequest](./Models/CommentTextUpdateRequest.md)
 - [CommentThreadDeletionMode](./Models/CommentThreadDeletionMode.md)
 - [CommentTranslationMode](./Models/CommentTranslationMode.md)
 - [CommentTranslationPublic](./Models/CommentTranslationPublic.md)
 - [CommentTranslationsRequest](./Models/CommentTranslationsRequest.md)
 - [CommentTranslationsResponse](./Models/CommentTranslationsResponse.md)
 - [CommentUserBadgeInfo](./Models/CommentUserBadgeInfo.md)
 - [CommentUserHashTagInfo](./Models/CommentUserHashTagInfo.md)
 - [CommentUserMentionInfo](./Models/CommentUserMentionInfo.md)
 - [CommenterNameFormats](./Models/CommenterNameFormats.md)
 - [CommentsByIdsParams](./Models/CommentsByIdsParams.md)
 - [CreateAPIPageData](./Models/CreateAPIPageData.md)
 - [CreateAPISSOUserData](./Models/CreateAPISSOUserData.md)
 - [CreateAPIUserSubscriptionData](./Models/CreateAPIUserSubscriptionData.md)
 - [CreateAgentTenantBody](./Models/CreateAgentTenantBody.md)
 - [CreateAgentTenantResponse](./Models/CreateAgentTenantResponse.md)
 - [CreateCommentParams](./Models/CreateCommentParams.md)
 - [CreateEmailTemplateBody](./Models/CreateEmailTemplateBody.md)
 - [CreateEmailTemplateResponse](./Models/CreateEmailTemplateResponse.md)
 - [CreateFeedPostParams](./Models/CreateFeedPostParams.md)
 - [CreateFeedPostResponse](./Models/CreateFeedPostResponse.md)
 - [CreateFeedPostsResponse](./Models/CreateFeedPostsResponse.md)
 - [CreateHashTagBody](./Models/CreateHashTagBody.md)
 - [CreateHashTagResponse](./Models/CreateHashTagResponse.md)
 - [CreateModeratorBody](./Models/CreateModeratorBody.md)
 - [CreateModeratorResponse](./Models/CreateModeratorResponse.md)
 - [CreatePollVoteBody](./Models/CreatePollVoteBody.md)
 - [CreatePollVoteResponse](./Models/CreatePollVoteResponse.md)
 - [CreateQuestionConfigBody](./Models/CreateQuestionConfigBody.md)
 - [CreateQuestionConfigBody_customOptions_inner](./Models/CreateQuestionConfigBody_customOptions_inner.md)
 - [CreateQuestionConfigResponse](./Models/CreateQuestionConfigResponse.md)
 - [CreateQuestionResultBody](./Models/CreateQuestionResultBody.md)
 - [CreateQuestionResultResponse](./Models/CreateQuestionResultResponse.md)
 - [CreateSubscriptionAPIResponse](./Models/CreateSubscriptionAPIResponse.md)
 - [CreateTenantBody](./Models/CreateTenantBody.md)
 - [CreateTenantPackageBody](./Models/CreateTenantPackageBody.md)
 - [CreateTenantPackageResponse](./Models/CreateTenantPackageResponse.md)
 - [CreateTenantResponse](./Models/CreateTenantResponse.md)
 - [CreateTenantUserBody](./Models/CreateTenantUserBody.md)
 - [CreateTenantUserResponse](./Models/CreateTenantUserResponse.md)
 - [CreateTicketBody](./Models/CreateTicketBody.md)
 - [CreateTicketResponse](./Models/CreateTicketResponse.md)
 - [CreateUserBadgeParams](./Models/CreateUserBadgeParams.md)
 - [CreateV1PageReact](./Models/CreateV1PageReact.md)
 - [CreateWebhookParams](./Models/CreateWebhookParams.md)
 - [CreateWebhookResponse](./Models/CreateWebhookResponse.md)
 - [CustomConfigParameters](./Models/CustomConfigParameters.md)
 - [DeleteCommentAction](./Models/DeleteCommentAction.md)
 - [DeleteCommentResult](./Models/DeleteCommentResult.md)
 - [DeleteDomainConfigResponse](./Models/DeleteDomainConfigResponse.md)
 - [DeleteFeedPostPublicResponse](./Models/DeleteFeedPostPublicResponse.md)
 - [DeleteHashTagRequestBody](./Models/DeleteHashTagRequestBody.md)
 - [DeletePageAPIResponse](./Models/DeletePageAPIResponse.md)
 - [DeletePollVoteResponse](./Models/DeletePollVoteResponse.md)
 - [DeleteSSOUserAPIResponse](./Models/DeleteSSOUserAPIResponse.md)
 - [DeleteSubscriptionAPIResponse](./Models/DeleteSubscriptionAPIResponse.md)
 - [DeletedCommentResultComment](./Models/DeletedCommentResultComment.md)
 - [DigestEmailFrequency](./Models/DigestEmailFrequency.md)
 - [EmailTemplateDefinition](./Models/EmailTemplateDefinition.md)
 - [EmailTemplateRenderErrorResponse](./Models/EmailTemplateRenderErrorResponse.md)
 - [EventLogEntry](./Models/EventLogEntry.md)
 - [FeedPost](./Models/FeedPost.md)
 - [FeedPostLink](./Models/FeedPostLink.md)
 - [FeedPostMediaItem](./Models/FeedPostMediaItem.md)
 - [FeedPostMediaItemAsset](./Models/FeedPostMediaItemAsset.md)
 - [FeedPostStats](./Models/FeedPostStats.md)
 - [FeedPostsStatsResponse](./Models/FeedPostsStatsResponse.md)
 - [FlagCommentResponse](./Models/FlagCommentResponse.md)
 - [GetAuditLogsResponse](./Models/GetAuditLogsResponse.md)
 - [GetBannedUsersCountResponse](./Models/GetBannedUsersCountResponse.md)
 - [GetBannedUsersFromCommentResponse](./Models/GetBannedUsersFromCommentResponse.md)
 - [GetBatchJobAPIResponse](./Models/GetBatchJobAPIResponse.md)
 - [GetBatchJobsAPIResponse](./Models/GetBatchJobsAPIResponse.md)
 - [GetCachedNotificationCountResponse](./Models/GetCachedNotificationCountResponse.md)
 - [GetCommentBanStatusResponse](./Models/GetCommentBanStatusResponse.md)
 - [GetCommentTextResponse](./Models/GetCommentTextResponse.md)
 - [GetCommentVoteUserNamesSuccessResponse](./Models/GetCommentVoteUserNamesSuccessResponse.md)
 - [GetCommentsForUserResponse](./Models/GetCommentsForUserResponse.md)
 - [GetCommentsResponseWithPresence_PublicComment_](./Models/GetCommentsResponseWithPresence_PublicComment_.md)
 - [GetCommentsResponse_PublicComment_](./Models/GetCommentsResponse_PublicComment_.md)
 - [GetDomainConfigResponse](./Models/GetDomainConfigResponse.md)
 - [GetDomainConfigsResponse](./Models/GetDomainConfigsResponse.md)
 - [GetDomainConfigsResponse_anyOf](./Models/GetDomainConfigsResponse_anyOf.md)
 - [GetDomainConfigsResponse_anyOf_1](./Models/GetDomainConfigsResponse_anyOf_1.md)
 - [GetEmailTemplateDefinitionsResponse](./Models/GetEmailTemplateDefinitionsResponse.md)
 - [GetEmailTemplateRenderErrorsResponse](./Models/GetEmailTemplateRenderErrorsResponse.md)
 - [GetEmailTemplateResponse](./Models/GetEmailTemplateResponse.md)
 - [GetEmailTemplatesResponse](./Models/GetEmailTemplatesResponse.md)
 - [GetEventLogResponse](./Models/GetEventLogResponse.md)
 - [GetFeedPostsResponse](./Models/GetFeedPostsResponse.md)
 - [GetGifsSearchResponse](./Models/GetGifsSearchResponse.md)
 - [GetGifsTrendingResponse](./Models/GetGifsTrendingResponse.md)
 - [GetHashTagsResponse](./Models/GetHashTagsResponse.md)
 - [GetMeResponse](./Models/GetMeResponse.md)
 - [GetModeratorResponse](./Models/GetModeratorResponse.md)
 - [GetModeratorsResponse](./Models/GetModeratorsResponse.md)
 - [GetMyNotificationsResponse](./Models/GetMyNotificationsResponse.md)
 - [GetNotificationCountResponse](./Models/GetNotificationCountResponse.md)
 - [GetNotificationsResponse](./Models/GetNotificationsResponse.md)
 - [GetPageByURLIdAPIResponse](./Models/GetPageByURLIdAPIResponse.md)
 - [GetPageLikesAPIResponse](./Models/GetPageLikesAPIResponse.md)
 - [GetPageReactsAPIResponse](./Models/GetPageReactsAPIResponse.md)
 - [GetPagesAPIResponse](./Models/GetPagesAPIResponse.md)
 - [GetPendingWebhookEventCountResponse](./Models/GetPendingWebhookEventCountResponse.md)
 - [GetPendingWebhookEventsResponse](./Models/GetPendingWebhookEventsResponse.md)
 - [GetPollResponse](./Models/GetPollResponse.md)
 - [GetPollVoteResponse](./Models/GetPollVoteResponse.md)
 - [GetPollVoterNamesSuccessResponse](./Models/GetPollVoterNamesSuccessResponse.md)
 - [GetPollVotesResponse](./Models/GetPollVotesResponse.md)
 - [GetPublicFeedPostsResponse](./Models/GetPublicFeedPostsResponse.md)
 - [GetPublicPagesResponse](./Models/GetPublicPagesResponse.md)
 - [GetQuestionConfigResponse](./Models/GetQuestionConfigResponse.md)
 - [GetQuestionConfigsResponse](./Models/GetQuestionConfigsResponse.md)
 - [GetQuestionResultResponse](./Models/GetQuestionResultResponse.md)
 - [GetQuestionResultsResponse](./Models/GetQuestionResultsResponse.md)
 - [GetSSOUserByEmailAPIResponse](./Models/GetSSOUserByEmailAPIResponse.md)
 - [GetSSOUserByIdAPIResponse](./Models/GetSSOUserByIdAPIResponse.md)
 - [GetSSOUsersResponse](./Models/GetSSOUsersResponse.md)
 - [GetSubscriptionsAPIResponse](./Models/GetSubscriptionsAPIResponse.md)
 - [GetTenantDailyUsagesResponse](./Models/GetTenantDailyUsagesResponse.md)
 - [GetTenantManualBadgesResponse](./Models/GetTenantManualBadgesResponse.md)
 - [GetTenantPackageResponse](./Models/GetTenantPackageResponse.md)
 - [GetTenantPackagesResponse](./Models/GetTenantPackagesResponse.md)
 - [GetTenantResponse](./Models/GetTenantResponse.md)
 - [GetTenantUserResponse](./Models/GetTenantUserResponse.md)
 - [GetTenantUsersResponse](./Models/GetTenantUsersResponse.md)
 - [GetTenantsResponse](./Models/GetTenantsResponse.md)
 - [GetTicketResponse](./Models/GetTicketResponse.md)
 - [GetTicketsResponse](./Models/GetTicketsResponse.md)
 - [GetTranslationsResponse](./Models/GetTranslationsResponse.md)
 - [GetUserInternalProfileResponse](./Models/GetUserInternalProfileResponse.md)
 - [GetUserInternalProfileResponse_profile](./Models/GetUserInternalProfileResponse_profile.md)
 - [GetUserManualBadgesResponse](./Models/GetUserManualBadgesResponse.md)
 - [GetUserNotificationCountResponse](./Models/GetUserNotificationCountResponse.md)
 - [GetUserPresenceStatusesResponse](./Models/GetUserPresenceStatusesResponse.md)
 - [GetUserResponse](./Models/GetUserResponse.md)
 - [GetUserTrustFactorResponse](./Models/GetUserTrustFactorResponse.md)
 - [GetV1PageLikes](./Models/GetV1PageLikes.md)
 - [GetV2PageReactUsersResponse](./Models/GetV2PageReactUsersResponse.md)
 - [GetV2PageReacts](./Models/GetV2PageReacts.md)
 - [GetVotesForUserResponse](./Models/GetVotesForUserResponse.md)
 - [GetVotesResponse](./Models/GetVotesResponse.md)
 - [GetWebhookSamplePayloadsResponse](./Models/GetWebhookSamplePayloadsResponse.md)
 - [GetWebhooksResponse](./Models/GetWebhooksResponse.md)
 - [GifGetLargeResponse](./Models/GifGetLargeResponse.md)
 - [GifRating](./Models/GifRating.md)
 - [GifSearchInternalError](./Models/GifSearchInternalError.md)
 - [GifSearchResponse](./Models/GifSearchResponse.md)
 - [GifSearchResponse_images_inner_inner](./Models/GifSearchResponse_images_inner_inner.md)
 - [HeaderAccountNotification](./Models/HeaderAccountNotification.md)
 - [HeaderState](./Models/HeaderState.md)
 - [IgnoredResponse](./Models/IgnoredResponse.md)
 - [ImageContentProfanityLevel](./Models/ImageContentProfanityLevel.md)
 - [ImportedSiteType](./Models/ImportedSiteType.md)
 - [LiveEvent](./Models/LiveEvent.md)
 - [LiveEventType](./Models/LiveEventType.md)
 - [LiveEvent_extraInfo](./Models/LiveEvent_extraInfo.md)
 - [MeAuthType](./Models/MeAuthType.md)
 - [MediaAsset](./Models/MediaAsset.md)
 - [MentionAutoCompleteMode](./Models/MentionAutoCompleteMode.md)
 - [MetaItem](./Models/MetaItem.md)
 - [MigrateAPIPagesData](./Models/MigrateAPIPagesData.md)
 - [ModerationAPIChildCommentsResponse](./Models/ModerationAPIChildCommentsResponse.md)
 - [ModerationAPIComment](./Models/ModerationAPIComment.md)
 - [ModerationAPICommentLog](./Models/ModerationAPICommentLog.md)
 - [ModerationAPICommentResponse](./Models/ModerationAPICommentResponse.md)
 - [ModerationAPICountCommentsResponse](./Models/ModerationAPICountCommentsResponse.md)
 - [ModerationAPIGetCommentIdsResponse](./Models/ModerationAPIGetCommentIdsResponse.md)
 - [ModerationAPIGetCommentsResponse](./Models/ModerationAPIGetCommentsResponse.md)
 - [ModerationAPIGetLogsResponse](./Models/ModerationAPIGetLogsResponse.md)
 - [ModerationCommentSearchResponse](./Models/ModerationCommentSearchResponse.md)
 - [ModerationExportResponse](./Models/ModerationExportResponse.md)
 - [ModerationExportStatusResponse](./Models/ModerationExportStatusResponse.md)
 - [ModerationFilter](./Models/ModerationFilter.md)
 - [ModerationPageSearchProjected](./Models/ModerationPageSearchProjected.md)
 - [ModerationPageSearchResponse](./Models/ModerationPageSearchResponse.md)
 - [ModerationSiteSearchProjected](./Models/ModerationSiteSearchProjected.md)
 - [ModerationSiteSearchResponse](./Models/ModerationSiteSearchResponse.md)
 - [ModerationSuggestResponse](./Models/ModerationSuggestResponse.md)
 - [ModerationTenantBadge](./Models/ModerationTenantBadge.md)
 - [ModerationUserBadge](./Models/ModerationUserBadge.md)
 - [ModerationUserSearchProjected](./Models/ModerationUserSearchProjected.md)
 - [ModerationUserSearchResponse](./Models/ModerationUserSearchResponse.md)
 - [NotificationAndCount](./Models/NotificationAndCount.md)
 - [NotificationObjectType](./Models/NotificationObjectType.md)
 - [NotificationType](./Models/NotificationType.md)
 - [OAuthScope](./Models/OAuthScope.md)
 - [PageCustomReactUser](./Models/PageCustomReactUser.md)
 - [PageMigration](./Models/PageMigration.md)
 - [PageMigrationFailure](./Models/PageMigrationFailure.md)
 - [PageMigrationSuccess](./Models/PageMigrationSuccess.md)
 - [PageMigrationType](./Models/PageMigrationType.md)
 - [PageMigrationUndoCounts](./Models/PageMigrationUndoCounts.md)
 - [PageReactIncludeUserInfo](./Models/PageReactIncludeUserInfo.md)
 - [PageReactUser](./Models/PageReactUser.md)
 - [PageUserEntry](./Models/PageUserEntry.md)
 - [PageUsersInfoResponse](./Models/PageUsersInfoResponse.md)
 - [PageUsersOfflineResponse](./Models/PageUsersOfflineResponse.md)
 - [PageUsersOnlineResponse](./Models/PageUsersOnlineResponse.md)
 - [PagesSortBy](./Models/PagesSortBy.md)
 - [PatchDomainConfigParams](./Models/PatchDomainConfigParams.md)
 - [PatchDomainConfigResponse](./Models/PatchDomainConfigResponse.md)
 - [PatchPageAPIResponse](./Models/PatchPageAPIResponse.md)
 - [PatchSSOUserAPIResponse](./Models/PatchSSOUserAPIResponse.md)
 - [PollCreationMode](./Models/PollCreationMode.md)
 - [PollPrivacy](./Models/PollPrivacy.md)
 - [PollVoterEntry](./Models/PollVoterEntry.md)
 - [PollVotingMode](./Models/PollVotingMode.md)
 - [PostRemoveCommentApiResponse](./Models/PostRemoveCommentApiResponse.md)
 - [PreBanSummary](./Models/PreBanSummary.md)
 - [PubSubComment](./Models/PubSubComment.md)
 - [PubSubCommentBase](./Models/PubSubCommentBase.md)
 - [PubSubVote](./Models/PubSubVote.md)
 - [PublicAPIDeleteCommentResponse](./Models/PublicAPIDeleteCommentResponse.md)
 - [PublicAPIGetCommentTextResponse](./Models/PublicAPIGetCommentTextResponse.md)
 - [PublicAPISetCommentTextResponse](./Models/PublicAPISetCommentTextResponse.md)
 - [PublicBlockFromCommentParams](./Models/PublicBlockFromCommentParams.md)
 - [PublicComment](./Models/PublicComment.md)
 - [PublicCommentBase](./Models/PublicCommentBase.md)
 - [PublicCommentWithPage](./Models/PublicCommentWithPage.md)
 - [PublicFeedPostsResponse](./Models/PublicFeedPostsResponse.md)
 - [PublicPage](./Models/PublicPage.md)
 - [PublicPollVote](./Models/PublicPollVote.md)
 - [PublicVote](./Models/PublicVote.md)
 - [PublicWebhook](./Models/PublicWebhook.md)
 - [PutDomainConfigResponse](./Models/PutDomainConfigResponse.md)
 - [PutSSOUserAPIResponse](./Models/PutSSOUserAPIResponse.md)
 - [QueryPredicate](./Models/QueryPredicate.md)
 - [QueryPredicate_value](./Models/QueryPredicate_value.md)
 - [QuestionCondition](./Models/QuestionCondition.md)
 - [QuestionConditionOperator](./Models/QuestionConditionOperator.md)
 - [QuestionDatum](./Models/QuestionDatum.md)
 - [QuestionRenderingType](./Models/QuestionRenderingType.md)
 - [QuestionResultAggregationOverall](./Models/QuestionResultAggregationOverall.md)
 - [QuestionSubQuestionVisibility](./Models/QuestionSubQuestionVisibility.md)
 - [QuestionWhenSave](./Models/QuestionWhenSave.md)
 - [QueuePageMigrationJobAPIResponse](./Models/QueuePageMigrationJobAPIResponse.md)
 - [ReactBodyParams](./Models/ReactBodyParams.md)
 - [ReactFeedPostResponse](./Models/ReactFeedPostResponse.md)
 - [Record_string__before_string_or_null__after_string_or_null___value](./Models/Record_string__before_string_or_null__after_string_or_null___value.md)
 - [Record_string_string_or_number_or_number_Array__value](./Models/Record_string_string_or_number_or_number_Array__value.md)
 - [RemoveCommentActionResponse](./Models/RemoveCommentActionResponse.md)
 - [RemoveUserBadgeResponse](./Models/RemoveUserBadgeResponse.md)
 - [RenderEmailTemplateBody](./Models/RenderEmailTemplateBody.md)
 - [RenderEmailTemplateResponse](./Models/RenderEmailTemplateResponse.md)
 - [RenderableUserNotification](./Models/RenderableUserNotification.md)
 - [ReplaceTenantPackageBody](./Models/ReplaceTenantPackageBody.md)
 - [ReplaceTenantUserBody](./Models/ReplaceTenantUserBody.md)
 - [ResetUserNotificationsResponse](./Models/ResetUserNotificationsResponse.md)
 - [SORT_DIR](./Models/SORT_DIR.md)
 - [SSOSecurityLevel](./Models/SSOSecurityLevel.md)
 - [SaveCommentResponseOptimized](./Models/SaveCommentResponseOptimized.md)
 - [SaveCommentsBulkResponse](./Models/SaveCommentsBulkResponse.md)
 - [SaveCommentsResponseWithPresence](./Models/SaveCommentsResponseWithPresence.md)
 - [SaveCustomEmailTemplateData](./Models/SaveCustomEmailTemplateData.md)
 - [SaveCustomEmailTemplateParams](./Models/SaveCustomEmailTemplateParams.md)
 - [SaveCustomEmailTemplateResponse](./Models/SaveCustomEmailTemplateResponse.md)
 - [SavePollResponse](./Models/SavePollResponse.md)
 - [SearchUsersResponse](./Models/SearchUsersResponse.md)
 - [SearchUsersResult](./Models/SearchUsersResult.md)
 - [SearchUsersSectionedResponse](./Models/SearchUsersSectionedResponse.md)
 - [SetCommentApprovedResponse](./Models/SetCommentApprovedResponse.md)
 - [SetCommentTextParams](./Models/SetCommentTextParams.md)
 - [SetCommentTextResponse](./Models/SetCommentTextResponse.md)
 - [SetCommentTextResult](./Models/SetCommentTextResult.md)
 - [SetUserTrustFactorResponse](./Models/SetUserTrustFactorResponse.md)
 - [SizePreset](./Models/SizePreset.md)
 - [SortDirections](./Models/SortDirections.md)
 - [SpamRule](./Models/SpamRule.md)
 - [SubQuestionCondition](./Models/SubQuestionCondition.md)
 - [TOSConfig](./Models/TOSConfig.md)
 - [UnBlockFromCommentParams](./Models/UnBlockFromCommentParams.md)
 - [UnblockSuccess](./Models/UnblockSuccess.md)
 - [UpdatableCommentParams](./Models/UpdatableCommentParams.md)
 - [UpdateAPIPageData](./Models/UpdateAPIPageData.md)
 - [UpdateAPISSOUserData](./Models/UpdateAPISSOUserData.md)
 - [UpdateAPIUserSubscriptionData](./Models/UpdateAPIUserSubscriptionData.md)
 - [UpdateDomainConfigParams](./Models/UpdateDomainConfigParams.md)
 - [UpdateEmailTemplateBody](./Models/UpdateEmailTemplateBody.md)
 - [UpdateFeedPostParams](./Models/UpdateFeedPostParams.md)
 - [UpdateHashTagBody](./Models/UpdateHashTagBody.md)
 - [UpdateHashTagResponse](./Models/UpdateHashTagResponse.md)
 - [UpdateModeratorBody](./Models/UpdateModeratorBody.md)
 - [UpdateNotificationBody](./Models/UpdateNotificationBody.md)
 - [UpdateQuestionConfigBody](./Models/UpdateQuestionConfigBody.md)
 - [UpdateQuestionResultBody](./Models/UpdateQuestionResultBody.md)
 - [UpdateSubscriptionAPIResponse](./Models/UpdateSubscriptionAPIResponse.md)
 - [UpdateTenantBody](./Models/UpdateTenantBody.md)
 - [UpdateTenantPackageBody](./Models/UpdateTenantPackageBody.md)
 - [UpdateTenantUserBody](./Models/UpdateTenantUserBody.md)
 - [UpdateUserBadgeParams](./Models/UpdateUserBadgeParams.md)
 - [UpdateUserNotificationCommentSubscriptionStatusResponse](./Models/UpdateUserNotificationCommentSubscriptionStatusResponse.md)
 - [UpdateUserNotificationPageSubscriptionStatusResponse](./Models/UpdateUserNotificationPageSubscriptionStatusResponse.md)
 - [UpdateUserNotificationStatusResponse](./Models/UpdateUserNotificationStatusResponse.md)
 - [UploadImageResponse](./Models/UploadImageResponse.md)
 - [UserNotification](./Models/UserNotification.md)
 - [UserNotificationWriteResponse](./Models/UserNotificationWriteResponse.md)
 - [UserPresenceData](./Models/UserPresenceData.md)
 - [UserReactsResponse](./Models/UserReactsResponse.md)
 - [UserSearchResult](./Models/UserSearchResult.md)
 - [UserSearchSection](./Models/UserSearchSection.md)
 - [UserSearchSectionResult](./Models/UserSearchSectionResult.md)
 - [UserSessionInfo](./Models/UserSessionInfo.md)
 - [UsersListLocation](./Models/UsersListLocation.md)
 - [VoteBodyParams](./Models/VoteBodyParams.md)
 - [VoteDeleteResponse](./Models/VoteDeleteResponse.md)
 - [VotePollBody](./Models/VotePollBody.md)
 - [VotePollResponse](./Models/VotePollResponse.md)
 - [VoteResponse](./Models/VoteResponse.md)
 - [VoteResponseUser](./Models/VoteResponseUser.md)
 - [VoteStyle](./Models/VoteStyle.md)
 - [WebhookComment](./Models/WebhookComment.md)
 - [WebhookEventName](./Models/WebhookEventName.md)
 - [WebhookHTTPMethod](./Models/WebhookHTTPMethod.md)
 - [WebhookSource](./Models/WebhookSource.md)


<a name="documentation-for-authorization"></a>
## Documentation for Authorization

<a name="api_key"></a>
### api_key

- **Type**: API key
- **API key parameter name**: x-api-key
- **Location**: HTTP header

