program main
  implicit none
  character(len=4000000) :: buf
  integer :: ios, i, n, c, p, d, k
  integer(kind=8) :: cnt(0:5), t1, t2, total

  cnt = 0
  t1 = 0
  p = 0
  total = 0
  do
    read(*,'(A)',iostat=ios) buf
    if (ios /= 0) exit
    n = len_trim(buf)
    do i = 1, n
      c = index('roygbv', buf(i:i)) - 1
      if (c < 0) cycle
      d = mod(c - p + 6, 6)
      if (d == 0) d = 6
      t1 = t1 + d
      p = c
      cnt(c) = cnt(c) + 1
      total = total + 1
    end do
  end do

  t2 = 0
  p = 0
  do i = 1, total
    do d = 6, 1, -1
      k = mod(p + d, 6)
      if (cnt(k) > 0) then
        cnt(k) = cnt(k) - 1
        t2 = t2 + d
        p = k
        exit
      end if
    end do
  end do

  print '(I0)', t1
  print '(I0)', t2
end program main
