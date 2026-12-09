defmodule CbServer do
  use GenServer
  def start_link, do: GenServer.start_link(__MODULE__, nil, name: __MODULE__)
  def init(_) do
    :wx.new()
    {:ok, nil}
  end
  def handle_call(:copy, _, state) do
    cb = :wxClipboard.get()
    res = :wxClipboard.open(cb)
    if res do
      obj = :wxTextDataObject.new(text: "from_genserver")
      :wxClipboard.setData(cb, obj)
      :wxClipboard.close(cb)
    end
    {:reply, res, state}
  end
end
CbServer.start_link()
Task.async(fn ->
  IO.inspect(GenServer.call(CbServer, :copy))
end) |> Task.await()
