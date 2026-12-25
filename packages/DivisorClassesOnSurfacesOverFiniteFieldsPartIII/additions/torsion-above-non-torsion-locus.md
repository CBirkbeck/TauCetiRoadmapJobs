### 2.28 Torsion of cohomology above the non-torsion locus

Let `X` be a scheme whose underlying space is noetherian, `d ≥ 0`, and `A` an abelian sheaf on `X_ét`
whose stalks are torsion at every geometric point whose image in `X` has a closure of dimension `> d`.
Prove that `Hⁱ(X, A)` is torsion for every `i > d`; and that for `X` quasi-compact and quasi-separated
and `A` with torsion stalks at every geometric point, every `Hⁱ(X, A)` is torsion. Route: `A` with
torsion stalks is the filtered union of its subsheaves `A[m]`, cohomology commutes with filtered
colimits on quasi-compact quasi-separated `X` (§2.5) and `m` kills `Hⁱ(X, A[m])`. For the bound, the
kernel and cokernel of `A → V = A ⊗ ℚ` have torsion stalks, and `X`, every open of which is
quasi-compact, is quasi-separated, so it suffices that `Hⁱ(X, V) = 0` for `i > d` when `V` is a sheaf of
`ℚ`-vector spaces whose stalks vanish at the geometric points whose image has a closure of dimension
`> d`; induction on `d`, `V` being zero for `d < 0`. The support of a section of `V` over an affine étale
`U → X` is closed and its image has a closure of dimension `≤ d`, so `V` is the filtered union of its
subsheaves of sections supported over closed subsets of dimension `≤ d`, each the direct image of a sheaf
on such a subset (§2.11), and one may assume `dim X ≤ d`. Let `g : ⊔ Spec κ(ξ) → X` be the inclusion of
the finitely many generic points. On sheaves of `ℚ`-vector spaces `R^q g_* = 0` for `q > 0`: it is the
sheafification of `U ↦ H^q(U ×_X ⊔ Spec κ(ξ), −)` (§2.1, `higherDirectImage_iso_sheafify`), and for an
affine étale `U → X` each `U ×_X Spec κ(ξ)` is quasi-compact and étale over `κ(ξ)`, a finite disjoint
union of spectra of finite separable extensions, whose cohomology with coefficients in `ℚ`-vector spaces
vanishes in positive degrees (§2.15, `etale_galois_comparison`; Stacks, Lemma 59.57.6 (0DV3)), whether or
not the local rings of `X` are noetherian. So `Hⁱ(X, g_*g⁻¹V) = 0` for `i > 0`; `V → g_*g⁻¹V` is
bijective on the stalks at the geometric points over the generic points, so its kernel and cokernel
satisfy the hypothesis with `d − 1`, and the two long exact sequences give `Hⁱ(X, V) = 0` for `i > d`.

*Needs:* §2.1, §2.5, §2.11, §2.15.

**Checks.**
- For `X` the spectrum of a field and `d = 0`, `A = ℚ` gives `Hⁱ = 0` for `i > 0`.
- The bound `i > d` cannot be lowered: for `A = ℤ` on `Spec 𝔽_q` and `d = 0`, `H⁰ = ℤ` is not torsion.
- Torsion cannot be strengthened to vanishing: `H²(Spec 𝔽_q, ℤ) = H¹(Ẑ, ℚ/ℤ) = ℚ/ℤ` is torsion and
  nonzero.
