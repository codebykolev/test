defmodule Username do
  def sanitize(username) do
    Enum.flat_map(username, fn code_point ->
      case code_point do
        n when n in ?a..?z -> [n]
        n when n == ?_ -> [n]
        n when n == ?ä -> [?a, ?e]
        n when n == ?ö -> [?o, ?e]
        n when n == ?ü -> [?u, ?e]
        n when n == ?ß -> [?s, ?s]
        _ -> []
      end
    end)
  end
end
