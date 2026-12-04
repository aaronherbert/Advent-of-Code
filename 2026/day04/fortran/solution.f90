program main
  implicit none
  character(len=100000) :: line
  character(len=5000000) :: whole
  integer :: ios, l, n
  integer(kind=8) :: total
  total = 0
  n = 0
  do
    read(*,'(A)',iostat=ios) line
    if (ios /= 0) exit
    l = len_trim(line)
    if (l == 0) cycle
    total = total + minp(line(1:l), l)
    whole(n+1:n+l) = line(1:l)
    n = n + l
  end do
  print '(I0)', total
  print '(I0)', minp(whole(1:n), n)
contains
  integer function minp(s, n)
    character(len=*), intent(in) :: s
    integer, intent(in) :: n
    integer, allocatable :: stamp(:)
    character, allocatable :: val(:)
    integer :: p, i, r
    logical :: ok
    character :: c
    allocate(stamp(n), val(n))
    stamp = 0
    minp = n
    if (n == 0) then
      minp = 0
      return
    end if
    do p = 1, n
      ok = .true.
      do i = 1, n
        c = s(i:i)
        if (c == '?') cycle
        r = mod(i-1, p) + 1
        if (stamp(r) == p) then
          if (val(r) /= c) then
            ok = .false.
            exit
          end if
        else
          stamp(r) = p
          val(r) = c
        end if
      end do
      if (ok) then
        minp = p
        return
      end if
    end do
  end function minp
end program main
