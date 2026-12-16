<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36219#issuecomment-7775945788 -->
Red team round 1 pass a (claude) of 3e4d34e

Verdict: needs_changes

**Source independence:** about 27 passages compared with 12 sources, none shared beyond formulas and definitions that can be written one way (Fre99 Definition 1.37 is the closest, three short clauses); largest share SZ24, 31 of 154 citations by key; contents compared with SZ24 (its sections 1–7: introduction, preliminaries, regular region, two singularity sections, classification, questions): independent, the roadmap's Layers 0, 3, 4 and 5 draw on SZ24 §2.4, §3.1.1, §6.4 and §3.2 in a different order and with other sources between them.

**Research link:** Layer 4 is the vocabulary of the classification of gravitational instantons (Sun–Zhang 2024, Theorem 1.2) and of the Torelli theorems of Chen–Viaclovsky–Zhang 2024; Layer 7 that of Kottke–Rochon's L²-cohomology of the Nakajima metric and monopole moduli spaces. Rests on the README's Downstream consumers and on SZ24, CVZ24, KR24 as read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The reason `Suggested.lean` gives for not stating the Gibbons–Hawking theorem is false at the pin: Tau Ceti has smooth principal bundles with connection forms and their curvature

   The module docstring of `packages/HyperkahlerAndQuaternionKahlerGeometryDictionary/Suggested.lean`
   (lines 38–40) says the Gibbons–Hawking construction of §3.1 is not statable because "the pins have
   topological principal bundles (`TauCeti.PrincipalBundle`) but no smooth principal circle bundle with
   a connection 1-form". An implementer who believes this will rebuild connections on circle bundles,
   and the README's third summary theorem (the triple `dx_i ∧ θ + V dx_j ∧ dx_k` is closed exactly when
   `dθ = ∗dV`) stays out of the acceptance test on a ground that does not hold.

   At the pinned Tau Ceti, `TauCeti/Geometry/Manifold/FiberBundle/Principal/Connection.lean` declares
   `TauCeti.PrincipalBundle.IsConnectionForm` (a smooth Lie-algebra-valued one-form on the charted
   total space `TauCeti.ManifoldTotalSpace G P` of a smooth principal bundle, with `A(ξ♯) = ξ` and
   `R_g^*A = Ad(g⁻¹) ∘ A`) and proves `TauCeti.PrincipalBundle.exists_isConnectionForm`;
   `TauCeti/Geometry/Manifold/DifferentialForm/Gauge/Curvature.lean` declares `TauCeti.gaugeCurvature`
   (`F_A = dA + ½[A ∧ A]`), and `TauCeti/Geometry/Manifold/FiberBundle/Principal/Curvature.lean` proves
   that it is horizontal and equivariant. Mathlib's `Circle` is a Lie group
   (`Mathlib/Geometry/Manifold/Instances/Sphere.lean`). The same folder has `Gauge`, `Pullback`,
   `Quotient` and `TensorialForm` files. So the carriers of the closedness statement of §3.1 (a smooth
   principal `Circle`-bundle over an open set of `ℝ³`, a connection form, pulled-back coordinate forms,
   `TauCeti.SmoothForm.IsClosed`) are present.

   The smallest repair has two parts. (a) In `Suggested.lean`, either state the closedness criterion of
   §3.1 on these carriers (for a smooth principal `Circle`-bundle with `IsConnectionForm θ` and a
   smooth positive `V`: the three forms are closed iff `dθ` is the pullback of `∗dV`), or, if a first
   attempt shows that a piece is still missing (for instance the identification of the Lie algebra of
   `Circle` with `ℝ` under which `θ(∂_φ) = 1`, or the metric `V g + V⁻¹θ²` as a Riemannian structure
   on the total space), replace the sentence by one that names that piece exactly. I ran no Lean, so I
   do not claim the statement elaborates in a few lines; I claim that the stated reason is false.
   (b) In the README, §3.1 and §7.2 rest on SmoothBundlesConnections B3.1 and B4.1 only; add the
   pinned declarations above to "From Tau Ceti" for 3.1, 3.2 and 7.2 (and to the two `*Needs:*`
   lines), so that the plan builds on them rather than beside them. The README sentence "How it sits
   in Tau Ceti" may then say that connection forms and curvature on principal bundles are in Tau Ceti.

One finding (P2), four small corrections, one format note. The mathematics of the README, of the
three Lean theorems and of the supplier addition survived every instance I computed; the finding
concerns what `Suggested.lean` says the pinned library lacks.

## C01 — The docstring's account of the pinned quotient theorem is narrower than the library

Lines 32–37 of `Suggested.lean` say the pins build the quotient by a free proper action "only for a
single equivariant moment map". The pin also has the general theorem: `orbitRelQuotientChartedSpace`
in `TauCeti/Geometry/Manifold/GroupAction/Quotient.lean` charts `M ⧸ G` for every free proper smooth
action of a finite-dimensional Lie group on a boundaryless manifold (the library's own docstrings
call it `ProperSMul.orbitRelQuotientChartedSpace`). The reason that remains true, and suffices, is
the last clause: the level of the triple carries no group action at the pins. Reword the sentence
to say that, and cite the general quotient in §2.2 beside SmoothBundlesConnections B1.4.

## C02 — Two statements about the ALG* comparison and the quaternion-Kähler bundle are attributed to sources that do not make them

In §4.6 (line 745) the comparison with SZ24, Definition 6.12, says its potential `2ν·log r` is
"over a circle factor of length 1 so that the bundle has degree 2ν". SZ24 line 2058 gives
`V = k·log r` on `S¹ × ℝ² ∖ K` and fixes no length for the circle; length 1 is the README's (correct)
inference from requiring degree `k`. Say "taking the circle of length 1, the length for which `k` is
the degree". In §6.2 (line 1020), "Define Q on ℍH^m as the span of the right multiplications by
i, j, k … (Hum26 §2.3.2)": Hum26 line 636–645 only says that locally three almost complex structures
exist and that their span is a global bundle; it has no ball model and no right multiplications. Cite
Hum26 for the bundle `Q` and its metric, and give the right-multiplication description as this
roadmap's. Likewise in §6.1 the clause "parallel" of the definition is not in Hum26 §2.3.2; it rests
on Sal82 and Bes87 alone, which the References say are cited only "beside an open witness".

## C03 — The scaling Check of §0.2 needs c > 0

Line 206–207: "cω has matrix c²Q … g_(cω) = c g_ω". For `c = −1` the matrix is `Q` again and
`g_(−ω) = g_ω`, not `−g_ω`; the Independence bullet above it has the right factor `|det A|^(1/3) = |c|`.
Write `|c|`, or "for c > 0".

## C04 — Two fields of `IsHyperkahler` and one hypothesis of the criterion are consequences of the others

In `Suggested.lean`, `inner_apply_apply₃` follows from `inner_apply_apply₁`, `inner_apply_apply₂` and
`apply_apply` (`⟨J₁J₂u, J₁J₂v⟩ = ⟨u, v⟩`), and `parallel₃` from `parallel₁`, `parallel₂` and
`apply_apply` by the product rule; `h₃` in `isHyperkahler_iff_isClosed_kahlerTwoForm` likewise. They
are harmless (and `h₃` is needed to name the third Kähler form), but the README could say in one
clause of §1.1 that orthogonality and parallelism of K follow from those of I and J.

## N01 — `Suggested.lean` line 95 exceeds 100 characters

The docstring line beginning "three Kähler forms" runs to about 107 characters.

## Suggested.lean declarations

| declaration | section and context | instances computed | result |
|---|---|---|---|
| `IsHyperkahler` (structure, Prop) | Hyperkahler; `E H M`, `IsManifold I ∞ M`, metric instances explicit | flat ℍ with (I, J, K): all fields hold; (I, J, −K): `apply_apply` fails (IJ = K ≠ −K); `f·g_Euclid` on ℝ⁴: `parallel` fails | determines the object; binders all present in the elaborated type |
| `isHyperkahler_iff_isClosed_kahlerTwoForm` | same; no `T2Space` | (⇒) is the pinned `SmoothAlmostComplexStructure.hom_eq_zero_iff_isClosed_and_nijenhuis_eq_zero` three times; (⇐) needs the README route (kernel of `σ = ω₂ + iω₃` is `T^(0,1)`, `dσ(X, Y, Z) = −σ([X, Y], Z)`); dim E ∈ {0, 1, 2, 3}: no triple with `J₁J₂ = J₃` unless E = 0, statement vacuous or trivial; conformally flat S⁴ ∖ pt: both sides false | true; not one tactic |
| `IsHyperkahler.ricciTensor_eq_zero` | same; `T2Space M` in signature (required by `CovariantDerivative.ricciTensor`) | flat ℍ: 0 = 0; S² Ricci-form identity: `ρ(e₁, Ie₁) = 1`, `Σ⟨R(e₁, Ie₁)e_l, Ie_l⟩ = −2`, factor −½; trace argument `tr(IA) = tr(J⁻¹IAJ) = −tr(IA)` | true |
| `ADHMData` | ADHM; `n r : Type*`, `Fintype` | n or r empty: a structure of empty matrices | fine |
| `ADHMData.unitaryAction` | `DecidableEq n` | g = 1 gives x; `star g = g⁻¹` | matches README |
| `ADHMData.realMoment` | | n = r = 1: `(2i)⁻¹(|i|² − |j|²)`; sign checked against `d⟨μ, ξ⟩ = ι_ξ ω_I` with `⟨X, Y⟩ = −tr XY` on each of B, i, j separately (each gives `Im tr(…)` on both sides) | matches README; skew-Hermitian |
| `ADHMData.eq_one_of_unitaryAction_eq` | | compression to `V' = im(g − 1)`: commutators trace 0, `P i = 0`, `j P = 0`, so `0 = t·dim V'`; t = 0: diagonal commuting pair has torus stabiliser (hypothesis needed); n empty: `g = 1` trivially | true |

I compared each elaborated type with its README statement; no section binder is lost.

## Adversarial pass (README targets; values computed)

| statement | instances | values | result |
|---|---|---|---|
| Conventions, Kähler forms | ℍ, `ω_A(u, v) = ⟨Au, v⟩` | `ω_I = e⁰¹ + e²³`, `ω_J = e⁰² − e¹³`, `ω_K = e⁰³ + e¹²`; right triple `e⁰¹ − e²³`, `e⁰² + e¹³`, `e⁰³ − e¹²` | as stated |
| Conventions, σ | `σ(Iu, v)` | `−ω_K + iω_J = iσ` | as stated |
| Conventions, moment map | `q ↦ qe^(it)` | `dμ_a(v) = Re(i q̄ e_a v)`, `μ(1) = (−½, 0, 0)`, `|μ| = ½|q|²` | as stated |
| Conventions, GH witness | q = 1 | `dy = (dx₀, dx₃, −dx₂)`, `θ = dx₁`, volume form `+dx⁰¹²³`, triple = (ω_I, ω_J, ω_K) | as stated |
| Conventions, curvature norm, 𝔰𝔲(2) norm | Sⁿ; `diag(i, −i)` | `2n(n − 1)`, 24 and 6; norm 1 against √2 | as stated |
| 0.1 | `(ω_K♭)⁻¹ω_J♭ = −KJ = I` and cyclic; (I + J)² | I, J, K; −2 | as stated |
| 0.2 | (ω_I, ω_J, ω_J + ω_K); Aω | det Q = 1, `|ω_J + ω_K|² = 4`; `|det A|^(1/3)` | as stated; C03 |
| 1.1–1.3 | (I, J, −K); `f·` standard on ℝ⁴; A = diag(1, 1, −1) | not a structure; not closed, Ric = 3g; determinant −1 fails | as stated |
| 2.1 | circle on ℍ at q = 1, v = j; `𝔤 ⊗ ℍ`; left circle | `dμ(j) = k = (0, 0, 1)`; all four terms of `d⟨μ₁, ξ⟩` and of `d⟨μ₂, ξ⟩` match `ω_I`, `ω_J`; `μ_ℂ = [α, β]`; `−½|q|²` | as stated |
| 2.2 | circle on ℍ², ζ = 0 | level `{(q, qju)}`, action `u ↦ ue^(2it)`, slice `(q, qj)` horizontal (`⟨vj, qji⟩ = −⟨v, qi⟩`), metric `2|dq|²` on ℍ/±1; dimensions 4n − 3d, 4n − 4d | as stated |
| 3.1 | V = 1/(2r); F = −∗dV | flux −2π, Chern number −1; `dω_i = 2dx_i ∧ ∗dV`; anti-self-dual triple closed | as stated |
| 3.2 | metric near a centre | `g = (1 + 2rh)(g₀ − P₀) + (1 + 2rh)⁻¹(P₀ + 2⟨qi, dq⟩α + |q|²α²)`, singular terms cancel to `−⟨qi, dq⟩²(2h + |q|²h²)/(1 + 2rh)`; Taub–NUT volume `(8π²λ/3)ρ³` | as stated |
| 4.2 | test metric on ℝ⁴; composition | `2(1 + |x|²)^(−1/2) ≥ |x|⁻¹` for |x| ≥ 1; constants `c^(δ+k)` | as stated |
| 4.4 | k > 2 and k < 2; right multiplication by j | curvature `±n·∗d(1/(2|x|)) = ∗d((k − 2)/|x|)`; `(qj)i(qj)‾ = −qiq̄`, `R_j^*θ₀ = −θ₀`, `j² = −1` in the group; order `4|k − 2|` | as stated |
| 4.5 | `q = U + Vj` | triple = (ω_I, ω_J, ω_K); eight values of β | as stated |
| 4.6 | σ's, ι, Θ | `σ₂σ₁ = σ₃^(2ν)σ₁σ₂` (shift 4π²), `dΘ = (ν/π)dθ₁ ∧ dθ₂ = ∗dV`, `ισ₂ι⁻¹ = σ₃^ν σ₂⁻¹`, `ι² = σ₁`, `ι^*Θ = −Θ`; V(R) = 1; torus area 4π², volume `2π³ρ²V`; SZ24 rescaling gives `κ₀ = −(ν/π) log 2π` | as stated; C02 |
| 4.7–4.9 | GH with V ≡ 1; ALH*; growth | coordinates (−x₂, x₁, φ) give the ALH triple; flux 2πb, distance `(2/3)(2πb/A)^(1/2) z^(3/2)`, volume `2π²bρ²`; exponents 4, 3, 2, 2, 1, 4/3 | as stated |
| 5.1–5.2 | `F = z³/6`; (x, y + x²); blocks (0, −1, 1, 0); cone | curvature `1/(2y³)`; Δ = 2; `τ = −1/τ̃`; rotation by 2πβ | as stated |
| 6.1–6.2 | flat ℍ² twisted by `exp(x₀X)`; m = 1; Ricci | `[X, L_j] = L_k` on the first factor only; `|dx|²/(1 − |x|²)²`, curvature −4; `−(12 + 4m − 4) = −4(m + 2)` | as stated |
| 7.1 | J² ; non-empty level; t < 0 map | `J² = −1`; diagonal entries `|c|² − |b₁|²`, `|b_(m−1)|² − |b_m|²`, `|b_(n−1)|²` all equal t; `μ_ℂ ↦ μ_ℂ*`, `μ_ℝ ↦ −μ_ℝ` | as stated |
| 7.2–7.3 | charge-one solution on the x₃-axis, r large; circle at t = π | `F₁₂ = −t₃/r² = (i/2)σ₃/r²` and `∇₃Φ = (i/2)σ₃/r²`; action `4π`; `e^(πΦ) = −1` at infinity | as stated |
| Addition 5.8 | Killing form; bracket | `B = 4(m + 2) Re tr`, `Re tr(Y_v²) = 2|v|²`; `Re tr([Y_v, Y_w]²) = −2 − 6|v*w|²`, curvature `−1 − 3|v*w|²`; restriction to ℂ^m is `½ g_𝔹` of §5.7; m = 1 Killing curvature −1/6 | as stated |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | ComplexKahlerGeometry §1.3, §6.1 | yes | yes | |
| 4.5 | ComplexKahlerGeometry §7.6 | yes | yes | |
| Conventions, 2.1, 2.2 | HamiltonianReduction §R1.3, §R3.0 | yes (under SymplecticGeometry) | yes: differential identity, level data, generic descent | descent asks for a source without boundary |
| 2.2 | SmoothBundlesConnections B1.4 | yes | yes | |
| 3.1, 3.2, 4.4, 4.6, 4.8 | SmoothBundlesConnections B3.1, B4.1, B6.2, B6.3, B6.5 | yes | yes: `c₁ = [F/2π]`, torsor of connections | see R01 |
| 5.1 | ComplexKahlerGeometry §6.1 | yes, on main | yes: the Kähler predicate (closed compatible form, vanishing Nijenhuis tensor) and its equivalence with `∇J = 0` for the Levi-Civita connection, which the flat Kähler case uses | |
| 5.1 | SmoothBundlesConnections B4.1, B5.2 | yes | yes | |
| 7.2, 7.3 | SmoothBundlesConnections B2.2, B3.1, B4.1, B4.2 | yes | yes | |
| 1.1, 6.1 | RiemannianGeometry §1.1 | yes | yes (first Bianchi) | |
| 2.2, 6.1 | RiemannianGeometry §1.3 | yes | yes: submersions, ℍP^d with `K = 1 + 3Σ⟨X, J_kY⟩²` | |
| 1.1, 4.3, 6.2 | RiemannianGeometry R4 item 7 | yes | yes: the generic free properly discontinuous quotient inside item 7 | |
| 3.1, 4.1, 7.2 | DifferentialGeometry Layers 0–2, 12.3, 12.4 | yes | yes | |
| 7.2, 7.3 | YangMillsConnectionsAndCaloricGauge §1.1, §1.3 | yes | yes: closed subgroup of U(N), `F = dA + ½[A ∧ A]` | |
| 6.2 | RealSemisimpleLieGroups §0.4, §5.6 | yes | yes | |
| 6.2 | RealSemisimpleLieGroups §5.8 | the package's addition | yes | 5.8 is the next free id after 5.7; the supplier's `Suggested.lean` states nothing for §5.7, so no Lean is owed |
| 5.8 | LieGroups Layer 9 | yes, on main (RepresentationTheory/LieGroups, §9.1–§9.2) | yes: a closed transpose-stable subgroup of `GL_N(ℝ)` with finitely many components has `K_H = H ∩ O(N)` compact and maximal and `K_H × 𝔭_H → H` a diffeomorphism | the unit of the addition; under `ℍ^{m+1} ≅ ℝ^{4m+4}` the conjugate transpose becomes the transpose, so `Sp(m, 1)` is such a group, and its connectedness follows from that of `Sp(1) × Sp(m)`; the supplier's §5.7 cites the same layer for `U(1, n)` |
| 5.8 | RealSemisimpleLieGroups §0.4, §5.2, §5.3, §5.7 (the supplier's own sections) | yes, on main | yes: §0.4 lists `𝔰𝔭(p, q)` with `θ(X) = −X*`; §5.2 the manifold `G/K`; §5.3 the Killing metric, its curvature `B([Y, Z], [Y, Z])` and `Ric = −½B`; §5.7 the metric `g_𝔹` | §0.4 records no Killing form for `𝔰𝔭(p, q)`; the unit states `4(m + 2) Re tr`, which I recomputed from `𝔰𝔭_{2m+2}(ℂ)` (`(2m + 4) tr_ℂ`, and `tr_ℂ = 2 Re tr_ℍ`) |
| 1.1, 1.3 Checks | K3Surfaces §2.1, §5.2 | yes | yes: `σ = ω_J + iω_K` is in the Checks of §2.1 | |
| 4.5, 5.1 | LengthSpacesAndPointedLimitsDictionary §3.1, §3.5 | yes, at its open head | yes: `C_β` over a circle of length 2πβ | earlier in the merge order |

Dependency check output: `depcheck: 38 roadmaps, 147 edges, 0 problem(s)`.

## Headline theorems and padding

Headlines of the README: closed triples and Ricci-flatness (§1.1), the hyperkähler quotient (§2.2)
with the ADHM quotient (§7.1), Gibbons–Hawking (§3.1–§3.2), the quaternion-Kähler structure of
ℍH^m (§6.2). Stated: the two of §1.1 and the freeness of §7.1. Named as not statable: the other
three; the reason given for Gibbons–Hawking is R01, the one for the quotient is C01. No declaration
is padding: none follows from one library lemma, and the two `def`s and two structures are used by a
theorem.

## Verified sound

- Declarations read: 7 of 7; README sections read: 25 of 25, plus Conventions, scope, contracts and
  references; the addition unit read whole.
- Locators opened and found to support the claim: about 60 (roughly SZ24 14, CVZ24 11, CC21 4, Hei12 1, HSVZ22 3,
  Hit92 9, Fre99 10, Hum26 3, Car11 2, NY03 2, KR24 4, KS15 8), with the two exceptions of C02.
- Checks recomputed: all those listed in the adversarial table (about 55 bullets of the README), none false (C03 is a missing sign condition); Checks that only cite a source or name an example were read, not computed.
- Sibling and supplier citations checked: 19 rows above, all found.
- Pinned declarations opened: `isKahler_iff_leviCivita_hom_eq_zero` and
  `hom_eq_zero_iff_isClosed_and_nijenhuis_eq_zero` (no Hausdorff or boundaryless hypothesis),
  `isInvolutiveComplexDistribution_eigenspace_neg_I_iff`, `kahlerTwoForm`, `CovariantDerivative.ricciTensor`
  (`T2Space`); the other names of the Tau Ceti contract exist at the pin.
- Ownership: no roadmap on main or among the 40 open heads defines a hyperkähler structure, ADHM
  data, Gibbons–Hawking metrics, special Kähler or quaternion-Kähler structures, or model ends;
  K3Surfaces, YangMillsConnectionsAndCaloricGauge and LengthSpacesAndPointedLimitsDictionary only
  mention them. Tau Ceti has no hyperkähler declaration.
- The three "Catch" paragraphs (SZ24 Definition 6.12(2), SZ24 Remark 3.10, KS15 after (2.42)) are
  right; see Source issues.
- No process words, pull-request numbers, machine paths, `set_option` or `lemma` in the package.

## Not verifiable

- HKLR87, Sal82, Bes87, Nak99, AH88: uncertified, not read.
- Whether the Lean statements of §1.1 hold at boundary points of a general model with corners: the
  pinned lemmas they rest on carry no boundaryless hypothesis, but I ran no Lean.
- Whether the Gibbons–Hawking criterion elaborates on the pinned principal-bundle API in a short
  statement (R01): no Lean was run.
- KS15 section number "§2.7" for the remarks after Definition 2.10: the heading was not located in
  the text; Definition 2.10 and (2.53)–(2.55) were.
- The journal data of Hum26 (Duke Math. J. 175 (2026)).

## Questions for the author

- The docstring says the pins have "no smooth subbundle of End(TM)". The pin has
  `TauCeti.HasLocalSubbundleFrames` (subspace families with local frames, `TauCeti/Topology/VectorBundle/Subbundle.lean`)
  and `TauCeti.IsContMDiffDistribution` for subbundles of TM. Is the missing carrier really the
  subbundle, or the Riemannian manifold ℍH^m itself (RealSemisimpleLieGroups' own file says the pins
  have no smooth structure on G/K)? I could not settle this without elaborating.

Source independence: about 27 passages compared with 12 sources, none shared beyond formulas and
definitions that can be written one way (Fre99 Definition 1.37 is the closest, three short clauses);
largest share SZ24, 31 of 154 citations by key; contents compared with SZ24 (its sections 1–7:
introduction, preliminaries, regular region, two singularity sections, classification, questions):
independent, the roadmap's Layers 0, 3, 4 and 5 draw on SZ24 §2.4, §3.1.1, §6.4 and §3.2 in a
different order and with other sources between them.

Research link: Layer 4 is the vocabulary of the classification of gravitational instantons (Sun–Zhang 2024, Theorem 1.2) and of the Torelli theorems of Chen–Viaclovsky–Zhang 2024; Layer 7 that of Kottke–Rochon's L²-cohomology of the Nakajima metric and monopole moduli spaces. Rests on the README's Downstream consumers and on SZ24, CVZ24, KR24 as read.

## Source issues

- **Error** in SZ24 at Definition 6.12(2), printed page 38: the source says the involution of the I*_k end covers the standard involution of the plane and the rotation by π of the circle; it should be the reflection of the circle (as in CVZ24 §2.1), since the rotation preserves only one form of the triple; affects nothing.
- **Error** in SZ24 at Remark 3.10, printed page 12: the source says the monodromy of a conjugate pair has purely imaginary translation part; it should be an arbitrary complex translation, whose real part is the affine holonomy's translation (flat cylinder); affects nothing.
- **Error** in KS15 at the paragraph after (2.42): the source says the circle action has period 2π/m and is non-trivial before that; it should be effective period π/m, because at t = π/m the transformation is minus a framed one; affects nothing.
- **Misprint** in Car11 at §2, the real moment map, printed page 4: the source says the term of the covector y is y times its adjoint, a scalar; it should be the adjoint times y, an n × n matrix; affects nothing.
- **Misprint** in Hum26 at (2.27): the source says the curvature of the pair (x, Jv), with the base point in the first slot; it should be the pair (v, Jv), as on its right-hand side; affects nothing.

## For the human reviewers

- Five sources (HKLR87, Sal82, Bes87, Nak99, AH88) are uncertified and unread; the "parallel" clause of the quaternion-Kähler definition in §6.1 rests on Sal82 and Bes87 alone (README line 976).
- HSVZ22, NY03, KR24 and KS15 are cited by arXiv version only in the References (README lines 1439–1454); whether to add their journal data is yours to decide.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3e4d34e45d8f090b30d1328e4d574fb61148abc9", "job": "RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
