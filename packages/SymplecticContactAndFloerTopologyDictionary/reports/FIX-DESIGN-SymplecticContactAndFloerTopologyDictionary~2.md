# FIX-DESIGN-SymplecticContactAndFloerTopologyDictionary~2

This round repairs the design against review REV-DESIGN-SymplecticContactAndFloerTopologyDictionary
(at bf58371), which has nine findings and one note. Every finding is applied. Three files changed:
`packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`,
`packages/SymplecticContactAndFloerTopologyDictionary/design/plan.json` and
`packages/SymplecticContactAndFloerTopologyDictionary/sources.toml`.

## F01 (P1) — applied

§10.3. Old: the flow of "a compactly supported cut-off of `l + p^µ_λ c`". New: the flow of the
downward field `−u^µ_λ (l + p^µ_λ c)`, `u^µ_λ = 1` on `B(3R)`, with trajectories
`ẋ = −(l + p^µ_λ c)(x)` there (Man03 §1 and §6). A new first Check computes a one-dimensional
model both ways.

Evidence. Man03 line 84 gives the trajectories `∂ₜx = −(l + p^µ_λ c)x`. Man03 lines 793–797
introduce the cut-off `u^µ_λ`, equal to 1 on `B(3R)`. In the model `V = ℝ`, `l = −1`, `c = 0`, the
downward flow is `e^t x`, with index `S¹`; desuspending by `V^0_λ = ℝ` gives `S⁰`, which is
SWF(S³) as §10.3's Check requires. The upward flow gives the index `S⁰`, then `S^{−1}`. `plan.json`
10.3 gains the matching test `flow_sign`.

## F02 (P2) — applied

§10.2, last Check. Old: for trivial `G` the category "is the Spanier–Whitehead category of finite
pointed CW complexes". New: its full subcategory of finite-CW objects is, identified with the
finite cell spectra of GeneralizedCohomology §5.1 inside §2.4; the whole category is larger, since
it contains `(∨_{n≥1} S¹, 0)`.

Evidence. Objects of §10.2 only need the pointed homotopy type of a CW complex, which may be
infinite. The suspension spectrum of `∨_{n≥1} S¹` has `H₁ = ⊕_{n≥1} ℤ`. That group is not finitely
generated, so the spectrum is not finite. GeneralizedCohomology §5.1 (its line 3403 on main) is
about finite cell spectra and their retracts; §2.4 is the stable category.

## F03 (P2) — applied

§5.4, DG Check. Old: "a cohomological DG algebra over `R_Λ`". New: a DG algebra over `ℤ`, each
`t_i^{±1}` of degree `∓|t_i|`, and over `R_Λ` exactly when every `|t_i| = 0`; rotation number 1
gives `|t| = −2`. §5.5 adds that augmentations exist only when every `|t_i| = 0`.

Evidence. `TauCeti.IsDGAlgebra` grades `A` by a family `𝒜 : ℤ → Submodule R A` with Mathlib's
`GradedAlgebra 𝒜` (module docstring of `TauCeti/Algebra/Homology/DG/Algebra/Defs.lean`). So the
unit lies in `𝒜 0`, and with it the image of every scalar `r · 1`. An invertible `t` of degree −2
cannot also lie in degree 0. `TauCeti.DGAlgAugmentation` is the abbreviation at line 58 of
`TauCeti/Algebra/Homology/DG/Algebra/Augmentation.lean`, for DG algebra maps to `R` in degree 0.
The `plan.json` API entries `ceAlgebra_regrade` and `augmentation_toDG` are restated to match.

## F04 (P2) — applied

§5.3, last Check. Old: descent holds "since the jumps at base points are multiples of `2r`". New:
descent holds exactly when every jump is a multiple of `2r`; the jumps on a component sum to
`−2 rot`, so one base point per component suffices. Added: the unknot with two base points on one
strand, jumps −1 and 1.

Pattern repair. §5.4's false "every `|t_i|` is even" now rests on a hypothesis: a base-pointed
potential with even jumps, automatic with one base point per component. §5.4 gains the odd-jump
Check `∂(ta − at) ≡ −2t∂a`, and §5.5's Check 2 argues from the sum of the jumps.

Evidence. EN18 line 452 (Remark 3.4) restricts to one base point per component. The EN18 errata
(EN18 line 2430) give `|t_i| = −2 rot(Λ_i)`. Ng03 line 380 fixes one base point `p_j` on each
component `L_j`. Away from base points the cusp rule fixes the potential, so the jumps on a
component add up to the total change, `−2 rot`. Individual jumps are otherwise free.

## F05 (P1) — applied

§8.5. Old: triples with one `r` and one unit `ψ`, acted on freely, for any closed `Y`. New: that
space for connected `Y` (KMOS07 §2.1); for `Y = ⊔ Y_i` the product `Π_i C^σ(Y_i, s_i)`, acted on
factorwise, whose quotient is a Hilbert manifold with corners. The §8.3 and §8.5 Checks are
restricted to connected `Y`.

Further changes:
- §8.3 now computes the stabilizer for disconnected `Y`: the locally constant `u` equal to 1 where
  `Ψ ≢ 0`.
- §8.5 gains an `S³ ⊔ S³` Check (stabilizer `(1, e^{iθ})` on the single-`r` space), and Layer 8's
  Examples gain an `S³ ⊔ S³` bullet.
- §9.1 opens with "Throughout this layer `Y` is connected". The reason: at a corner, a reducible
  critical point has one normal eigenvalue for each vanishing `r_i`, so the split into
  boundary-stable and boundary-unstable points does not apply.
- The Summary says "connected from Layer 9 on".
- In `plan.json`, 8.3, 8.5 (new test `disconnected_triples`) and 9.1 (hypothesis `Y connected`)
  follow.

Evidence. KMOS07 line 147 says three-manifolds are connected unless otherwise stated. On
`S³ ⊔ S³` with `ψ` supported on the first sphere, `u = (1, e^{iθ})` satisfies `u^{−1}du = 0` and
`uψ = ψ`. So the single-`r` action has a circle stabilizer at an irreducible point.

## F06 (P2) — applied

§9.4. Old: for a rational homology sphere "`H̄M(Y, s)` is the module of Laurent series in `U`".
New: the completed groups `ȞM_•`, `ĤM_•`, `H̄M_•` for the decreasing grading filtration are
defined, with `ȞM_• = ȞM`, and the identification is stated for `H̄M_•(Y, s) ≅ 𝔽₂[U^{−1}, U]]`. A
Check shows that the completion is needed.

Evidence. KMOS07 lines 243–313 (§2.4, "Gradings and completions") define the completions, and line
313 notes that the filtration of `ȞM` is eventually zero. KMOS07 lines 415–419 (Proposition 2.6)
state the Laurent-series identification for the completed group. For `S³`, `C̄` has countably many
generators, so the uncompleted `H̄M(S³)` is countable. `𝔽₂[U^{−1}, U]]` is uncountable. In
`plan.json` 9.4 gains the API `completedHM` and the test `completion_needed`, and its locator now
cites §2.4.

## F07 (P2) — applied

§§4.2–4.3, Scope, contracts. Old: the design report's "whichever merges second" ownership, with
the weighted links assigned to "a Floer theory of three-manifolds". New: this roadmap cites
EmbeddedContactHomologyDictionary §1.3 (orbit sets), §1.4 (agreement in dimension three) and §3.1
(agreement of `c_τ`), and its gap belongs "in EmbeddedContactHomologyDictionary Layer 1, beside
its §1.4".

Evidence. EmbeddedContactHomologyDictionary at the head of PR #6433 (ad50762):
- §1.3 defines orbit sets.
- §1.4 defines weighted links and `H₂(Y, α, β)` in a three-manifold, with the nonemptiness
  criterion, the affine structure and concatenation.
- §3.1 defines `c_τ(Z)` for positively transverse weighted links, as the zero count of a section
  with winding number zero relative to `τ` on `∂S`.

That count is §4.1's `e(f*E, s_τ)` here. ECH is earlier in the merge order (`merge-order/ORDER.txt`)
and does not cite this roadmap, so there is no cycle; the dependency gate confirms it. This replaces
the design report's "whichever merges second" arrangement. `plan.json` 4.2 and 4.3 gain the ECH
sections and a test `ech_agreement`, and there is a new supplier entry.

## F08 (P2) — applied

§2.2. Old: `c_EHZ` compared only with `c_HZ` and `c₁^EH` (AAO08 Theorem 1.3). New: also
`c_EHZ(K) = c_SH(int K)` for smooth boundary, with `c_SH` defined from filtered symplectic
homology (AK22, Introduction, Corollary, proved in §11), and agreement with the first
Gutt–Hutchings capacity (GR24 Theorem 1.2).

Evidence. AK22 lines 184–186 define `c_SH(W)` as that infimum. AK22 lines 200–201 state the
Corollary: for a bounded convex open `C` with smooth boundary, `c_SH(C)` is the minimum of the
action spectrum. By AAO08 line 160 (Theorem 1.3) that minimum is `c_EHZ`. GR24 line 42
(Theorem 1.2) gives `c_k^EH = c_k^GH` on star-shaped domains. AK22 is a new certified source
(arXiv 1907.07779v2, Duke Math. J. 171 (2022)). `plan.json` 2.2's statement and locator follow.

## F09 (P2) — applied

§5.4, supercommutative Check. Old: the commutator quotient "is a free supercommutative algebra on
the chords in the sense of SymplecticFieldTheory §0.3". New: the ideal is `∂`-stable and the
quotient graded commutative over `R_Λ`, not free supercommutative (`2a² = 0`, `a² ≠ 0`); after
`⊗ℚ` it is `ℚ[t^{±1}] ⊗_ℚ A(V)`, with §0.5's signed Leibniz rule.

Evidence. SymplecticFieldTheory §0.3 ("The free supercommutative algebra") works over `ℚ`, where odd
squares vanish. For an odd chord, `[a, a] = 2a²`. Reducing mod 2, the quotient maps onto a
commutative polynomial algebra in which `a²` is a nonzero monomial, so `a² ≠ 0` over `ℤ`.
SymplecticFieldTheory §0.5 states the signed Leibniz rule `d(ab) = d(a)b + (−1)^p a d(b)`.
`plan.json` tests `supercommutative_quotient` and `commutator_ideal` are restated.

## N01 (note) — applied

Process words were removed in four places, each listed below (old → new). The README now contains
no "filed", round label or PR number.
- §2.4: "the filed form `inf_h ind_FR(h(ξ) ∩ S⁺)`" → "the variant …, which moves `ξ` instead of
  `S⁺`".
- §6.3: "the filed form … the set the filed form calls `T`" → "its pointed form … in the pointed
  form the framed points are those of `P`, not the marked points `T`".
- Scope: "the filed notions" → "the notions".
- WrappedFukayaCategoriesDictionary contract: "for the filed notions" → "for the brane and Floer
  complex notions".

The `plan.json` tests named `filed_form` were renamed `moved_set_variant` (2.4) and `pointed_form`
(6.3).

## Adversarial pass

| § | Statement | Instances tried | Computed values | Result | Change |
|---|---|---|---|---|---|
| 2.2 | `c_EHZ(K) = c_SH(int K)`, `= c₁^GH(int K)` | `B(r)`; `Ē(1,2)`; a star-shaped non-convex domain | `c_SH(B(r)) = πr² = c_EHZ`; both `1` on `E(1,2)`; for the non-convex domain `c_SH` can exceed the minimum action (AK22 §11, after HZ94) | holds; convexity is used | statement added |
| 4.2 | agreement with ECH §1.4 in dimension three | unknot in `S³`; `S¹ × {p} ⊂ S¹ × S²` | one class, the Seifert disc; empty, since `[α] ≠ 0` in `H₁` — the same in both | holds | citation added |
| 4.3 | `c_τ` agrees with ECH §3.1 | `S¹ × S²`, `ξ = TS²`, `Z ↦ Z + [S²]`; `∂E(a,b)`, `τ′ = ρ⁻¹∘τ` on `γ₁` | `+⟨c₁(TS²), [S²]⟩ = +2`, matching ECH's `χ(S²) = 2`; `s_{τ′} = e^{2πit} s_τ`, `d = 1`, so `1 + 1 = 2`, ECH's value | holds | paragraph added |
| 5.3 | descent to `ℤ/2r` | unknot, two base points on one strand, `+1` between them | jumps `−1`, `1`; sum `0 = −2 rot`; the reduced function is not constant on the strand | old Check false | Check corrected |
| 5.4 | `∂` descends to central `t_i` | `|t| = 1` | `∂(ta − at) = −t∂a − (∂a)t ≡ −2t∂a` | needs even jumps | hypothesis added |
| 5.4 | quotient free supercommutative | odd chord `a` over `ℤ` | `2a² = 0`; `a² ↦` the nonzero monomial `a²` mod 2 | false over `ℤ`, true after `⊗ℚ` | Check corrected |
| 5.4 | DG algebra over `R_Λ` | one base point, rotation number 1 | `|t| = −2`, while scalars lie in degree 0 | false; true over `ℤ` | Check corrected |
| 8.3, 8.5 | free action, trivial irreducible stabilizer | `S³ ⊔ S³`, `ψ` on the first sphere | stabilizer `{(1, e^{iθ})}` ≅ `S¹` | false for disconnected `Y` | connected hypothesis; product with corners |
| 9.4 | `H̄M(QHS) ≅ 𝔽₂[U^{−1}, U]]` | `S³` | uncompleted group countable; target of cardinality `2^ℵ₀`, containing `Σ_{n≥0} Uⁿ` | needs the completion | completed groups defined |
| 10.2 | trivial-`G` case is finite spectra | `(∨_{n≥1} S¹, 0)` | `H₁ = ⊕_{n≥1} ℤ` | false for the whole category | restricted to finite CW objects |
| 10.3 | sign of the flow | `V = ℝ`, `l = −1`, `c = 0` | downward: index `S¹`, desuspended `S⁰`; upward: `S⁰`, then `S^{−1}` | upward is wrong | downward field, Check added |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | EmbeddedContactHomologyDictionary §1.3 | yes (PR #6433 at ad50762) | yes | orbit sets |
| 4.2 | EmbeddedContactHomologyDictionary §1.4 | yes (PR #6433 at ad50762) | yes | weighted links and `H₂(Y, α, β)` in three-manifolds; this section is the general form |
| 4.2 | AlgebraicTopology §2.1; ContactGeometry §2.1 | yes | yes | unchanged this round |
| 4.3 | EmbeddedContactHomologyDictionary §3.1 | yes (PR #6433 at ad50762) | yes | `c_τ` for positively transverse weighted links; Checks recomputed above |
| 4.3 | CharacteristicClasses §3.0 | yes | yes | unchanged this round |
| 5.4 | SymplecticFieldTheory §0.3 | yes | yes | over `ℚ`; used only after `⊗ℚ` |
| 5.4 | SymplecticFieldTheory §0.5 | yes | yes | states the signed Leibniz rule over `A(V)`; here it is applied with Laurent coefficients in degree 0 |
| 5.4 | DGAInfinity §1.1 | yes | yes | `TauCeti.IsDGAlgebra`; over `ℤ` in general |
| 8.5 | SeibergWittenTheory §10.1 | yes | yes | unchanged this round |
| 10.2 | GeneralizedCohomology §§2.4, 5.1 | yes | yes | finite cell spectra in the stable category |
| 10.3 | SpinGeometry §6.3 | yes | yes | unchanged this round |

## Checks

Dependency gate (`gate --candidate … --only SymplecticContactAndFloerTopologyDictionary --order merge-order/ORDER.txt`):

```
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
```

Sections gate (`gate --sections … --name SymplecticContactAndFloerTopologyDictionary`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 73c82ecef7e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Signs:

```
signs: 0 problem(s)
```

Sources (`sources check packages/SymplecticContactAndFloerTopologyDictionary/sources.toml`):

```
packages/SymplecticContactAndFloerTopologyDictionary/sources.toml: 0 problem(s)
```

`roadmaps resolve` on the README found no unresolved cross-roadmap citations and no unresolved Lean
names. `plan.json` parses as JSON. This design lane has no Lean file, so nothing was elaborated.

## Notes for the maintainer

- The roadmap now cites EmbeddedContactHomologyDictionary §§1.3, 1.4 and 3.1. That roadmap is defined
  only by open PR #6433, so the merge-order paragraph should name it. The gate placed this roadmap
  after it.
- Man03 §6 (Man03 lines 796–797) writes the cut-off field as `u^µ_λ · (l + p^µ_λ c)` without a
  sign, while §1 (Man03 line 84) follows `ẋ = −(l + p^µ_λ c)x`. §10.3 takes the sign from §1, the
  one consistent with the desuspension. The one-dimensional Check records why.
- The new source AK22 came from `sources fetch` (certified, open repository). Its locator scheme
  is "section".
- `plan.json` test names changed: `filed_form` → `moved_set_variant` (2.4) and `pointed_form`
  (6.3). New tests: `ech_agreement` (4.2, 4.3), `descent` (5.3), `disconnected_triples` (8.5),
  `completion_needed` (9.4), `flow_sign` (10.3). New API: `completedHM` (9.4). No section numbers
  changed, and no name another roadmap cites was renamed.

## Beyond the filed text

- The blown-up configuration space of a disconnected three-manifold, as a product with corners, and
  the stabilizers of the single-`r` space (§§8.3, 8.5).
- The completed monopole Floer groups `ȞM_•`, `ĤM_•`, `H̄M_•` and the Check that the completion is
  needed (§9.4).
- The one-dimensional sign Check for the Conley index flow (§10.3).
- The finite-CW subcategory in the trivial-group case and the infinite wedge outside it (§10.2).
- The criterion for descent of a base-pointed potential, the unknot counterexample (§5.3), the
  even-jump hypothesis and the odd-jump counterexample (§5.4).
- The rational comparison with SymplecticFieldTheory §0.3 and the DG comparison over `ℤ` (§5.4);
  augmentations exist only when every `|t_i| = 0` (§5.5).
- The agreement of §§4.2–4.3 with EmbeddedContactHomologyDictionary §§1.3, 1.4 and 3.1 in
  dimension three.
- The definition of `c_SH` and the agreement with the first Gutt–Hutchings capacity (§2.2).

## Doubts about the filed text

- The filed "Relative first Chern number" needs "EmbeddedContactHomology (orbit sets and relative
  classes H₂(Y, α, β))". The board has no roadmap of that name. I read it as
  EmbeddedContactHomologyDictionary, the roadmap of open PR #6433, which states exactly those
  notions in §§1.3–1.4.
- The filed "Legendrian contact differential graded algebra" allows "at least one" base point per
  component, with central `t_i` and `∂t_i = 0`. With an odd base-point degree this is inconsistent:
  the graded Leibniz rule gives `∂(ta) = −t∂a` and `∂(at) = t∂a`. The design keeps several base
  points but asks for even jumps (corrected: F04 pattern, below).

## Filed text

| Filed definition | Where | Status |
|---|---|---|
| Ekeland–Hofer–Zehnder capacity | §2.2 | reworded: the filed agreement "with the … symplectic homology capacities (theorems)" is now carried; cited: AK22, Introduction, Corollary (proved in §11), with AAO08 Theorem 1.3; GR24 Theorem 1.2 for the first Gutt–Hutchings capacity |
| Ekeland–Hofer capacity | §2.4 | same (process wording only, N01) |
| Relative first Chern number | §§4.2–4.3 | reworded: the filed need "EmbeddedContactHomology (orbit sets and relative classes H₂(Y, α, β))" is now carried as EmbeddedContactHomologyDictionary §§1.3, 1.4 and 3.1; §§4.2–4.3 are the general forms and agree in dimension three |
| Maslov potential | §5.3 | same: the filed `ℤ/2r` form and its Checks are unchanged; the corrected Check is on the base-pointed form beside it |
| Legendrian contact differential graded algebra | §5.4 | corrected: F04, F03, F09. Filed: "base points … (at least one per component) and a Maslov potential"; new: "a base-pointed Maslov potential whose jump at every base point is even". Filed needs "SymplecticFieldTheory Layer 0 (free supercommutative algebras, odd derivations)" and "DGAInfinity Layer 1" are kept as comparisons after `⊗ℚ`, and over `ℤ` (over `R_Λ` when every `|t_i| = 0`) |
| Microlocal merodromy | §6.3 | same (process wording only, N01) |
| Lagrangian brane; Lagrangian Floer cochain complex | cited: WrappedFukayaCategoriesDictionary §§5.1–5.3, 6.1–6.5 | same (process wording only in Scope and the supplier contract, N01) |
| Seiberg–Witten configuration space | §8.3 | corrected: F05. Filed Check 2: "the stabilizer of a reducible configuration is the constant circle, and that of an irreducible one is trivial"; new: the same for connected `Y`, and for disconnected `Y` the locally constant `u` equal to 1 where `Ψ ≢ 0` |
| Blown-up configuration space | §8.5 | corrected: F05. Filed: "For a closed oriented Riemannian 3-manifold Y … The gauge group acts freely"; new: that definition for connected `Y`, and for disconnected `Y` the product `Π_i C^σ(Y_i, s_i)`, a Hilbert manifold with corners after the quotient, on which the action is free factorwise. Filed Checks 1–3 carried for connected `Y` |
| Moduli space of Seiberg–Witten trajectories | §§9.1–9.2 | corrected: F05. Filed: "a closed oriented Spinᶜ 3-manifold Y"; new: `Y` connected throughout Layer 9 |
| Monopole Floer chain complex | §9.3 | corrected: F05 (`Y` connected throughout Layer 9); otherwise unchanged |
| Monopole Floer homology | §9.4 | corrected: F05. Filed: "a closed oriented 3-manifold Y"; new: `Y` connected. The filed uncompleted groups and Checks are kept; the completed groups are added beside them (F06) |
| Seiberg–Witten Floer homotopy type | §10.3 | reworded: the flow is that of the downward cut-off field `−u^µ_λ (l + p^µ_λ c)` (F01); the filed "Seiberg–Witten flow l + c" names the field whose negative the trajectories follow |
