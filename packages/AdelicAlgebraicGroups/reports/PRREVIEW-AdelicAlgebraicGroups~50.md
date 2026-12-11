# Review of AdelicAlgebraicGroups (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** An incremental re-review of the 143 lines the folder changed since `e022175`. All of them are what the merge of `main` brought in (the local factors of congruence levels moved from §1.5 to a new §5.5, the number-field form of the archimedean Lie-group statement moved from §1.2 to a new §1.7, and bare `§k.n` citations in the changed lines); the pull request's own change to the folder is the same 258 insertions and 1 deletion as before. The moved statements were recomputed and their locators read; none is false. Accepted, with one small correction (the move leaves the *Needs* line of the new §4.15 pointing at §1.2 for a statement that now stands in §1.7) and one format note carried over, neither blocking. Nothing is left for a human to decide.

## C01 — The *Needs* line of §4.15 cites §1.2 for the Lie group `Z_M(F_∞)`, which §1.2 no longer states for a group over a number field: that is now §1.7.

Unit 4.15 takes "the real Lie algebra of `Z_M(F_∞)`" and the identity component of `Z_M(F_∞) ∩ Z_M(𝔸)^1` for `Z_M` over the number field `F`, and its *Needs* line (line 5243) reads "AA.1.2; AA.2.1; AA.3.1; AA.3.4; Mathlib `PontryaginDual`". At the head the previous review read, the archimedean item of §1.2 covered `G(F_∞) = (Res_{F/ℚ} G)(ℝ)` itself; at this head that item is stated for a group over `ℝ` only and says "§1.7 carries this to `G(F_∞)` for `G` over a number field `F`" (line 737), and the new §1.7 (line 1248) is where the Lie structure of `G(F_∞)` and the finiteness of its components are stated. An implementer of 4.15 who follows its *Needs* line therefore finds the statement for `𝐇` over `ℝ` and not for `Z_M(F_∞)`.

Add §1.7 to the *Needs* line of 4.15 (keeping §1.2 if the restricted-product comparison is also meant). No cycle arises: §1.7 needs only §1.2 and §1.4.

## N01 — Unit 4.15 needs Mathlib `PontryaginDual` (its *Needs* line names it), which neither the Dependencies of Layer 4 nor the contract *From Mathlib* lists; add it to both.

## Previous findings

The previous report had no findings and no small corrections; its format note at this head:

- N01 — not repaired: `PontryaginDual` still appears only on the *Needs* line of 4.15 ("*Needs:* AA.1.2; AA.2.1; AA.3.1; AA.3.4; Mathlib `PontryaginDual`"); written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.7 `G(F_∞) = (Res_{F/ℚ} G)(ℝ)` is a Lie group with finitely many components | `G_m`, `F = ℚ(i)`; `G_m`, `F = ℚ(√2)`; `μ₂`, `F = ℚ(√2)`; `F = ℚ` | `ℂ^×`, 1 component; `(ℝ^×)²`, 4 components; `{±1}²`, dimension 0, 4 components; `Res = G`, statement is §1.2's | holds |
| 1.2 archimedean item, restated for `𝐇` over `ℝ` only; *Needs* now §1.1 without §1.4 | `𝐇 = G_m`, `N = 1`; `𝐇 = μ₃` | image `diag(t, t⁻¹)` closed in `SL₂(ℝ)`, 2 components; `μ₃(ℝ) = {1}`, 1 component; no restriction of scalars used | holds; the cycle §1.2 ↔ §1.4 is gone |
| 5.5 local factors of `K₀(N)`, `K₁(N)`, `K(N)`; all four Checks | `N𝒪_v = ϖⁿ𝒪_v`, `n > 0`, `u = [[1,1],[0,1]]`, `l = [[1,0],[1,1]]`; `v ∤ N`; `N = 𝒪_F`; `F = ℚ(i)`, `N = (2+i)`, places over 5 | `u`: `c = 0`, `d − 1 = 0`, `(u − I)₁₂ = 1 ∉ ϖⁿ𝒪_v`: in `K₁`, not `K(N)`; `l`: `c = 1 ∉ ϖⁿ𝒪_v`: in none; `N𝒪_v = 𝒪_v`: all three `GL₂(𝒪_v)`; factor proper at `(2+i)`, full at `(2−i)` | holds |
| 5.5 `ι_v` is §1.6's inclusion for `GL₂`; *Needs* §1.2, §1.6, §5.2 | order of sections | §1.6 and §5.2 precede §5.5; §5.4's two *Needs* lines now list §5.5, which needs neither §5.4 nor a later unit | no cycle |
| 4.15 (touched by C01): Lie algebra of `Z_M(F_∞)` | `M = G = Res_{E/ℚ} G_m`, `E` imaginary quadratic; `M = SL₂` | `Z_M(F_∞) = ℂ^×`, `c_M` of dimension 2, `c_M^1` of dimension 1; `Z_M = μ₂`, `c_M = 0`: both are §1.7 applied to `Z_M` | statement holds; citation in C01 |

The rows of the previous review for the statements this change does not touch (2.8, 3.1, 3.9, 4.15 (i) and (ii), 3.6) stand as in the previous review, of `e022175`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 (archimedean item) | ReductiveGroups, layer 1 | yes, on `main` and at this head: *The dictionary and faithful representations* | yes: every affine group scheme of finite type over a field has a closed immersion into some `GL(V)` | the citation is unchanged; only the internal items of the *Needs* line changed |
| 1.2 (archimedean item) | RepresentationTheory/LieGroups, layer 2 | as in the previous review | as in the previous review | unchanged citation |
| 5.5 | GlobalNumberFields, layer 4 | yes, completed roadmap, *Layer 4: finite adeles* | yes: the finite adele ring and its restricted-product form, which the entrywise comparison uses | citation carried over from the former place of the unit in §1.5 |
| 1.5 (central power of the Weyl orbit) | ReductiveGroups, layer 7 | yes, *Layer 7: structure theory*, §7.2 | yes: the root datum and Weyl group of a maximal torus, which the product over `W` uses | citation as on `main` |
| 1.5 (central power of the Weyl orbit) | ReductiveGroupsPartII, RG2.1 | yes, *Layer RG2.1: relative roots and valued root data*, RG2.1.1–RG2.1.2 | yes: the rational torus and the relative root datum in the group of rational points, whose roots `α` the statement evaluates | citation as on `main` |
| 1.5 (local unimodularity) | ReductiveGroupsPartII, RG2.4 | yes, RG2.4.4, *iwasawa-integration-and-unimodularity*; `modularCharacter_eq_one` is declared in that roadmap's `Suggested.lean` | yes: `G(E)` is unimodular for `G` connected reductive over a nonarchimedean local field of either characteristic, which covers characteristic `0` | the archimedean case is cited separately to RepresentationTheory/LieGroups |
| 1.6 | GlobalNumberFields, layer 4 | yes, completed roadmap, *Layer 4: finite adeles* | yes: projections, elements supported at one place and the restricted-product condition of the finite adele ring | citation as on `main` |
| 1.6 (hyperspecial local factors) | ReductiveGroupsPartII, §RG2.3.1 | yes, *RG2.3.1 smooth affine models and their closures*, unit *reductive-model* | yes: a reductive `O`-model is a smooth affine model with connected reductive fibres, the condition of `TauCeti.reductiveCommHopfAlgPropertyOver`; its integral points are hyperspecial | the pull request adds RG2.3.10 to that roadmap and leaves RG2.3.1 as on `main` |
| 3.4 (Siegel covering, class numbers) | AnalyticNumberTheoryPartII, §5.3m | yes, *§5.3m Reduction theory and class numbers for `GL₂`* | yes: the covering `G(𝔸_F)=G(F)·ω·{a_λ:λ≥c}·Z⁺·K_𝔸`, finiteness of `G(F)\G(𝔸_(F,f))/U` for compact open `U`, and `h_F` classes for `U=GL₂(Ô_F)` (`gl2_classNumber`) | named as the `GL₂` case, not as an input of the general statement; AnalyticNumberTheoryPartII is earlier in the merge order |
| 3.4 (unipotent class number one) | GlobalNumberFields, layer 6 | yes, *Layer 6: additive strong approximation and ideles* | yes: density of `K` in the finite adeles, the case `N = G_a` from which the unipotent statement is built | citation as on `main` |
| 5.4 | GlobalNumberFields, layer 1 | yes, *Layer 1: weak approximation and multiplicative congruences* | yes: weak approximation at a finite set of real and finite places, which gives the surjectivity of the signs at the real places on `F^×` | citation as on `main` |
| 5.4 | GlobalNumberFields, layers 2 and 7 | yes, *Layer 2: moduli and ray class carriers*; *Layer 7: congruence subgroups and the ray-class dictionary* | yes: the ray class group of a modulus and its idelic quotient description, used for `F_+^×\𝔸_{F,f}^×/det U` and the narrow modulus | citation as on `main` |
| 5.4 | GlobalNumberFields, layer 4 | yes, *Layer 4: finite adeles* | yes: the valuations of a finite idele and its ideal, the fractional ideal `(t)` of the section | citation as on `main` |
| 5.4 (component sets) | ReductiveGroups, layer 6 | yes, *Layer 6: reductive and semisimple groups* | yes: the derived group and the simply connected predicate, under which `SL₂ = (GL₂)_der` enters the component-set argument | citation as on `main` |

- Source locators checked against the text, 5: [Borel], §1.4, (2), p. 8 (`borel` line 144: the isomorphisms of rational, adelic and archimedean points under restriction of scalars; printed page 8 from the running head at line 139); [Borel], §1.7, p. 8 (`borel` line 168); [Milne], §4, p. 42, congruence subgroups (`milne` line 1845); [Milne], Lemma 5.13 (`milne` line 2486); [Witte Morris], Theorem A4.6 (`witte-morris` line 18075).
- Seeded sample: of its targets, 5.5 (and the changed sentences of 5.2 and 5.4) fall in the changed passages and were checked as above; the others are untouched since `e022175`.
- The roadmap as a record: against the merge base `c62fffa` the folder differs by 258 insertions and 1 deletion, the same as before; no layer, item or id removed or renumbered by the pull request; `Suggested.lean` is `main`'s, unchanged. The 143 changed lines equal, line for line, the change of `main` between the two merge bases (`d2ef351` to `c62fffa`), up to the position of the KleinianGroups row below the three new consumer rows.
- Cross-roadmap citations resolved at this head, 14 (table). No other roadmap at this head cites *local-congruence-levels* under its former number.
- Description against this head, sentences on this roadmap: the new units §2.8, §3.9, §4.15, the changed definition in §3.1 and the consumer rows are as described; the pins named (Tau Ceti `f98bd9c`, Mathlib `9a422c5`) are those of the manifest. The merge changes nothing they state.
- Automatic checks: all passed. Dependency check: `depcheck: 27 roadmaps, 122 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; nothing shared.

Source independence: 2 passages compared with 1 source (changed passages only: §1.7 and the opening of §5.5 with [Borel] §§1.4 and 1.7), none shared; largest share [Borel], 51 of about 300 locators; arrangement not compared, as the change adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and with 4.15 feeds AutomorphicSpectralTheoryPartII; 2.8 feeds BorelRegulators' volume computations. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §2.4.

## Not verifiable

- The printed page numbers of [Milne], Lemma 5.13 (p. 57) and [Witte Morris], Theorem A4.6 (p. 435) were not read from a running head; the statements are at those numbers, and both locators are untouched by the change.

## Source issues

- none

## For the human reviewers

- none
