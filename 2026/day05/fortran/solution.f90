program main
  implicit none
  integer, parameter :: i8 = 8
  character(len=200000) :: line, all
  integer :: ios, nb, i, j, k, n, lv, qh, qt
  integer :: typ(200)
  integer(i8) :: av(200)
  character(len=20) :: sa(200), sb(200)
  integer(i8), allocatable :: found(:), front(:), nxt(:)
  integer(i8) :: r, s1, s2
  logical :: ok
  logical :: vis(0:9999)
  integer, allocatable :: q(:)
  integer :: nf, nfr, nn
  character(len=200) :: t
  integer :: p, e, ia

  all = ''
  do
    read(*,'(A)',iostat=ios) line
    if (ios /= 0) exit
    all = trim(all)//' '//trim(line)
  end do
  nb = 0
  p = 1
  n = len_trim(all)
  do while (p <= n)
    if (all(p:p) == '[') then
      e = index(all(p:n), ']') + p - 1
      t = all(p+1:e-1)
      nb = nb + 1
      av(nb) = 0
      if (trim(t) == 'oct') then
        typ(nb) = 4
      else if (trim(t) == 'bksp') then
        typ(nb) = 5
      else if (t(1:1) == '*') then
        typ(nb) = 1; read(t(2:),*) av(nb)
      else if (t(1:1) == '/') then
        typ(nb) = 2; read(t(2:),*) av(nb)
      else if (index(t,'->') > 0) then
        typ(nb) = 3
        ia = index(t,'->')
        sa(nb) = t(1:ia-1)
        sb(nb) = trim(t(ia+2:))
      else
        typ(nb) = 0
        sa(nb) = trim(t)
        read(t,*) av(nb)
      end if
      p = e + 1
    else
      p = p + 1
    end if
  end do

  ! part 1
  allocate(found(2000000), front(2000000), nxt(2000000))
  nf = 1; found(1) = 0
  nfr = 1; front(1) = 0
  do lv = 1, 3
    nn = 0
    do i = 1, nfr
      do j = 1, nb
        call apply(front(i), j, r, ok)
        if (.not. ok) cycle
        do k = 1, nf
          if (found(k) == r) goto 10
        end do
        nf = nf + 1; found(nf) = r
        nn = nn + 1; nxt(nn) = r
10      continue
      end do
    end do
    front(1:nn) = nxt(1:nn)
    nfr = nn
  end do
  s1 = sum(found(1:nf))

  ! part 2
  vis = .false.
  allocate(q(10000))
  vis(0) = .true.; q(1) = 0; qh = 1; qt = 1
  s2 = 0
  do while (qh <= qt)
    ia = q(qh); qh = qh + 1
    s2 = s2 + ia
    do j = 1, nb
      call apply(int(ia,i8), j, r, ok)
      if (.not. ok) cycle
      if (r > 9999 .or. r < 0) cycle
      if (.not. vis(r)) then
        vis(r) = .true.; qt = qt + 1; q(qt) = int(r)
      end if
    end do
  end do
  print '(I0)', s1
  print '(I0)', s2

contains

  subroutine apply(v, b, res, good)
    integer(i8), intent(in) :: v
    integer, intent(in) :: b
    integer(i8), intent(out) :: res
    logical, intent(out) :: good
    character(len=40) :: s, o
    integer :: l, m, la, io, d, kk
    integer(i8) :: x, pw
    good = .true.
    res = v
    select case (typ(b))
    case (0)
      if (v == 0) then
        res = av(b)
      else
        if (v > 10_i8**12) then
          good = .false.; return
        end if
        res = v * 10_i8**len_trim(sa(b)) + av(b)
      end if
    case (1)
      if (v > 10_i8**12) then
        good = .false.; return
      end if
      res = v * av(b)
    case (2)
      res = v / av(b)
    case (3)
      write(s,'(I0)') v
      l = len_trim(s)
      la = len_trim(sa(b))
      o = ''
      m = 0
      kk = 1
      do while (kk <= l)
        if (kk + la - 1 <= l) then
          if (s(kk:kk+la-1) == sa(b)(1:la)) then
            o(m+1:m+len_trim(sb(b))) = trim(sb(b))
            m = m + len_trim(sb(b))
            kk = kk + la
            cycle
          end if
        end if
        m = m + 1
        o(m:m) = s(kk:kk)
        kk = kk + 1
      end do
      if (m == 0) then
        res = 0
      else
        read(o(1:m),*,iostat=io) res
        if (io /= 0) good = .false.
      end if
    case (4)
      x = v; res = 0; pw = 1; d = 0
      do while (x > 0)
        if (d >= 18) then
          good = .false.; return
        end if
        res = res + mod(x,8_i8) * pw
        pw = pw * 10; x = x / 8; d = d + 1
      end do
    case (5)
      res = v / 10
    end select
  end subroutine

end program main
