defmodule Payments do
  @moduledoc """
  Módulo simple para manejar pagos.
  """

  def create_payment(user, amount) do
    %{user: user, amount: amount, status: :pending}
  end

  def mark_paid(payment) do
    %{payment | status: :paid}
  end
end
