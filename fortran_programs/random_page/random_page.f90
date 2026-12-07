  program random_page

    integer k, m, n, d, big, i, j, l, s, info
    real*8 pi, u1, u2, r, s_val, s_sum, s_page, tr
    complex*16 g(64, 4096), a(64, 64), work(127)
    real*8 w(64), rwork(190)

    pi = 4.0d0 * atan(1.0d0)

    open(unit=10, file='random_page.txt')

    do k = 0, 12
       m   = 2**k
       n   = 4096 / m
       d   = min(m, n)
       big = max(m, n)

       s_sum = 0.0d0

       do s = 1, 200
    do j = 1, big
       do i = 1, d
          call random_number(u1)
          call random_number(u2)
          r = sqrt(-2.0d0 * log(1.0d0 - u1))
          g(i,j) = cmplx(r * cos(2.0d0 * pi * u2), r * sin(2.0d0 * pi * u2), 8)
       end do
    end do

    a(1:d, 1:d) = matmul(g(1:d, 1:big), conjg(transpose(g(1:d, 1:big))))

    tr = 0.0d0
    do i = 1, d
       tr = tr + real(a(i,i))
    end do
    a(1:d, 1:d) = a(1:d, 1:d) / tr

    call zheev('N', 'U', d, a, 64, w, work, 127, rwork, info)

    s_val = 0.0d0
    do i = 1, d
       if (w(i) > 0.0d0) s_val = s_val - w(i) * log(w(i))
    end do

    s_sum = s_sum + s_val
       end do

       s_sum = s_sum / 200.0d0

       s_page = 0.0d0
       do l = big + 1, d * big
    s_page = s_page + 1.0d0 / l
       end do
       s_page = s_page - (d - 1.0d0) / (2.0d0 * big)

       write(10, *) log(real(m, 8)), s_sum, s_page, log(real(d, 8))
    end do

  end
