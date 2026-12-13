module pleccative_algebra
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
    private
    public :: dp, plec, operator(+), operator(-), operator(*), left_matrix, norm_det

    type :: plec
        real(dp) :: a = 0.0_dp
        real(dp) :: b = 0.0_dp
    end type plec

    interface operator(+)
        module procedure add_plec
    end interface

    interface operator(-)
        module procedure sub_plec
    end interface

    interface operator(*)
        module procedure mul_plec
    end interface

contains

    pure function add_plec(x, y) result(res)
        type(plec), intent(in) :: x, y
        type(plec) :: res
        res%a = x%a + y%a
        res%b = x%b + y%b
    end function add_plec

    pure function sub_plec(x, y) result(res)
        type(plec), intent(in) :: x, y
        type(plec) :: res
        res%a = x%a - y%a
        res%b = x%b - y%b
    end function sub_plec

    pure function mul_plec(x, y) result(res)
        type(plec), intent(in) :: x, y
        type(plec) :: res
        res%a = x%a * y%a + x%b * y%b
        res%b = x%a * y%b + x%b * y%a - x%b * y%b
    end function mul_plec

    pure function left_matrix(x) result(M)
        type(plec), intent(in) :: x
        real(dp) :: M(2, 2)
        M(1, 1) = x%a
        M(1, 2) = x%b
        M(2, 1) = x%b
        M(2, 2) = x%a - x%b
    end function left_matrix

    pure function norm_det(x) result(d)
        type(plec), intent(in) :: x
        real(dp) :: d
        d = x%a**2 - x%a * x%b - x%b**2
    end function norm_det

end module pleccative_algebra

program verify_pleccative
    use pleccative_algebra
    implicit none

    type(plec) :: one, psi, lhs, rhs, x, y, z, zd1, zd2, zd_prod
    real(dp) :: Lx(2,2), Ly(2,2), Lxy(2,2), prod_M(2,2), Lpsi(2,2)
    real(dp) :: phi, trace_psi, det_psi, disc, eig1, eig2, err
    real(dp) :: r(6)
    integer :: i

    one = plec(1.0_dp, 0.0_dp)
    psi = plec(0.0_dp, 1.0_dp)
    phi = (1.0_dp + sqrt(5.0_dp)) / 2.0_dp

    print '(A)', "============================================================"
    print '(A)', "  PLECCATIVE ALGEBRA COMPUTATIONAL VERIFICATION (FP64)"
    print '(A)', "============================================================"

    lhs = (psi * psi) + psi - one
    err = hypot(lhs%a, lhs%b)
    print '(A, ES12.4)', "1. Minimal Polynomial Error |psi^2 + psi - 1| : ", err

    err = 0.0_dp
    do i = 1, 1000
        call random_number(r)
        r = (r - 0.5_dp) * 20.0_dp
        x = plec(r(1), r(2))
        y = plec(r(3), r(4))
        z = plec(r(5), r(6))

        lhs = (x * y) * z
        rhs = x * (y * z)
        err = max(err, hypot(lhs%a - rhs%a, lhs%b - rhs%b))

        Lx = left_matrix(x)
        Ly = left_matrix(y)
        Lxy = left_matrix(x * y)
        prod_M = matmul(Lx, Ly)
        err = max(err, maxval(abs(Lxy - prod_M)))
    end do
    print '(A, ES12.4)', "2. Max Associativity & Homomorphism Error     : ", err

    zd1 = plec(phi, 1.0_dp)
    zd2 = plec(1.0_dp - phi, 1.0_dp)
    zd_prod = zd1 * zd2
    print '(A, F12.8)',  "3. Zero-Divisor 1 Det (phi + psi)             : ", norm_det(zd1)
    print '(A, F12.8)',  "   Zero-Divisor 2 Det ((1-phi) + psi)         : ", norm_det(zd2)
    print '(A, ES12.4)', "   Product Norm |(phi + psi)((1-phi) + psi)|  : ", hypot(zd_prod%a, zd_prod%b)

    Lpsi = left_matrix(psi)
    trace_psi = Lpsi(1,1) + Lpsi(2,2)
    det_psi   = Lpsi(1,1)*Lpsi(2,2) - Lpsi(1,2)*Lpsi(2,1)
    disc      = sqrt(trace_psi**2 - 4.0_dp * det_psi)
    eig1      = 0.5_dp * (trace_psi + disc)
    eig2      = 0.5_dp * (trace_psi - disc)

    print '(A)',         "4. Spectrum of Left-Regular Operator L(psi):"
    print '(A, F12.8, A, F12.8, A)', "   Eigenvalue 1 = ", eig1, "  (Expected 1/phi = ", 1.0_dp/phi, ")"
    print '(A, F12.8, A, F12.8, A)', "   Eigenvalue 2 = ", eig2, "  (Expected -phi  = ", -phi, ")"
    print '(A)', "============================================================"

end program verify_pleccative