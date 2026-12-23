<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43469#issuecomment-7975659566 -->
Red team round 1 pass a (claude) of b42f57c

Verdict: needs_changes

**Source independence:** 17 passages compared with 16 sources, none shared beyond what the mathematics forces (the longest run, 13 words, is the one-line definition of CGHMP Definition 1.2 in §3.3); largest share KMOS07, 31 of 246 locators; contents compared with KMOS07: independent.

**Research link:** Layers 1–3 state the capacities and embedding functions used by Abbondandolo–Benedetti–Edtmair (2025), Haim-Kislev–Ostrover (2026) and McDuff–Siegel (2025); Layers 5–6 the fillings and merodromies of Casals–Gao (2024); Layers 8–10 the monopole groups and homotopy types of Konno–Lin–Mukherjee–Muñoz-Echániz (2026) and Kang–Park–Taniguchi (2026). Rests on the texts opened.

**Scope:** mainstream mathematics — headlines in Artstein-Avidan–Ostrover, IMRN 2014, Haim-Kislev, GAFA 29 (2019), and Kronheimer–Mrowka–Ozsváth–Szabó, Ann. of Math. 165 (2007). Venues taken from the README's references; only Manolescu, Geom. Topol. 7 (2003), verified from the journal header of its text.

1. **F01** (P2) §3.3 gives the filed name "has an infinite staircase" to a weaker notion, and the filed definition survives only under a name of the roadmap's own

   A later roadmap that cites §3.3 for "`c_X` has an infinite staircase" gets a predicate without an
   accumulation point, which is not the one the filed text specifies. The filed text (board issue
   41461, Layer 1, "Infinite staircase") defines the phrase by a bounded interval on which the graph is
   piecewise linear with infinitely many nonsmooth points, alternating up-sloping and horizontal
   pieces, the corners accumulating at one point `a_acc`; its Check 3 says that a function with
   finitely many corners on each bounded interval has no infinite staircase. In the first paragraph of
   §3.3 (README lines 528–534) the phrase is instead defined as "infinitely many non-smooth points"
   (CGHMP Definition 1.2, which I opened: CGHMP line 105), the filed definition is renamed
   "staircase-shaped", and the second Check (lines 538–540) says that the function of the filed
   Check 3 "can still have an infinite staircase", the opposite of the filed Check under the filed
   name. The filed definition is true and usable as it stands, so nothing forced the exchange; the
   wider notion is a legitimate added target, but by the rule on filed statements it stands beside the
   filed one and does not take its name. The name "staircase-shaped" is also attributed to MSi25 §1.2,
   which describes the zigzag of the ball's function (MSi25 lines 203–209) but does not use the term.

   The smallest repair is an exchange of names in §3.3 and nothing else: let "has an infinite
   staircase" be the filed definition (with `a_acc`, outer and inner corners as now), and state
   CGHMP's predicate beside it under a name that says whose it is (for instance "has an infinite
   staircase in the sense of CGHMP Definition 1.2: infinitely many non-smooth points"), with the
   sentence that the filed notion implies it. The Checks then read: the filed notion implies CGHMP's;
   the integer-cornered function has CGHMP's property and no infinite staircase (the filed Check 3);
   the model on `[1, 2)` has one, with `a_acc = 2` and limit `5/3` (recomputed:
   `1 + 1/2 + 1/8 + ⋯ = 1 + (1/2)/(1 − 1/4) = 5/3`). The Examples line of Layer 3 and the row for this
   section in the package's table of the filed text follow.

**Summary.** One finding (P2), a departure from the filed text in §3.3; two small corrections and
two format notes, none blocking. No stated result was found false: the two Lean theorems are true as
typed, every cited supplier section and pinned declaration exists where it is cited, and the
dependency and section checks are clean.

Source independence: 17 passages compared with 16 sources, none shared beyond what the mathematics forces (the longest run, 13 words, is the one-line definition of CGHMP Definition 1.2 in §3.3); largest share KMOS07, 31 of 246 locators; contents compared with KMOS07: independent.

Research link: Layers 1–3 state the capacities and embedding functions used by Abbondandolo–Benedetti–Edtmair (2025), Haim-Kislev–Ostrover (2026) and McDuff–Siegel (2025); Layers 5–6 the fillings and merodromies of Casals–Gao (2024); Layers 8–10 the monopole groups and homotopy types of Konno–Lin–Mukherjee–Muñoz-Echániz (2026) and Kang–Park–Taniguchi (2026). Rests on the texts opened.

Scope: mainstream mathematics — headlines in Artstein-Avidan–Ostrover, IMRN 2014, Haim-Kislev, GAFA 29 (2019), and Kronheimer–Mrowka–Ozsváth–Szabó, Ann. of Math. 165 (2007). Venues taken from the README's references; only Manolescu, Geom. Topol. 7 (2003), verified from the journal header of its text.

## C01 — The scaling Check of §2.5 stops one step short of `c_k(sA) = s² c_k(A)`

In the third Check of §2.5 (lines 459–460), `H_s(z) = s² H(z/s)` and `A_{H_s}(sx) = s² A_H(x)` are
right (for large `|z|`, `s² a |z/s|² = a|z|²`), but "which gives" the scaling of `c_k` also needs the
pseudo-index to be carried along: conjugating `h ∈ Γ_H` by `x ↦ sx` gives an element of `Γ_{H_s}`
that maps the sphere of radius `s` of `E⁺`, not `S⁺`, so `ind_{H_s}(sξ) = inf_h ind_FR(ξ ∩ h(s⁻¹S⁺))`.
That the sphere of radius `s⁻¹` gives the same pseudo-index as `S⁺` is a fact of Ekeland and Hofer's
theory, not a consequence of the two displayed identities. The conclusion is true and is among the
cited facts of the same section (each `c_k` is a relative capacity, EH90). Either add "together
with the independence of the pseudo-index of the radius of the sphere (EH90, cited)", or mark the
Check as resting on the cited conformality.

## C02 — "C¹ off finitely many times, with one-sided derivatives" does not give "Lipschitz" in the second Check of §2.1

The second Check of §2.1 (lines 286–287) infers that such a loop is Lipschitz. As an implication
this fails: `t ↦ t² sin(t⁻²)` is `C¹` off `t = 0` and has both one-sided derivatives at `0`, equal
to `0`, yet its derivative is unbounded near `0` and it is not Lipschitz there. What the Check needs
is absolute continuity, and the intended class has it: write "a loop that is `C¹` on each of
finitely many closed intervals covering a period" (derivative bounded on each piece, so Lipschitz),
which is the class the comparison with AAO14 Definition 2.6 is about.

## N01 — The Dependencies paragraph of Layer 10 names Layer 9, which no section of Layer 10 uses

§10.3 needs §§8.1–8.4 and 10.1–10.2, and §§10.1–10.2 need no section of this roadmap; "Layers 8–9"
(line 1842) would read more exactly as "Layer 8".

## N02 — The needs line of §1.1 lists HeegaardFloer §4.6f, but §1.1 only defines domains and a volume

If the citation is for the convention on balls and cylinders, Convention 1 already carries it;
otherwise the entry (line 105) can go.

## Declarations of `Suggested.lean`

| declaration | section and context | binders checked | README | result |
|---|---|---|---|---|
| `closedEllipsoid` (def) | Layer 1, no section variables | `{ι} [Fintype ι] (a : ι → ℝ)` | §1.1, finite positive `a` | body `Σ_j π‖z_j‖²/a_j ≤ 1`; for `n = 1`, `a = π`: the closed unit disc |
| `IsGeneralizedClosedCharacteristic` (structure) | section `ClosedCharacteristics`, `{ι} [Fintype ι]` | `K γ T`; six `Prop` fields, no data | §2.1 | on the unit disc, `γ = e^{2πit/T}`: `γ̇ = i·(2π/T)γ`, `v = (2π/T)γ`, `Re⟪v, y − γ⟫ ≤ 0` for `‖y‖ ≤ 1`; the reversed loop has `v = −(2π/T)γ`, which fails at `y = 0`: excluded |
| `closedCharacteristicAction` (def) | same | `γ T` | §2.1 | same loop: `−i·γ̇ = (2π/T)γ`, integrand `2π/T`, value `½·T·2π/T = π` |
| `ehzCapacity` (def) | same | `K` | §2.2 | `sInf` of the actions; on `Ē(a)` the set is contained in `{m a_j}` and bounded below by `min a_j > 0` |
| `exists_closedCharacteristicAction_eq_mul_of_closedEllipsoid` | same | `ha : ∀ j, 0 < a j` explicit; `hγ` | §2.1 | true: `γ̇ = s·J∇q(γ)`, `s ≥ 0`, `A = σ(T) = ∫₀ᵀ s`, `σ(T) > 0` by non-constancy and periodicity, `σ(T)/a_j ∈ ℤ` where `z_j(0) ≠ 0`; `ι` empty: the frontier is empty, vacuous |
| `ehzCapacity_closedEllipsoid` | same | `[Nonempty ι]`, `ha` | §2.2 | true: the circle of the least `a_j` has `s ≡ 1`, `T = a_j`, action `a_j`; `⨅ j, a j` over a finite nonempty type is the minimum |

The elaborated types of the six declarations were compared with these statements; none has lost a
binder its statement needs. Neither theorem follows from one library lemma (the first needs the
uniqueness of absolutely continuous solutions of `ż_j = (2πi s/a_j) z_j`); nothing is padding. The
three headline facts of the Summary: the ellipsoid value is stated; the gauge change of §8.4 and
the exclusion of §9.2 are named in the module docstring with the missing carriers, and the pins
bear that out (`TauCeti.SpinCStructure.halfSpinorBundle` is the rank-four bundle of `Spinᶜ(4)`).

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions 1–2 | `H = π‖z‖²` on `ℂ` | `X_H = (H_y, −H_x) = −2πi z`; `ω₀(1, i) = 1` | agree | none |
| Convention 5 | `∂_x` at `(0, 1, 0)` | `dz − y dx ↦ −1`; `dz − x dy ↦ 0` | agree with the pinned forms | none |
| 1.1 ellipsoid sequence, volume | `(1, 2)`; ball | `1, 2, 2, 3, 4, 4, …`; `⌈k/n⌉πr²`; `vol E(1, x) = x/2` | agree | none |
| 1.2 normalized ⇒ 1-normalized; the map `S` | finite `a`; `S = diag(2, ½)` | `m ≤ c(E(a)) ≤ m`; inradius `½`, `π ≤ π/4` false | agree | none |
| 1.4 the capacity `d` | bounded to bounded, to unbounded, unbounded to unbounded | `d(B) = π`, `d(Z) = 2π`, `d(E(a)) = min a_j`; a homeomorphism keeps boundedness | 1-normalized, not normalized | none |
| 1.5 radial Hamiltonian; annulus | `F = f(π‖z‖²)` | `X_F = 2πf′·(y∂_x − x∂_y)`, period `1/|f′| > 1`; `c_HZ(A) ≤ 4π` against `∞` | agree | none |
| 2.1 Checks | ball, ellipsoid, polydisc face, translation | `πr²`; `T`; `π`; `½⟨−J∮γ̇, v⟩ = 0` | agree | C02 |
| 2.2 sandwich; `P̄(π, π)` | `K_s ⊂ K′ ⊂ int K`, `K ⊂ int K″ ⊂ K_t` | `s²c ≤ c(int K) ≤ t²c`; `B⁴(1) ⊂ P(π, π) ⊂ Z(1)` gives `π` | agree | none |
| 2.3 Fadell–Rabinowitz index | free orbit; sphere of `ℂᵏ`; `S¹/(ℤ/2)` | `1`; `k`; `1` over `ℚ`, `∞` over `ℤ` | agree; GR24's convention is one less, as said | none |
| 2.4 `A₀` on a single mode | mode `k` | `−Jẋ = 2πk x`, `½∫ = πk‖x_k‖²` | agrees with §2.1 | none |
| 2.5 Checks | `c_k ≤ c_{k+1}`; monotone; scaling; ball; cylinder | `⌈k/n⌉ = ⌊(k+n−1)/n⌋`; cylinder `kπr²` from ellipsoids below and polydiscs above | agree | C01 |
| 3.1–3.2 | `X = E(1, 1)`; `P(1, 1)` | `√x ≤ c ≤ x`; `c_X(1) = 1/w`; ball volume `≤ ½ < 1` | agree | none |
| 3.3 | dyadic model; integer corners | limit `5/3`; outer corners `2 − 2^{−k−1}`, `k` even | agree | R01 |
| 3.4 | `N = 0`; scaling | `(ℂ^N, λω₀) ≅ (ℂ^N, ω₀)`; `c_{X×ℂ^{N+1}} ≤ c_{X×ℂ^N}` | agree | none |
| 4.1–4.3 | disc with `z^d`; twisting; `S¹ × S²`; unknot | `d`; `+Σ m_i d_i − Σ n_j e_j`; empty; one point | agree | none |
| 5.1–5.3 | standard unknot; triple point; zigzag | `y = ∓3x(1−x²)^{1/2}`, chord of length `2`, `f″ = −6`; lengths `1, 1, 2`; `tb − 1`, `rot ± 1`; degree `1 − 0 + 1 − 1 = 1`; `|t| = −2 rot` | agree | none |
| 5.4–5.5 | unknot; odd `|t|`; odd chord | `∂a = 1 + t⁻¹`; `∂(ta − at) = −t∂a − (∂a)t`; `[a, a] = 2a²`; `ε(t) = −1`, and `1` over `𝔽₂` | agree | none |
| 6.2 local model | `(1, 0)`; `|w| = ε`; balanced graphs | `ι_Xω₀ = dμ = 1`; period `πε`; `wind = −1` on `Ω₁`, `+1` on `Ω₂(s)`, one balancing `s` | agree | none |
| 6.3 | disc with two marked points; triple `(L, ∂L, P)` | `A_η = v₁/v₂`; `H₀(∂L, P) = 0` so the map is onto; rank `b + t − 1` | agree | none |
| 7.1–7.2 | `ℂⁿ`, `T*M`, `T*ℝ`, symplectization, open disc; triangle | flows `e^{t/2}z`, `e^t p`; minimum of `s` on a domain lies on its boundary with `∂_s` not outward; `dim R_{k+1} = k − 2`; `E = Σ_j (f_{j−1} − f_j)(x_j)` | agree | none |
| 8.2–8.5 | `e₁e₂e₃`; gauge change; variation; `S³ ⊔ S³` | `ω² = 1`; `¼∫h∧(2F₀ + dβ) = ½∫h∧F₀ = 2π²([u] ∪ c₁)[Y]`; `−½∫c∧F = ½⟨c, ∗F⟩`; circle of stabilizers | agree | none |
| 9.1–9.4 | two eigenvalues; normal operator; matrices | `ψ → φ₁` at `−∞`, `φ₂` at `+∞`; kernel `0`, cokernel of dimension one; compositions type-check (`C^s → C^u → C^o`); `im j ≅ ȞM/im i` | agree | none |
| 10.1–10.3 | linear flow; `V = ℝ`, `l = −1`; flat ball; `(S⁰, 1)` | `N/L ≃ (V⁻)⁺`; index `S¹`, desuspended `S⁰`; `D⁺(z^m v) = m z^{m−1}(ρ̂(e₁) + iρ̂(e₂))v = 0`; `H₋₁ = ℤ` | agree | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | HeegaardFloer §4.6f | yes | yes | the standard form `ω₀` of Convention 1 |
| 1.2 | HeegaardFloer §4.1 | yes | yes | its symplectic manifolds and symplectic forms, on which embeddings and capacities are defined |
| 1.3 | HeegaardFloer §4.6f | yes | yes | nonsqueezing cited for the normalization, not used in a proof; N02 |
| 1.4 | HeegaardFloer §4.6f | yes | yes | nonsqueezing, as in 1.3 |
| 1.5 | DGFloer §§6.0–6.1, 6.5 | yes | yes | the annulus value is a Check of its §6.5 |
| 1.5, 6.2 | HamiltonianReduction §§R1a.1, R1a.4 | yes | yes | |
| 2.1 | ConvexAnalysisAndDuality §3.7 | yes | yes | normal cone as the polar of the tangent cone |
| 2.1, 2.4 | DGFloer §§6.1, 6.4 | yes | yes | |
| 2.2 | DGFloer §§7.4–7.5 | yes | yes | `FC^{<b}`, the estimate with `c = 0`, the zero-energy part and `SH_*(D²ⁿ) = 0` are there |
| 2.3 | GeneralizedCohomology §5.7 | yes | in part | its Borel cochains are for `MU` and `Hℤ` with torus actions; the rational coefficients are singular cohomology of the Borel space (AlgebraicTopology §2.1) |
| 2.3, 4.1, 4.3, 8.2 | CharacteristicClasses §§2.2–2.3, 3.0 | yes | yes | §2.2 states the absolute obstruction cocycle; the relative class is §4.1's own |
| 2.3, 4.1–4.2, 6.2–6.3, 8.1 | AlgebraicTopology §§2.1, 2.6, 6.4–6.5 | yes | yes | |
| 4.2, 5.1, 6.1, 7.1 | ContactGeometry §§2.1, 4.1, 4.3, 5.3 | yes | yes | its `ω = −dλ`, as Convention 7 says |
| 4.2–4.3 | EmbeddedContactHomologyDictionary §§1.3, 1.4, 3.1 | yes, at its open head | yes | earlier in the merge order |
| 5.4 | DGAInfinity §1.1; SymplecticFieldTheory §§0.3, 0.5 | yes | yes | §0.3 is over `ℚ` with vanishing odd squares, as the Check says |
| 6.1–6.2 | CotangentLagrangian §§2.2, 4.7 | yes | yes | |
| 6.3, 8.3 | SmoothBundlesConnections §§B4.2, B5.2 | yes | yes | |
| 6.3 | ClusterAlgebras §§1.1–1.2 | yes | yes | |
| 7.1–7.2 | WrappedFukayaCategoriesDictionary §§1.1, 3.1, 4.1, 6.2 | yes | yes | its §1.1 has the two Checks the README quotes; §§5.1–5.3, 6.1–6.5 carry the brane and Floer complex notions |
| 7.1 | DGFloer §6.2 | yes | yes | |
| 7.2 | FukayaTheory §§2.1–2.2; HamiltonianFloerOperations §2.2; PseudoholomorphicCurveAnalysis §2.2; HeegaardFloer §5.2 | yes | yes | |
| 8.2, 8.4, 9.2, 10.3 | SpinGeometry §§3.1–3.3, 6.1, 6.3 | yes | yes | |
| 8.2, 10.3 | FourManifolds §4.1 | yes | yes | |
| 8.2 | SeibergWittenTheory §§1.2–1.4 | yes | yes | four-dimensional spinor bundles, Spinᶜ connections and the curvature normalization |
| 8.3 | SeibergWittenTheory §§1.2, 4.1, 4.3 | yes | yes | determinant bundle, Sobolev configurations and gauge group, the global slice in four dimensions |
| 8.4 | SeibergWittenTheory §1.4 | yes | yes | the curvature normalization |
| 8.5 | SeibergWittenTheory §10.1 | yes | yes | the parametrized real blowup of four-dimensional solution sets |
| 9.2 | SeibergWittenTheory §1.2 | yes | yes | |
| 9.2–9.3 | HeegaardFloer §§2.2, 2.4 | yes | yes | |
| 10.2 | GeneralizedCohomology §§2.4, 5.1 | yes | yes | |

The five statements the design planned for suppliers are written as sections of this roadmap
(§§4.1, 4.2, 8.1, 10.1, 10.2), each with a sentence saying where it belongs; no gap wording
remains. I searched the roadmaps on main and the open heads by object for each: the Conley index,
the Fadell–Rabinowitz index, Gromov width, Maslov potentials, merodromies, the Chern–Simons–Dirac
functional and the blown-up configuration space have no other owner; "relative Euler number" occurs
in SurfacesInFourManifolds §2.4 (normal bundles, as the README says) and in GraphManifolds §2.4 (a
different invariant, of Seifert pieces); MorseTheory cites Conley pairs for one handle statement
and defines no index.

Dependency check:

    depcheck: 86 roadmaps, 346 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
    sections: 0 finding(s) against 5cb86d7f30e5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 6 of 6, with their elaborated types; 2 theorems recomputed on the ball and on
  `Ē(1, 2)`; no sorry'd data, no `set_option`, no `lemma`, imports are four Mathlib modules.
- Targets read: all 39 numbered sections of Layers 1–10 with their Checks, the Conventions, the
  scope section and the supplier contracts.
- Locators verified in the cached texts: 77: AAO08 Theorem 1.3 and §2; AAO14 Lemma 2.4,
  Definition 2.6, Proposition 2.7; AK22 Introduction (definition of `c_SH`, the Corollary) and §11;
  HKO26 Definition 1.1; HK19 Definition 2.1; GR24 §1.2 and Theorem 1.2; CHLS07 §§2.1, 2.3.1, 3.2;
  CGHMP (1.1) and Definition 1.2; MSi25 (1.2.3) and §1.2; GH18 (1.3) and Theorem 1.1; ABE25 §1;
  Hut14 §§3.1–3.2 and Exercise 3.2; EN18 Remark 3.4, Example 3.5, Theorems 3.8 and 3.10; EHK16
  Definition 1.1; PT20 Definitions 4.7, 4.10 and Lemmas 4.11–4.13; CG24 Definition 4.1, §4.4,
  Remark 4.5; CW Theorem 1.1 and §1.2; KMOS07 §§2.4, 4.1–4.2, Propositions 2.6 and 3.1, Definitions
  4.4–4.6 and 4.12, Remark 4.5.1, Lemmas 4.10–4.11; LM18 Theorems 1.2.1, 3.5.1, 4.5.9 and 4.7.1, Definitions
  4.3.1, 4.3.3, 4.5.1, 4.5.7 and 4.5.8, Proposition 4.5.2, (49) and (54); Lin18 Definitions 1.1–1.2; KLMM26 Definitions 3.6 and 3.8, Remark 6.1; Man03
  Theorems 1 and 4, Proposition 4; Man16 Definition 2.7 and Lemma 3.6; KPT26 §4.1 and Definitions
  5.1–5.2.
- Checks tested: all 198 bullets, by the rows of the table above; none false, none vacuous (C01 and
  C02 concern a step of a derivation, not a value).
- Sibling citations checked: 23 rows above, covering 21 roadmaps and every cited section id; all
  exist, on main or, for EmbeddedContactHomologyDictionary, at its open head.
- Pinned declarations opened: 24 of Tau Ceti and 11 of Mathlib, each in the file the supplier
  contracts name.
- No process words, pull-request numbers, machine paths or extraction line numbers in the README or
  the Lean file.
- Filed text: 25 sections compared; departures: R01.

## Not verifiable

- EH90, FR78, Che02, HZ94 and KM07 are uncertified: the statements cited from them (the group
  `Γ_H`, Propositions 4 and 5 of EH90, the integral signs of KM07 Definition 22.1.3) were not read.
- KMOS07 was read in its arXiv version 2; whether the published article keeps the numbering the
  README cites (Definitions 4.4–4.6 and 4.12, Remark 4.5.1) was not checked.
- The printed page numbers given for CW and Man03 were not matched against the printed pages.
- No Lean was elaborated in this pass; the elaborated types are those supplied with the package.

## Questions for the author

- §6.3 states the merodromy on `H₁(L ∖ T, ∂L ∖ T)` with framings on boundary arcs, and the filed
  form (framings at the marked points, cycles in `H₁(L, T)`) as the pointed form with new points
  `P`. On each boundary circle the arcs and the marked points are equinumerous, so the two agree
  after relabelling; would a sentence saying so make the filed form readable without the detour?

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b42f57ca364f288d836eb2c94c3dd3af929ad767", "job": "RT-SymplecticContactAndFloerTopologyDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
