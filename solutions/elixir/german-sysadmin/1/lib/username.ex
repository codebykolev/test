defmodule Username do
  def sanitize(username) do
    Enum.flat_map(username, fn code_point ->
      case code_point do
        n when n in 97..122 -> [n]
        n when n == 95 -> [n]
        # ä becomes ae
        n when n == 228 -> [?a, ?e]
        # ö becomes oe
        n when n == 246 -> [?o, ?e]
        # ü becomes ue
        n when n == 252 -> [?u, ?e]
        # ß becomes ss
        n when n == 223 -> [?s, ?s]
        _ -> []
      end
    end)
  end
end
