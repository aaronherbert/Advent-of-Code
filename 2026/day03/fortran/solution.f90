program main
  implicit none
  character(len=2048), allocatable :: lines(:)
  character(len=2048) :: buf
  logical, allocatable :: g(:,:)
  integer :: h, w, ios, x, y, a, b, n, amax, bmax
  integer(kind=8) :: p1, p2
  allocate(lines(5000))
  h = 0; w = 0
  do
    read(*,'(A)',iostat=ios) buf
    if (ios /= 0) exit
    n = len_trim(buf)
    if (n == 0) cycle
    h = h + 1
    lines(h) = buf
    if (n > w) w = n
  end do
  allocate(g(0:w-1,0:h-1))
  g = .false.
  do y = 0, h-1
    do x = 0, len_trim(lines(y+1))-1
      g(x,y) = (lines(y+1)(x+1:x+1) == '#')
    end do
  end do
  p1 = 0; p2 = 0
  do y = 0, h-1
    do x = 0, w-1
      if (.not. g(x,y)) cycle
      bmax = min(x, h-2)
      do b = 0, bmax
        amax = min(w-1-x, h-1-y-b)
        do a = 1, amax
          if (g(x+a,y+b) .and. g(x+a-b,y+b+a) .and. g(x-b,y+a)) then
            p2 = p2 + 1
            if (b == 0) p1 = p1 + 1
          end if
        end do
      end do
    end do
  end do
  print '(I0)', p1
  print '(I0)', p2
end program main
