program n_body_skeleton
  implicit none

  ! Educational Fortran skeleton for astronomy numerical modeling.
  ! Extend with gravitational force calculations and numerical integration.

  integer, parameter :: n = 2
  real(8) :: x(n), y(n), vx(n), vy(n), mass(n)

  x = (/ 0.0d0, 1.495978707d11 /)
  y = (/ 0.0d0, 0.0d0 /)
  vx = (/ 0.0d0, 0.0d0 /)
  vy = (/ 0.0d0, 2.9780d4 /)
  mass = (/ 1.98847d30, 5.972d24 /)

  print *, "Bodies loaded:", n
  print *, "Extend this skeleton with force calculation and integration."
end program n_body_skeleton
