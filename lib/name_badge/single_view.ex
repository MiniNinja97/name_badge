defmodule NameBadge.SingleView do
  alias NameBadge.Display
  alias NameBadge.Layout
  alias NameBadge.Battery
  alias NameBadge.Wifi

  @state %{counter: 0}

  def init() do
    render(@state)
  end

  def handle_button(:up, state) do
    new_state = %{state | counter: state.counter + 1}
    render(new_state)
    new_state
  end

  def handle_button(:down, state) do
    new_state = %{state | counter: state.counter - 1}
    render(new_state)
    new_state
  end

  def handle_button(_btn, state), do: state

  def render(state) do
    Display.clear()

    Layout.text(20, 20, "Single View", size: :large)
    Layout.text(20, 60, "Counter: #{state.counter}")

    Battery.draw(5, 120)
    Wifi.draw(200, 120)

    Display.update()
  end
end
