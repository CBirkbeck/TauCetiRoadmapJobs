<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34959#issuecomment-7732110287 -->
Red team round 2 pass b (claude) of a1fc57b

Verdict: needs_changes

**Source independence:** 13 passages compared with 5 sources, none shared; largest share Hut09, 66 of 245 source mentions; contents compared with Hut09: independent.

**Research link:** The README's summary and consumers, checked in the sources read: the vocabulary of Colin–Ghiggini–Honda's equivalence of Heegaard Floer homology and ECH (CGH1–CGH3, 2012) and of Cristofaro-Gardiner–Humilière–Seyfaddini's proof of the simplicity conjecture (CGHS, 2020), with Hutchings's ECH capacities (HutLN, 2013).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of "Moving the boundary" in the addition §5.4 needs a diffeotopy that is the identity near `∂G`, which the cited §5.2 does not state

   An implementer of the new section is stuck at the step on which the proof turns. The route (in
   `additions/neat-surface-intersection-numbers.md`, bullet "Moving the boundary") reads: by 5.2
   (moving boundary), "taking the isotopy extension on `∂W` supported near the trace of `∂F_t`", the
   isotopy is the restriction of a diffeotopy `Φ` of `W` "that is the identity near `∂G`"; then
   `F₁ · G = F₀ · Φ₁⁻¹(G)` and `Φ_t⁻¹(G)` keeps its class in `H₂(W, ∂G)`. The last step is right
   only if `Φ` fixes `∂G`, so the support claim carries the argument. SurfacesInFourManifolds §5.2,
   "Moving boundary", states only that the isotopy is the restriction of a diffeotopy of `W` "which
   on `∂W` extends the isotopy of `∂f` … and is a product on the collar of `W`"; it gives no control
   of the support on `∂W`, and the two Tau Ceti statements it names
   (`TauCeti.smoothAmbientIsotopic_iff_smoothIsotopic`,
   `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq`) give a compactly supported diffeotopy, not one
   supported near the trace. The `*Needs:*` line of the addition (§§1.1, 1.3, 2.2, 3.3, 5.1, 5.2;
   CharacteristicClasses 2.4; AlgebraicTopology 6.4) names nothing else that would. So the section is
   written as if §5.2 supplied the localisation.

   The statement that provides it is on main: GeometricTopology 3.3, "Relative isotopy extension"
   ("the pinned diffeotopy may be taken to be the identity on an open set where the family is
   constant"), which the supplier already consumes. The smallest repair is in the route and the
   needs line only: apply GeometricTopology 3.3 on `∂W` to the isotopy of the link `∂F_t ⊔ ∂G`, which
   is an isotopy of embeddings because the `∂F_t` miss `∂G`, and is constant on `∂G`; the resulting
   diffeotopy of `∂W` is the identity near `∂G`; spreading it over the collar keeps it so, and the
   rel-boundary correction of §5.2 is compactly supported in the interior of `W`, hence the identity
   near `∂G` as well. Add "GeometricTopology 3.3 (relative isotopy extension)" to the `*Needs:*`
   line. Tested on the Check of the addition: for the unknot `U` and a push-off `U′_t` that stays off
   `U`, the diffeotopy fixes a neighbourhood of `U`, `Φ_t⁻¹(D)` keeps the boundary `U` and its one
   class in `H₂(D⁴, U)`, and `D · D′` stays `n`; when `U′_t` crosses `U` the link `∂F_t ⊔ ∂G` is not
   embedded at the crossing time, the relative extension does not apply, and the count jumps by
   `±1`, as the Check says.

One finding (P2), in the supplier addition; one small correction and two format notes, none
blocking. Every line of `packages/EmbeddedContactHomologyDictionary/README.md`, of
`Suggested.lean` and of `additions/neat-surface-intersection-numbers.md` was read. All eleven
remarks of round 1 are repaired at this head (table below), and no repair made the README or the
Lean file say anything false.

## The repairs of round 1

| round-1 remark | status | the repaired passage at this head |
| --- | --- | --- |
| pass a, F01 (surfaces in `[−1, 1] × Y` unowned) | repaired | 2.3 (lines 592–597): "The part `S_ε` of `S` in `[−1 + ε, 1 − ε] × Y` is a compact oriented neat surface (SurfacesInFourManifolds §1.2)"; 3.2 (lines 675–678): "`#(Ṡ ∩ Ṡ′)` is the intersection number of SurfacesInFourManifolds §5.4 of the neat surfaces `S_ε` and `S′_ε`"; 3.2 (line 692): "`c₁(N, τ)` is the relative normal Euler number of `S_ε` for that boundary section (SurfacesInFourManifolds §3.2 …)"; the `*Needs:*` lines of 2.3, 3.1, 3.2, the Dependencies of Layers 2 and 3, the scope list and the supplier contracts name the sections. The neat–neat case, which the supplier lacked, is the addition §5.4; see S01 for its route. |
| pass a, C01 (`ds ∧ λ + ω` not closed) | repaired | Conventions (lines 70–74): "used here only pointwise … Since `d(ds ∧ λ + ω) = −ds ∧ dλ`, it is closed exactly when `dλ = 0`". Recomputed: `dω = 0`, so `d(ds ∧ λ) = −ds ∧ dλ`. |
| passes a and b, C02 (simplicity conjecture locator) | repaired | Downstream consumers (line 1435): "CGHS, Theorem 1.2, proved through the properties of PFH spectral invariants in its Theorems 1.10–1.11"; Theorem 1.2 is at CGHS line 99. |
| pass a, C03 (reasons exchanged in 1.4) | repaired | 1.4 (lines 361–363): onto because two fundamental cycles of a circle differ by a boundary; "one to one because `H₂(|α| ∪ |β|) = 0`". Both halves rechecked. |
| pass a, C04 (finiteness and primitive orbits) | repaired | 1.2 (lines 276–279): "finitely many embedded orbits of action at most `L` (…`finite_setOf_closedOrbit_isPrimitive_and_period_le`), and so finitely many orbits of action at most `L`, iterates included". The declaration assumes `CompactSpace M` and nondegeneracy of all closed orbits of period at most `T`, as the sentence does. |
| pass a, N01 (orientation of `[−1, 1] × Y`) | repaired | 2.3 (line 593): "oriented by `ds` followed by the orientation of `Y`"; 3.2 Check (lines 715–717): "`Y` first, which differs by `(−1)³`, would give `−2`". |
| pass a, N02 (flux depends only on `[ζ]`) | repaired | 7.2 (lines 1296–1298): "replacing `ζ` by `ζ + ∂D` changes the integral by `∫_D (ω − h*ω)`, which is `0`". |
| pass a, N03 (Hut02's presentation) | repaired | Conventions (lines 80–82): "Hut02 (1) writes `Σ × ℝ / (x, t + 1) ∼ (φ(x), t)`"; Hut02 line 25. |
| pass b, C01 (index inequality for simple curves) | repaired | 4.1 (line 890): "For simple `C`, the index inequality …"; Hut09 line 1091. |
| pass b, C03 (route of 1.1 used a finite-dimensional lemma) | repaired | 1.1 (lines 191–199): `characteristicVectorField_def`, then `Module.Dual.reebVector_spec_of_exists`, then `Module.Dual.isContact_iff_of_isRefl`. Opened at the pin: none of the three has a `FiniteDimensional` binder, and `reebVector_spec_of_exists` gives orthogonality to `Ker a` only, which is what the route's difference argument uses. |
| pass b, N01 (model argument) | repaired | 1.2 (line 282): `TauCeti.IsNondegenerateUpToPeriod I φ d`; the pinned definition takes `I` first. |

## C01 — The Check "Crossing boundaries" of the addition says "the classes stay the same" for a class whose group moves

In the first Check of §5.4 the disc `D′` is bounded by `U′`, and its class lies in
`H₂(D⁴, U′; ℤ)`. While `U′` moves, that group moves with it, so "the classes stay the same" has no
literal meaning for `D′`; what is true, and what the Check needs, is that at each time
`H₂(D⁴, U′_t; ℤ)` holds exactly one class with boundary `[U′_t]`, so the classes carry no
information that could record the jump of `D · D′`. Saying it that way would make the Check a
clean negative control for the disjointness hypothesis.

## N01 — The supplier's Convention 3 and the opening of its Layer 3 say that Layer 5 is dimension-free except 5.3

The new §5.4 is about surfaces in four-manifolds, as its first sentence says, so nothing is false;
a clause such as "As in 5.3, `k = 1`, `n = 3`" at its head would keep a reader of Convention 3
from taking it for a dimension-free statement.

## N02 — The README writes `[a, b] × Y` where SurfacesInFourManifolds §1.1 builds `Y × [a, b]`

In 2.3 (line 592) and in the supplier contracts. Both are oriented interval first, so the
exchange of factors preserves orientation and every sign in 2.3 and 3.2 stands; "after exchanging
the factors" would match the cited section literally.

## Cross-roadmap citations

Every supplier named is a roadmap on main; each section was opened there at this round.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1, 1.5 | ContactGeometry Layer 2, §4.1 | yes | yes | Layer 2 "Reeb dynamics …"; §4.1 "The symplectization of a contact structure" |
| Conventions, 1.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 | yes | yes | "Bundles over the circle" |
| Conventions, 1.4, 5.3, 7.2 | DifferentialGeometry §§8.3–8.4 | yes | yes | bold units 8.3 and 8.4 |
| 1.4, 3.2, 5.3 | AlgebraicTopology §2.1, §6.4 | yes | yes | relative chain quotients; Poincaré–Lefschetz duality |
| 5.3, 7.2 | AlgebraicTopology §5.2 | yes | yes | Wang sequence |
| 1.5, 4.1 | HeegaardFloer §4.1 (F2.1), §4.6b (F2.6b), §4.6e (F2.6e) | yes | yes | headings carry both ids |
| Conventions (compared) | HeegaardFloer §3.4 (F1.4); SymplecticFieldTheory §0.1, §1.1; DGFloer 7.C, §10.1; TaubesGromov §1.1; HamiltonianReduction §R1a.0 | yes | yes | compared, not consumed |
| 2.2 | GeometricTopology Conventions, §4.2 | yes | yes | diagrams and braid closures |
| 2.3 | SurfacesInFourManifolds §1.1, §1.2, §6.1 | yes | yes | products oriented interval first (Convention 5), stacking; `IsNeatEmbedding`; "Representability" for a class of `H₂(W, L)` with boundary `[L]`, `W` compact oriented |
| 3.1 | CharacteristicClasses §2.2 (C2.2), §2.3 (C2.3) | yes | yes | Euler classes; transverse sections and local indices |
| 3.2 | SurfacesInFourManifolds §§3.1–3.2, §3.3, §4.1, §6.3 | yes | yes | `e(f; φ)` for a boundary section, changing by the degree; Hopf discs `+1`; push-offs meet at the zeros with their signs; relative normal Euler numbers add under gluing |
| 3.2 | SurfacesInFourManifolds §5.4 | the addition of this package | yes | symmetry, dependence on the classes in `H₂(W, ∂F)`, `H₂(W, ∂G)`, invariance under boundary-moving isotopy off `∂G` |
| 4.1, 5.1, 5.2, 6.1 | SymplecticFieldTheory §1.2, §1.3 | yes | yes | §1.3: positivity, end Stokes formula, exclusion of nonconstant closed components in the exact case |
| 5.3 | MorseNovikov §1.1 | yes | yes | completion coefficients |
| addition §5.4 | SurfacesInFourManifolds §§1.1, 1.3, 2.2, 3.3, 5.1 | yes | yes | collars and their existence by isotopy near the boundary; neat tubes; Convention 8; boundary-moving neat isotopy |
| addition §5.4 | SurfacesInFourManifolds §5.2 | yes | no | no support control; S01 |
| addition §5.4 | CharacteristicClasses 2.4; AlgebraicTopology 6.4 | yes | yes | Thom class through a tube; the compact-triad duality `H^k(K, ∂₁K) ≅ H_{m−k}(K, ∂₀K)` |

The addition is placed by the rule: Layer 5 of the supplier ends with `### 5.3 Invariance`, the
unit is `### 5.4 …` in the same heading form, the supplier's README names no 5.4, its needs line is
written as the supplier writes them, it carries no record line and no gap, and the supplier's
`Suggested.lean` has no intersection-number signature to extend. No other board package adds to
SurfacesInFourManifolds. Its subject (invariance under isotopy with moving boundary) is that of
Layer 5, and it cannot stand beside §3.3 because it rests on §§5.1–5.2. Searched by object in the
roadmaps on main and the open roadmap pull requests ("neat surfaces with disjoint boundaries",
"relative intersection pairing", "stable Hamiltonian", "embedded contact homology", "periodic
Floer", "ECH index"): no other owner; the only hits for the pairing are arithmetic surfaces.

Dependency check, run as given:

    depcheck: 30 roadmaps, 120 edges, 0 problem(s)

## Suggested.lean

| declaration | context | README | result |
| --- | --- | --- | --- |
| `isStableHamiltonian_timeForm_fiberForm` | no `variable` block; binders `E` (normed space, no finite dimension), `I : ModelWithCorners ℝ E H`, `[IsManifold I ∞ M] [T2Space M] [LocallyCompactSpace M]`, `φ : M ≃ₘ⟮I, I⟯ M`, `hσ : φ*σ = σ`, `hsymp : σ.IsSymplectic` | 1.1, mapping tori | the recorded elaborated type has all of them and the two conjuncts of the README bullet. `M` empty: vacuous. `M` a point: `σ_v = 0`, `Ker dt = 0`, `IsContact` holds, `R = T`. The pinned library has no declaration joining `IsStableHamiltonian` with `timeForm` or `fiberForm` (searched). Not one step: pointwise `IsContact` from `ker_bilinFormAt_fiberForm`, then `isStableHamiltonian_of_isClosed`, then the uniqueness argument. |

Headlines of the README: mapping tori (stated); the ECH index, the ellipsoid, monotonicity (each
named in the module docstring with the missing carrier). No padding, no `set_option`, no sorry'd
data, `theorem`, three `TauCeti.*` imports. No Lean was run in this pass; the file is unchanged
since round 1, and the comparison used the elaborated type as recorded at this head.

## The adversarial pass

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 1.1 route, `R = T` | `r` the Reeb vector, `T` | `v = r − T`: `dt(v) = 0`, `σ_v(v, w) = 0` for `w ∈ Ker dt`; `isContact_iff_of_isRefl` gives `v = 0` | true without finite dimension |
| 1.1 Check, CGH1 §3.1 | `ι_{∂_t} d(f_t dt + β_t)` | `−d_S f_t + ∂_t β_t`; with `∂_t β = d_S f`: `dα₁ = d_S β` | README's sign right; CGH1 line 636 prints the other |
| 1.2 | `diag(2, ½)`, `diag(−2, −½)`, `[[−1, 1], [0, −1]]` | `det(1 − P) = −½, 9/2, 4`; the third has a degenerate square | consistent with the standing hypothesis |
| 1.4 bijection | chains with equal boundary and class | difference is a boundary plus a 2-cycle of the 1-complex; `H₂ = 0` | true |
| 1.5 CGH1 variant, `ς = 0` | `v = a∂_s + bR₀ + w` | `ds ∧ dt(v, Jv) = (a² + b²)/C` | true |
| 2.1, 2.2 change of `τ` | `τ′ − τ = 1`, `m = 2`, `θ = 1/√2` | `μ: 4 → −2`; `(m₁ + m₂)(m₁ + m₂ − 1) = m₁(m₁ − 1) + m₂(m₂ − 1) + 2m₁m₂` | (2.7)–(2.9), (2.12) consistent |
| 2.3 boundary orientation | cylinder `[−1, 1] × γ`, oriented `(∂_s, γ̇)` | at `s = 1` outward `∂_s`, boundary `+γ`; at `s = −1` outward `−∂_s`, boundary `−γ` | as stated |
| 2.3 band | `(s, γ + ε(1 − s²)v)` | `∂_s` of the projection is `−2εsv ≠ 0` near `s = ±1`; `(1, ∓2εv)` transverse to `{±1} × Y` | a `τ`-representative |
| 3.2 Hopf discs | `γ₁γ₂` on `∂E(a, b)`; `Y` first | `Q(Z₁ + Z₂) = 0 + 0 + 2 · 1`; `(Y, ds)` differs from `(ds, Y)` by `(−1)³`, giving `−2` | as stated |
| 3.2 representative formula | plane over `γ₁`, `τ` and `τ′` | `c₁(N, τ) = c_τ − χ = 0`, `w + Q = 0`; in `τ′`: `2 − 1 = 1 = 0 + 1` | consistent with supplier §3.2 (`e` changes by the degree) |
| 3.3 ellipsoid | `∂E(1, √2)`, six orbit sets | formula gives `2, 4, 6, 8, 10, 12`; `c + Q + μ = 2(m₁m₂ + m₁ + m₂) + 2Σ⌊·⌋` | true |
| 3.3 reference cycle | rotation of `S²`, `d = 1` | `[t, x] ↦ (t, R_{tθ}x)` respects the gluing iff `φ = R_θ`; `I = 1, −1`; `1 − (−1) = 2`; shift by `[S²]` is `4` | every odd degree once |
| 5.3 reference cycles, shear of `T²` | `f = 1.2 sin 2πy` | `φ(c) − c` has class `(1, 0)`; `2[γ₀] ± (1, 0) ≠ 2w`; trace `2 ∓ εf′g″` | true |
| 6.2 cone | Mathlib cofiber, `F_k = ECC_{k+1}`, `G_k = ECC_{k−1}` | degree `n`: `ECC_n ⊕ ECC_{n−1}`; `D` lowers degree by one; model: cycles `𝔽₂ζ₀ ⊕ ECC`, boundaries `0 ⊕ ECC` | true; `c₁(ξ)` is even, so `d(Γ)` is even |
| 7.1 | basis change; shear | `P v₁′ = v₁′ + (ca/f)v₂′`; `ω(v, Pv) = ax²ω(v₁, v₂)`; first return of `−y∂_θ + ∂_t` is `θ ↦ θ − y`, `a = −1/f` | negative, as CGH1 §2.2 |
| 7.2 perturbed structure | `R′ = R₀ + λX` | `ι_{R′}(ω + λ df ∧ α₀) = λ² df(X) α₀ = 0`; `d(df ∧ α₀) = 0` | true |
| 8.1 | `c₀`; `c_k < ∞` | `[∅] ∈ ECH^L` for all `L > 0`; both directions through the direct limit over `L` | true |
| addition §5.4, invariance | `N ⊃ ∂F`, `∂G ⊂ ∂W ∖ int N` | Thom class in `H²(W, ∂W ∖ int N) ≅ H₂(W, N) ≅ H₂(W, ∂F)`; pairing with the image of `[G]` | true for fixed boundaries |
| addition §5.4, moving boundary | unknot and push-off in `D⁴` | `n` while disjoint; `n ± 1` after a crossing | statement true; route incomplete (S01) |

## Verified sound

- Declarations read: 1 of 1. Targets read: the Conventions and all 23 unit sections of Layers 1–8,
  with the scope, consumers, contracts and references; the one addition unit.
- Library names: the four names new in round 1's repair and the three declarations whose
  hypotheses the changed text relies on were opened at the pin
  (`characteristicVectorField_def`, `reebVector_spec_of_exists`, `isContact_iff_of_isRefl`,
  `ker_bilinFormAt_fiberForm`, `finite_setOf_closedOrbit_isPrimitive_and_period_le`,
  `finite_setOf_range_closedOrbit`, `IsNondegenerateUpToPeriod`).
- Locators opened this round, 28: Hut09 Definitions 2.11, 2.12, (2.10), (2.11), Definitions 4.1–4.3,
  §4.2, Theorem 4.15, contents; Hut02 (1); HutLN (3.8), §3.8 with (3.15); CGHS Theorem 1.2; CGH1
  §2.1 with Lemma 2.1.2 and (2.1.1), §2.2 with (2.2.1), §2.3, §3.1 with (3.1.1), Definition 3.2.1,
  §3.2 (connectors), §3.3, §3.7; CGH0 Remark 4.3.2. All support what they are cited for.
- Checks tested: the README's 23 Check blocks were read against the statements of their sections;
  those with a computable value in the sections the repair touched, and the sign witnesses, were
  recomputed (table above). None is false or vacuous. The two Checks of the addition are true.
- Sibling citations checked: 17 rows above, 13 roadmaps, all on main.
- Policy: no pull-request number, process narrative, machine path, gap or `set_option`; the pull
  request changes only the package folder, in which the addition lies.

Wording: 13 passages were set beside their sources (2.3 with Hut09 Definition 2.11; 3.2 with
Definition 2.12; 1.5 with Definitions 4.1, 4.2 and CGH1 Definition 3.2.1; 3.4 with Hut09 §4.2; 4.1
with Theorem 4.15; 7.1 with CGH1 Lemma 2.1.2; 7.2 with CGH1 §2.2, §3.3 and §3.7; the Conventions
with Hut02 (1); the consumers with CGHS Theorem 1.2). The longest shared run outside formulas is
five words, inside definitions that admit one wording. Arrangement: Hut09 §2 runs 2.1–2.8 (stable
Hamiltonian structures, orbits, Conley–Zehnder index, orbit sets, Chern class, braids, pairing,
index) and §4 opens with cobordisms; the README spreads these over Layers 1–3 as 1.1, 1.2, 2.1,
1.3–1.4, 3.1, 2.2, 2.3 and 3.2, 3.3, 1.5, 3.4, neither one to one nor in order, and what order
remains is forced by the needs lines of 2.3, 3.2 and 3.3. Layers 5–8 come from other sources.

Source independence: 13 passages compared with 5 sources, none shared; largest share Hut09, 66 of 245 source mentions; contents compared with Hut09: independent.

Research link: The README's summary and consumers, checked in the sources read: the vocabulary of Colin–Ghiggini–Honda's equivalence of Heegaard Floer homology and ECH (CGH1–CGH3, 2012) and of Cristofaro-Gardiner–Humilière–Seyfaddini's proof of the simplicity conjecture (CGHS, 2020), with Hutchings's ECH capacities (HutLN, 2013).

## Not verifiable

- Elaboration of `Suggested.lean`: no Lean was run in this pass.
- Locators not reopened this round and taken from round 1's two readings: the remaining Hut09,
  HutLN, Hut02, HS05, HS06, HT07, LT12, CGHS, CGH0, CGH2 and CGH3 locators. None is the subject of
  a remark.
- Whether GeometricTopology 3.3's "identity on an open set where the family is constant" is meant
  for an open set of the source or of the target; either reading gives S01's repair for the
  component `∂G`.
- Whether the published versions of CGH0–CGH3 keep the arXiv numbering (the README says so).

## Source issues

- **Misprint** in CGH1 at §3.1, before (3.1.1): the source says the `t`-derivative of `β_t` equals minus the fibre differential of `f_t`; it should be plus, by its own displayed formula for `dα`; affects nothing.
- **Misprint** in HutLN at §3.8, the definition of `K_η` before (3.15): the source says the count runs over pairs of an index-one current and a point of `Y`; it should be a point of the path `η`; affects nothing.
- **Misprint** in CGH0 at Remark 4.3.2: the source says the nondegenerate perturbations are taken in the limit `ε → 1`; it should be `ε → 0`; affects nothing.

## For the human reviewers

- **Scope.** `Suggested.lean` states one theorem (README 1.1); the ECH index, ellipsoid and monotonicity headlines are named as not statable at the pins in its module docstring. All twelve sources are published articles read on arXiv.
- **Licence.** None open: `sources.toml` records all twelve sources as `open-repository`; CGH0–CGH3 are cited by arXiv numbering.
- **Supplier addition.** The package adds §5.4 to SurfacesInFourManifolds (Layer 5), a section about four-manifolds in a layer its Convention 3 describes as dimension-free except 5.3.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a1fc57bedab0fd19d5d06238e36c3d38c935f500", "job": "RT-EmbeddedContactHomologyDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
