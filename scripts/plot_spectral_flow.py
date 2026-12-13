from pathlib import Path
import numpy as np
import matplotlib.pyplot as plt


def main():
    repo_root = Path(__file__).resolve().parent.parent
    output_dir = repo_root / "output"
    output_dir.mkdir(parents=True, exist_ok=True)

    csv_path = output_dir / "spectral_flow.csv"
    if not csv_path.exists() and Path("spectral_flow.csv").exists():
        csv_path = Path("spectral_flow.csv")

    data = np.genfromtxt(csv_path, delimiter=",", names=True)

    t = data["t"]
    a = data["a"]
    b = data["b"]
    eig_max = data["eig_max"]
    eig_min = data["eig_min"]
    det_L = data["det_L"]
    dist_zd = data["dist_zd"]

    sign_changes = np.where(np.diff(np.sign(det_L)) != 0)[0]
    crossing_indices = [
        idx if abs(det_L[idx]) < abs(det_L[idx + 1]) else idx + 1
        for idx in sign_changes
    ]

    phi = (1.0 + np.sqrt(5.0)) / 2.0
    inv_phi = 1.0 / phi

    fig = plt.figure(figsize=(13, 6.5), dpi=150)
    gs = fig.add_gridspec(2, 2, width_ratios=[1.05, 1.25], hspace=0.32, wspace=0.26)

    ax_plane = fig.add_subplot(gs[:, 0])
    ax_eig = fig.add_subplot(gs[0, 1])
    ax_dist = fig.add_subplot(gs[1, 1], sharex=ax_eig)

    lim = max(np.max(np.abs(a)), np.max(np.abs(b))) * 1.25
    b_grid = np.linspace(-lim, lim, 400)

    ax_plane.plot(
        phi * b_grid, b_grid, "--", color="#d62728", lw=1.4,
        label=r"ZD Ray $L_1: a = \phi b$"
    )
    ax_plane.plot(
        -inv_phi * b_grid, b_grid, ":", color="#ff7f0e", lw=1.6,
        label=r"ZD Ray $L_2: a = -\phi^{-1} b$"
    )

    sc = ax_plane.scatter(a, b, c=t, cmap="viridis", s=10, zorder=3, label=r"Curve $\gamma(t)$")
    cbar = fig.colorbar(sc, ax=ax_plane, fraction=0.046, pad=0.04)
    cbar.set_label(r"Parameter $t$ (rad)")

    ax_plane.scatter(
        a[crossing_indices], b[crossing_indices],
        color="#d62728", edgecolor="black", s=65, zorder=5,
        label="Zero-Divisor Crossings"
    )

    ax_plane.axhline(0, color="gray", lw=0.6, alpha=0.5)
    ax_plane.axvline(0, color="gray", lw=0.6, alpha=0.5)
    ax_plane.set_xlim(-lim, lim)
    ax_plane.set_ylim(-lim, lim)
    ax_plane.set_aspect("equal", adjustable="box")
    ax_plane.set_title(r"Pleccative Plane $\mathbb{P} = \mathbb{R} \oplus \mathbb{R}\psi$ & Zero-Divisor Cone")
    ax_plane.set_xlabel(r"Real Component $a(t)$")
    ax_plane.set_ylabel(r"Pleccative Component $b(t)$")
    ax_plane.legend(loc="upper right", fontsize=8.5, framealpha=0.92)
    ax_plane.grid(True, linestyle=":", alpha=0.4)

    ax_eig.plot(t, eig_max, color="#1f77b4", lw=1.8, label=r"$\lambda_{\max}(t)$")
    ax_eig.plot(t, eig_min, color="#2ca02c", lw=1.8, label=r"$\lambda_{\min}(t)$")
    ax_eig.axhline(0, color="black", lw=0.9, ls="--", alpha=0.7)

    for idx in crossing_indices:
        ax_eig.axvline(t[idx], color="#d62728", lw=0.9, ls=":", alpha=0.75)
        zero_eig = eig_max[idx] if abs(eig_max[idx]) < abs(eig_min[idx]) else eig_min[idx]
        ax_eig.scatter(t[idx], zero_eig, color="#d62728", edgecolor="black", s=45, zorder=5)

    ax_eig.set_title(r"Left-Regular Eigenvalue Flows $\mathrm{Spec}(L(\gamma(t)))$")
    ax_eig.set_ylabel("Eigenvalue")
    ax_eig.legend(loc="upper right", fontsize=9)
    ax_eig.grid(True, linestyle=":", alpha=0.4)

    ax_dist.plot(t, dist_zd, color="#9467bd", lw=1.8, label=r"$d_{\mathrm{ZD}}(\gamma(t))$")
    ax_dist.scatter(
        t[crossing_indices], dist_zd[crossing_indices],
        color="#d62728", edgecolor="black", s=45, zorder=5,
        label=r"Singular Crossings ($d_{\mathrm{ZD}} = 0$)"
    )

    for idx in crossing_indices:
        ax_dist.axvline(t[idx], color="#d62728", lw=0.9, ls=":", alpha=0.75)

    ax_dist.set_title("Euclidean Distance to Zero-Divisor Cone")
    ax_dist.set_xlabel(r"Parameter $t$ (rad)")
    ax_dist.set_ylabel(r"Distance $d_{\mathrm{ZD}}$")
    ax_dist.set_xlim(t[0], t[-1])
    ax_dist.set_ylim(bottom=-0.02)
    ax_dist.legend(loc="upper right", fontsize=9)
    ax_dist.grid(True, linestyle=":", alpha=0.4)

    fig.suptitle(
        r"Spectral Flow & Zero-Divisor Geometry in Pleccative Algebra ($\psi^2 = 1 - \psi$)",
        fontsize=13, fontweight="bold", y=0.98
    )

    plot_path = output_dir / "spectral_flow_plot.png"
    plt.savefig(plot_path, bbox_inches="tight")
    print(f"Saved figure to {plot_path}")
    plt.show()


if __name__ == "__main__":
    main()