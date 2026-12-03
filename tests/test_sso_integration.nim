import unittest
import std/[os, times, strutils, options, httpclient, json, tables, sequtils]
import ../src/fastcomments/sso
import ../client/fastcomments
import ../client/fastcomments/apis/api_public
import ../client/fastcomments/apis/api_default
import ../client/fastcomments/models/model_comment_data
import ../client/fastcomments/models/model_api_status
import ../client/fastcomments/models/model_get_comments_response_with_presence_public_comment
import ../client/fastcomments/models/model_api_get_comments_response
import ../client/fastcomments/models/model_user_session_info

proc getAPIKey(): string =
  let apiKey = getEnv("FASTCOMMENTS_API_KEY")
  if apiKey == "":
    raise newException(ValueError, "FASTCOMMENTS_API_KEY environment variable is required")
  return apiKey

proc getTenantID(): string =
  let tenantId = getEnv("FASTCOMMENTS_TENANT_ID")
  if tenantId == "":
    raise newException(ValueError, "FASTCOMMENTS_TENANT_ID environment variable is required")
  return tenantId

proc getTimestamp(): int64 =
  return (getTime().toUnixFloat() * 1000).int64

proc authenticatedUsername(user: Option[UserSessionInfo]): string =
  ## Who the server saw. A token it does not recognize yields an anonymous user with no username.
  if user.isSome and user.get().username.isSome:
    return user.get().username.get()

suite "SSO Integration Tests":
  var client: HttpClient

  setup:
    client = newHttpClient()

  teardown:
    client.close()

  test "PublicAPI with no SSO":
    let tenantID = getTenantID()

    let (response, httpResponse) = getCommentsPublic(
      httpClient = client,
      tenantId = tenantID,
      urlId = "sdk-test-page",
      options = GetCommentsPublicOptions(
        direction: SortDirections.NF
      )
    )

    check httpResponse.code == Http200
    check response.isSome
    if response.isSome:
      let resp = response.get()
      check resp.status == "success"

  test "PublicAPI with secure SSO":
    let apiKey = getAPIKey()
    let tenantID = getTenantID()
    let timestamp = getTimestamp()

    let user = newSecureSSOUserData(
      userId = "test-user-" & $timestamp,
      email = "test-" & $timestamp & "@example.com",
      username = "testuser" & $timestamp,
      avatar = "https://example.com/avatar.jpg"
    )

    let sso = newSecure(apiKey = apiKey, secureUserData = user)
    let token = sso.createToken()

    # Create a comment
    var commentData = CommentData()
    commentData.url = "https://example.com/test-page"
    commentData.urlId = "sdk-test-nim"
    commentData.comment = "Test from Nim SDK"
    commentData.commenterName = user.username
    commentData.date = some(timestamp)
    commentData.meta = some(newJObject())

    let (createResponse, createHttpResponse) = createCommentPublic(
      httpClient = client,
      tenantId = tenantID,
      urlId = "sdk-test-nim",
      broadcastId = "test-" & $timestamp,
      commentData = commentData,
      options = CreateCommentPublicOptions(
        sso: token
      )
    )

    check createHttpResponse.code == Http200
    check createResponse.isSome
    if createResponse.isSome:
      check authenticatedUsername(createResponse.get().user) == user.username

    # Fetch comments
    let (getResponse, getHttpResponse) = getCommentsPublic(
      httpClient = client,
      tenantId = tenantID,
      urlId = "sdk-test-nim",
      options = GetCommentsPublicOptions(
        direction: SortDirections.NF,
        sso: token
      )
    )

    check getHttpResponse.code == Http200
    check getResponse.isSome
    if getResponse.isSome:
      let resp = getResponse.get()
      check resp.comments.len >= 1
      check authenticatedUsername(resp.user) == user.username

  test "PublicAPI with simple SSO":
    let timestamp = getTimestamp()

    let user = newSimpleSSOUserData(
      userId = "simple-user-" & $timestamp,
      email = "simple-" & $timestamp & "@example.com",
      avatar = "https://example.com/simple-avatar.jpg",
      username = "simpleuser" & $timestamp
    )

    let (response, httpResponse) = getCommentsPublic(
      httpClient = client,
      tenantId = getTenantID(),
      urlId = "sdk-test-nim",
      options = GetCommentsPublicOptions(
        direction: SortDirections.NF,
        sso: newSimple(simpleUserData = user).createToken()
      )
    )

    check httpResponse.code == Http200
    check response.isSome
    if response.isSome:
      check authenticatedUsername(response.get().user) == user.username

  test "PublicAPI rejects secure SSO signed with the wrong key":
    let user = newSecureSSOUserData(
      userId = "test-user-wrong-key",
      email = "test-wrong-key@example.com",
      username = "testuserwrongkey",
      avatar = "https://example.com/avatar.jpg"
    )

    let (_, httpResponse) = getCommentsPublic(
      httpClient = client,
      tenantId = getTenantID(),
      urlId = "sdk-test-nim",
      options = GetCommentsPublicOptions(
        direction: SortDirections.NF,
        sso: newSecure(apiKey = "not-the-api-key", secureUserData = user).createToken()
      )
    )

    check httpResponse.code == Http401

  test "DefaultAPI with API key - Fetch Comments":
    let apiKey = getAPIKey()
    let tenantID = getTenantID()
    let timestamp = getTimestamp()
    let testUrlId = "sdk-test-nim-defaultapi-" & $timestamp

    # Step 1: Create a comment using PUBLIC API with SSO
    echo "Step 1: Creating test comment with PUBLIC API + SSO..."

    let user = newSecureSSOUserData(
      userId = "test-user-" & $timestamp,
      email = "test-" & $timestamp & "@example.com",
      username = "testuser" & $timestamp,
      avatar = "https://example.com/avatar.jpg"
    )

    let sso = newSecure(apiKey = apiKey, secureUserData = user)
    let token = sso.createToken()

    var commentData = CommentData()
    commentData.url = "https://example.com/test-page"
    commentData.urlId = testUrlId
    commentData.comment = "Test from Nim SDK at " & $timestamp
    commentData.commenterName = user.username
    commentData.date = some(timestamp)
    commentData.meta = some(newJObject())

    let (createResponse, createHttpResponse) = createCommentPublic(
      httpClient = client,
      tenantId = tenantID,
      urlId = testUrlId,
      broadcastId = "test-" & $timestamp,
      commentData = commentData,
      options = CreateCommentPublicOptions(
        sso: token
      )
    )

    check createHttpResponse.code == Http200
    check createResponse.isSome
    echo "✓ Comment created successfully"

    # Step 2: Fetch comments using AUTHENTICATED DefaultAPI with API key
    echo "Step 2: Fetching comments with DefaultAPI using API key authentication..."

    var authClient = newHttpClient()
    authClient.headers["x-api-key"] = apiKey

    let (getResponse, getHttpResponse) = getComments(
      httpClient = authClient,
      tenantId = tenantID,
      options = GetCommentsOptions(
        urlId: testUrlId,
        direction: SortDirections.NF
      )
    )

    check getHttpResponse.code == Http200
    check getResponse.isSome

    if getResponse.isSome:
      let resp = getResponse.get()
      check resp.status == APIStatus.SUCCESS
      echo "✓ Retrieved ", resp.comments.len, " comments with DefaultAPI"
      echo "✓ Successfully verified DefaultAPI authentication with API key works!"

    authClient.close()

  test "PublicAPI - Create and Fetch Comment with SSO (End-to-End Test)":
    let apiKey = getAPIKey()
    let tenantID = getTenantID()
    let timestamp = getTimestamp()
    let testUrlId = "sdk-test-nim-create-fetch-" & $timestamp

    # Step 1: Create a comment using PUBLIC API with SSO
    echo "Step 1: Creating comment with PUBLIC API + SSO..."

    let user = newSecureSSOUserData(
      userId = "test-user-" & $timestamp,
      email = "test-" & $timestamp & "@example.com",
      username = "testuser" & $timestamp,
      avatar = "https://example.com/avatar.jpg"
    )

    let sso = newSecure(apiKey = apiKey, secureUserData = user)
    let token = sso.createToken()

    var commentData = CommentData()
    commentData.url = "https://example.com/test-page"
    commentData.urlId = testUrlId
    commentData.comment = "Test from Nim SDK at " & $timestamp
    commentData.commenterName = user.username
    commentData.date = some(timestamp)
    commentData.meta = some(newJObject())

    let (createResponse, createHttpResponse) = createCommentPublic(
      httpClient = client,
      tenantId = tenantID,
      urlId = testUrlId,
      broadcastId = "test-" & $timestamp,
      commentData = commentData,
      options = CreateCommentPublicOptions(
        sso: token
      )
    )

    check createHttpResponse.code == Http200
    check createResponse.isSome
    echo "✓ Comment created successfully"

    # Step 2: Fetch the comment back using PUBLIC API with SSO
    echo "Step 2: Fetching comments for page '", testUrlId, "' with SSO..."

    let (getResponse, getHttpResponse) = getCommentsPublic(
      httpClient = client,
      tenantId = tenantID,
      urlId = testUrlId,
      options = GetCommentsPublicOptions(
        direction: SortDirections.NF,
        sso: token
      )
    )

    check getHttpResponse.code == Http200
    check getResponse.isSome

    if getResponse.isSome:
      let resp = getResponse.get()

      block:
        let successResp = resp

        # Verify no error code
        check successResp.code.isNone or successResp.code.get() == ""

        # Verify comments are present
        check successResp.comments.len >= 1
        echo "✓ Retrieved ", successResp.comments.len, " comments"

        # Verify we can find our comment
        var foundOurComment = false
        for comment in successResp.comments:
          # Check that _id field is properly returned and not empty
          check comment.id != ""
          echo "✓ Comment has valid _id: ", comment.id

          if comment.commentHTML != "":
            let commentText = comment.commentHTML
            if $timestamp in commentText:
              foundOurComment = true
              echo "✓ Found our comment: ", commentText
              break

        check foundOurComment
      echo "✓ Successfully verified end-to-end create and fetch with SSO authentication"

  test "List responses parse":
    # Real records often lack optional fields.
    let tenantID = getTenantID()
    var authClient = newHttpClient()
    authClient.headers["x-api-key"] = getAPIKey()

    let ssoUsers = getSSOUsers(authClient, tenantID, 0)[0].get().users
    check ssoUsers.len > 0
    check ssoUsers.allIt(it.id != "")

    let progresses = getUserBadgeProgressList(authClient, tenantID, GetUserBadgeProgressListOptions())[0].get().userBadgeProgresses
    check progresses.len > 0
    check progresses.allIt(it.id != "")

    check getTenantUsers(authClient, tenantID, 0)[0].get().tenantUsers.allIt(it.id != "")
    check getTenantPackages(authClient, tenantID, 0)[0].get().tenantPackages.allIt(it.id != "")
    check getNotifications(authClient, tenantID, GetNotificationsOptions())[0].get().notifications.allIt(it.id != "")

    authClient.close()
