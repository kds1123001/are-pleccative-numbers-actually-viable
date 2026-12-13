module pleccative_flow_mod
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
    private
    public :: dp, phi, inv_phi, gamma_curve, spectral_and_zd_metrics

    real(dp), parameter :: phi     = (1.0_dp + sqrt(5.0_dp)) / 2.0_dp
    real(dp), parameter :: inv_phi = (sqrt(5.0_dp) - 1.0_dp) / 2.0_dp

contains

    pure subroutine gamma_curve(t, a, b)
        real(dp), intent(in)  :: t
        real(dp), intent(out) :: a, b

        a = cos(t)
        b = sin(t)
    end subroutine gamma_curve

    pure subroutine spectral_and_zd_metrics(a, b, eig_max, eig_min, det_L, dist_zd)
        real(dp), intent(in)  :: a, b
        real(dp), intent(out) :: eig_max, eig_min, det_L, dist_zd

        real(dp) :: tr_L, disc, d1, d2

        tr_L  = 2.0_dp * a - b
        det_L = a**2 - a * b - b**2

        disc    = sqrt(max(0.0_dp, tr_L**2 - 4.0_dp * det_L))
        eig_max = 0.5_dp * (tr_L + disc)
        eig_min = 0.5_dp * (tr_L - disc)

        d1 = abs(a - phi * b) / sqrt(1.0_dp + phi**2)
        d2 = abs(a + inv_phi * b) / sqrt(1.0_dp + inv_phi**2)

        dist_zd = min(d1, d2)
    end subroutine spectral_and_zd_metrics

end module pleccative_flow_mod

program spectral_flow_pleccative
    use pleccative_flow_mod
    implicit none

    integer, parameter :: n_steps = 1000
    real(dp), parameter :: pi = acos(-1.0_dp)
    real(dp), parameter :: t_start = 0.0_dp, t_end = 2.0_dp * pi
    real(dp), parameter :: zd_tol = 5.0e-3_dp

    integer :: i, unit_csv, ios
    real(dp) :: dt, t, a, b, eig_max, eig_min, det_L, dist_zd

    open(newunit=unit_csv, file="output/spectral_flow.csv", status="replace", &
         action="write", iostat=ios)
    if (ios /= 0) then
        error stop "Failed to open output/spectral_flow.csv for writing."
    end if

    write(unit_csv, '(A)') "step,t,a,b,eig_max,eig_min,det_L,dist_zd"

    print '(A)', "=========================================================================="
    print '(A)', "  PLECCATIVE SPECTRAL FLOW & ZERO-DIVISOR TRAJECTORY (t in [0, 2*pi])"
    print '(A)', "=========================================================================="
    print '(A)', "  Near-Singular Zero-Divisor Crossings (dist_zd < 0.005):"
    print '(A)', "   Step      t (rad)         a(t)         b(t)      det(L)      dist_ZD"
    print '(A)', "--------------------------------------------------------------------------"

    dt = (t_end - t_start) / real(n_steps, dp)

    do i = 0, n_steps
        t = t_start + real(i, dp) * dt
        call gamma_curve(t, a, b)
        call spectral_and_zd_metrics(a, b, eig_max, eig_min, det_L, dist_zd)

        write(unit_csv, '(I0, 7(",", ES20.12))') &
            i, t, a, b, eig_max, eig_min, det_L, dist_zd

        if (dist_zd < zd_tol) then
            print '(I6, 5(1X, F12.6))', i, t, a, b, det_L, dist_zd
        end if
    end do

    close(unit_csv)

    print '(A)', "--------------------------------------------------------------------------"
    print '(A, I0, A)', "  Exported ", n_steps + 1, " trajectory points to output/spectral_flow.csv."
    print '(A)', "=========================================================================="

end program spectral_flow_pleccative