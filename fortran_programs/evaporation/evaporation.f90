  program evaporation

    real*8 dt, t0, m0, pi, f, s0, sh, sb, sp
    real*8 km1, km2, km3, km4
    integer i, a, N

    ! constants (G = c = hbar = k_B = 1, M_0 = 1)
    pi = 4.0d0 * atan(1.0d0)
    f  = 4.0d0 / 3.0d0
    dt = 2.0d-5
    N  = 20000
    s0 = 4.0d0 * pi             ! S_0 = 4 pi M_0^2 with M_0=1

    do a = 1, 3
       if (a == 1) then
      open(unit=10, file='evaporation_1.txt')
         else if (a == 2) then

      open(unit=10, file='evaporation_2.txt')
         else if (a == 3) then
      open(unit=10, file='evaporation_3.txt')
         end if

       ! initial conditions
       m0 = 1.0d0
       t0 = 0.0d0

       do i = 1, N
    if (m0 < 0.05d0) exit

    ! entropies
    sb = 4.0d0 * pi * m0**2
    sh = f * (s0 - sb)
    sp = min(sh, sb)

    ! RK4
    km1 = -dble(a) / m0**2
    km2 = -dble(a) / (m0 + 0.5d0 * km1 * dt)**2
    km3 = -dble(a) / (m0 + 0.5d0 * km2 * dt)**2
    km4 = -dble(a) / (m0 + km3 * dt)**2

    write(10, *) t0, m0, sh / s0, sb / s0, sp / s0

    m0 = m0 + (dt / 6.0d0) * (km1 + 2.0d0 * km2 + 2.0d0 * km3 + km4)
    t0 = t0 + dt
       end do
    end do
  end
