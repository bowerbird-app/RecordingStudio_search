# frozen_string_literal: true

require "test_helper"

class DummyAccessTest < ActiveSupport::TestCase
  setup do
    @owner = User.find_or_create_by!(email: "dummy-access-owner@example.com") do |account|
      account.password = "Password123!"
      account.password_confirmation = "Password123!"
      account.name = "Owner"
    end
    @stranger = User.find_or_create_by!(email: "dummy-access-stranger@example.com") do |account|
      account.password = "Password123!"
      account.password_confirmation = "Password123!"
      account.name = "Stranger"
    end
    DummyAccess.confirm_actor!(@owner)
    DummyAccess.confirm_actor!(@stranger)
  end

  test "record_under_workspace! does not self-grant when the actor cannot edit" do
    DummyAccess.bootstrap_workspace!(name: "Owner Only Workspace", actor: @owner)
    page = Page.create!(title: "Secret page", body: "not for strangers")

    assert_raises(RecordingStudio::AuthorizationError) do
      DummyAccess.record_under_workspace!(
        page,
        actor: @stranger,
        workspace_name: "Owner Only Workspace"
      )
    end
    assert_nil RecordingStudio::Recording.find_by(recordable: page)
  end

  test "bootstrap_workspace! raises when Accessible bootstrap fails" do
    DummyAccess.bootstrap_workspace!(name: "Taken Workspace", actor: @owner)

    error = assert_raises(RuntimeError) do
      DummyAccess.bootstrap_workspace!(name: "Taken Workspace", actor: @stranger)
    end
    assert_match(/already|Access already exists|bootstrap/i, error.message)
  end

  test "dummy access helpers do not ignore grant failures or self-grant per request" do
    source = File.read(Rails.root.join("app/models/dummy_access.rb"))

    refute_includes source, "grant_access"
    refute_includes source, "ensure_owner!"
    refute_includes source, "trusted_write?"
    refute_includes source, "TRUSTED_WRITE_KEY"
    refute_includes source, "RecordingStudioUser::Profile"
    assert_includes source, "raise(result.error"
    assert_includes source, "bootstrap_owner_access!"
    assert_includes source, "record_root!"
    assert_includes source, "private_class_method :creating_root, :creating_root?"
    seeds = File.read(Rails.root.join("db/seeds.rb"))
    assert_includes seeds, "DummyAccess.record_root!"
    refute_includes seeds, "create_root_recording!"
    assert_includes seeds, "RecordingStudio::Recording.kept"
    refute_includes seeds, "recording_studio_trashable_kept_sql"
  end

  test "AccessCreationContext does not authorize a Page with no grant" do
    page = Page.new(title: "No grant page", body: "stay out")

    allowed = RecordingStudioAccessible::AccessCreationContext.allow do
      DummyAccess.authorize_write?(actor: @stranger, recordable: page)
    end

    refute allowed
  end

  test "a persisted user cannot create a root" do
    workspace = Workspace.create!(name: "Closed Root Workspace")

    refute DummyAccess.authorize_write?(
      actor: @owner,
      recordable: workspace,
      recording: nil,
      parent_recording: nil,
      root_recording: nil
    )
    assert_raises(RecordingStudio::AuthorizationError) do
      RecordingStudio.create_root_recording!(workspace, actor: @owner)
    end
    assert_nil RecordingStudio::Recording.find_by(recordable: workspace)

    root = DummyAccess.record_root!(workspace, actor: @owner)

    assert_predicate root, :persisted?
    assert_equal workspace, root.recordable
    assert_nil root.parent_recording_id
  end

  test "a new Profile with a blank recording is not authorized" do
    profile = RecordingStudioUser::Profile.new(
      user: @stranger,
      first_name: "Stranger",
      last_name: "Profile",
      time_zone: "UTC"
    )

    refute DummyAccess.authorize_write?(actor: @stranger, recordable: profile, recording: nil)
  end

  test "Access outside AccessCreationContext requires admin not edit" do
    root = DummyAccess.bootstrap_workspace!(name: "Edit Role Workspace", actor: @owner)
    result = RecordingStudioAccessible.grant_access(
      recording: root,
      actor: @stranger,
      role: :edit,
      manager_actor: @owner
    )
    raise result.error if result.failure?

    access = RecordingStudio::Access.new(actor: @stranger, role: "edit")

    refute DummyAccess.authorize_write?(
      actor: @stranger,
      recordable: access,
      parent_recording: root,
      root_recording: root
    )
  end
end
