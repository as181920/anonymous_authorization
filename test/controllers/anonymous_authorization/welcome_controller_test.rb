require "test_helper"

module AnonymousAuthorization
  class WelcomeControllerTest < ActionDispatch::IntegrationTest
    include Engine.routes.url_helpers

    test "returns the welcome message and service name as JSON" do
      get root_path, headers: { "Accept" => "application/json" }

      assert_response :ok
      assert_equal "application/json", response.media_type
      assert_equal({ "message" => I18n.t("anonymous_authorization.welcome"), "service" => I18n.t("anonymous_authorization.engine") }, response.parsed_body)
    end

    test "rejects unsupported welcome formats" do
      assert_raises(ActionController::UnknownFormat) do
        get root_path, headers: { "Accept" => "application/xml" }
      end
    end

    test "should get index" do
      get welcome_index_path

      assert_response :success

      get root_path

      assert_response :success
      assert_includes @response.body, I18n.t("anonymous_authorization.engine")
    end

    test "should show message on index" do
      message = "MESSAGE FILLER"
      get welcome_index_path(message:)

      assert_response :success
      assert_includes @response.body, message
    end
  end
end
