package data_access

default allow = false

# Example: viewer role can read dim tables; analyst can read facts; ops can read everything
allow {
  input.role == "viewer"
  startswith(input.resource, "dim_")
}
allow {
  input.role == "analyst"
  (startswith(input.resource, "dim_") ; startswith(input.resource, "fct_"))
}
allow {
  input.role == "ops"
}
