defmodule NameBadge do
  def print(id, name, department) do
    if id != nil && department != nil do
      "[#{id}] - #{name} - #{String.upcase(department)}"
    else
      if id == nil do
        if department == nil do
          "#{name} - OWNER"
        else
          "#{name} - #{String.upcase(department)}"
        end
      else
        "[#{id}] - #{name} - OWNER"
      end
    end
  end
end
