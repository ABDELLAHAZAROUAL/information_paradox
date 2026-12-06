program rn
		  
		  real*8 dt, t0, m0, q, f, sh, sb, sb0, sp, rp
		  real*8 km1, km2, km3, km4, m_tmp
		  integer i, k, N

		  ! constants
		  f  = 4.0 / 3.0
		  dt = 0.002
		  N  = 10000

		  do k = 1, 3
		     ! set charge q 
		     if (k == 1) then
			q = 0.3
			open(unit=10, file='rnq03.txt')
		     else if (k == 2) then
			q = 0.6
			open(unit=10, file='rnq06.txt')
		     else if (k == 3) then
			q = 0.9
			open(unit=10, file='rnq09.txt')
		     end if

		     ! initial conditions 
		     m0  = 1.0
		     t0  = 0.0
		     rp  = m0 + sqrt(m0**2 - q**2)
		     sb0 = rp**2 / 4.0

		     
		     do i = 1, N
			rp = m0 + sqrt(max(m0**2 - q**2, 0.0))
			sb = rp**2 / 4.0
			sh = f * (sb0 - sb)
			sp = min(sh, sb)

			! RK4
			km1 = -64.0 * max(m0**2 - q**2, 0.0)**2 / (m0 + sqrt(max(m0**2 - q**2, 0.0)))**6

			m_tmp = m0 + 0.5 * km1 * dt
			km2 = -64.0 * max(m_tmp**2 - q**2, 0.0)**2 / (m_tmp + sqrt(max(m_tmp**2 - q**2, 0.0)))**6

			m_tmp = m0 + 0.5 * km2 * dt
			km3 = -64.0 * max(m_tmp**2 - q**2, 0.0)**2 / (m_tmp + sqrt(max(m_tmp**2 - q**2, 0.0)))**6

			m_tmp = m0 + km3 * dt
			km4 = -64.0 * max(m_tmp**2 - q**2, 0.0)**2 / (m_tmp + sqrt(max(m_tmp**2 - q**2, 0.0)))**6

			write(10, *) t0, m0, sh, sb, sp
			
			m0 = m0 + (dt / 6.0) * (km1 + 2.0 * km2 + 2.0 * km3 + km4)
			t0 = t0 + dt
		     end do
		  end do
		end
