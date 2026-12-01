program main
  implicit none
  integer(kind=8), allocatable :: a(:), b(:), t(:), v(:), c(:)
  integer(kind=8) :: x, p1, p2
  integer :: n, cap, ios, i, k, m, w, lo, mid, hi, ia, ib, o, j, best
  character(len=256) :: line
  logical, allocatable :: used(:)

  cap = 1024
  allocate(a(cap))
  n = 0
  do
    read(*,'(A)',iostat=ios) line
    if (ios /= 0) exit
    if (len_trim(line) == 0) cycle
    read(line,*,iostat=ios) x
    if (ios /= 0) cycle
    if (n == cap) then
      allocate(t(cap*2))
      t(1:n) = a(1:n)
      call move_alloc(t, a)
      cap = cap*2
    end if
    n = n + 1
    a(n) = x
  end do

  allocate(b(n))
  w = 1
  do while (w < n)
    lo = 1
    do while (lo <= n)
      mid = min(lo+w-1, n)
      hi = min(lo+2*w-1, n)
      ia = lo; ib = mid+1; o = lo
      do while (ia <= mid .or. ib <= hi)
        if (ib > hi) then
          b(o) = a(ia); ia = ia+1
        else if (ia > mid) then
          b(o) = a(ib); ib = ib+1
        else if (a(ia) <= a(ib)) then
          b(o) = a(ia); ia = ia+1
        else
          b(o) = a(ib); ib = ib+1
        end if
        o = o+1
      end do
      lo = lo + 2*w
    end do
    a(1:n) = b(1:n)
    w = w*2
  end do

  allocate(v(n), c(n))
  m = 0
  i = 1
  do while (i <= n)
    j = i
    do while (j < n)
      if (a(j+1) /= a(i)) exit
      j = j+1
    end do
    m = m+1
    v(m) = a(i)
    c(m) = j-i+1
    i = j+1
  end do

  allocate(used(m))
  used = .false.
  p1 = 1
  do k = 1, min(3,m)
    best = 0
    do i = 1, m
      if (.not. used(i)) then
        if (best == 0) then
          best = i
        else if (c(i) > c(best)) then
          best = i
        end if
      end if
    end do
    used(best) = .true.
    p1 = p1 * v(best)
  end do

  used = .false.
  p2 = 1
  do k = 1, min(3,m)
    best = 0
    do i = 1, m
      if (.not. used(i)) then
        if (best == 0) then
          best = i
        else if (c(i) < c(best)) then
          best = i
        end if
      end if
    end do
    used(best) = .true.
    p2 = p2 * v(best)
  end do

  print '(I0)', p1
  print '(I0)', p2
end program main
