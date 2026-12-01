require "test_helper"

class TripsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create!(email: "traveler@example.com", password: "password")
    @trip = @user.trips.create!(
      title: "Coastal escape",
      destination: "Lisbon",
      start_date: Date.new(2027, 6, 1),
      end_date: Date.new(2027, 6, 7),
      description: "A week by the sea"
    )
    sign_in @user
  end

  test "index links to trip details" do
    get trips_path

    assert_response :success
    assert_select "a[href=?]", trip_path(@trip), text: @trip.title
  end

  test "show displays trip details and its chats" do
    Chat.create!(trip: @trip, user: @user, content: "Let's meet at the station.")

    get trip_path(@trip)

    assert_response :success
    assert_select "h1", @trip.title
    assert_select "p", text: "Destination: #{@trip.destination}"
    assert_select "p", text: "Let's meet at the station."
    assert_select "small", text: /#{@user.email}/
  end

  test "a user cannot view another user's trip" do
    other_user = User.create!(email: "another@example.com", password: "password")
    other_trip = other_user.trips.create!(title: "Private trip")

    get trip_path(other_trip)

    assert_response :not_found
  end
end
