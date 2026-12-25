<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44722#issuecomment-8052928143 -->
Red team round 2 pass b (claude) of 3746e25

Verdict: accepted

**Source independence:** 33 passages compared with 5 sources (DWZ08, BDT20, CS26, BW25, BAL24), none shared beyond formulas and definitions the mathematics forces; largest share DWZ08, 52 of 273 locators; contents compared with DWZ08: independent (§§5.1–5.3 draw on its §3, §§5.4–5.7 on §4, §5.8 on §5, §5.9 on §7, §5.10 on §§6 and 8; its §2 is the supplier unit, its §§9–13 are absent, and the order is forced by the *Needs:* lines of §§5.2–5.10).

**Research link:** Layer 5 states the notions of Derksen–Weyman–Zelevinsky (2008) that Casals–Gao (2024) and Brown–Wemyss (2025) use; Layers 1–3 those of Brunat–Dudas–Taylor (2020), Späth (2025), Cabanes–Späth (2026) and Ruhstorfer (2022, 2025); Layers 6–7 those of Færgeman–Raskin (2025). Rests on the README's sources and the filed list, five opened in this pass.

**Scope:** mainstream mathematics — representation theory; headline sources Lusztig, CRM Monograph Series 18 (AMS, 2003); Derksen–Weyman–Zelevinsky, Selecta Math. 14 (2008); Brown–Wemyss, Forum Math. Pi 13 (2025). Venues read from the README's references and the manifest's DOIs, not at the publishers' pages. No cited author is the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and one format note, none blocking. Every finding of
round 1 is repaired at this head and no repair introduced an error. The second full pass, aimed at
what round 1 left open (the proofs inside DWZ08 that §5.7 reuses with loops, the definitions taken
from BDT20 and CS26, the two supplier edges the repair added, the Lean predicates on elements that
are not potentials), found nothing that makes a stated result false, unsupported or unowned.

## Round 1 findings, verified at this head

- **Pass a F01 and pass b F01 (§1.2, the coordinate on `T_s` called "not symmetrizing"): repaired.**
  The Check now reads "The coordinate on `T_s` instead of `T_1` is not the canonical trace … In type
  `A₁` it is still a trace with nondegenerate form, the algebra being commutative and the matrix of
  determinant `−1`; in type `A₂` … it is not a trace: `T_t · T_{ts} = c T_{ts} + T_s` has coordinate
  `1` on `T_s`, while `T_{ts} · T_t = T_{tst}` has coordinate `0`" (README lines 198–204). Recomputed:
  `T_t T_t T_s = (cT_t + 1)T_s = cT_{ts} + T_s`; `tst` is reduced of length `3` in `A₂`.
- **Pass a F02 (rank-one Cherednik algebras owned twice): repaired.** §4.2 has the bullet "Rank one:
  … `H_{t,c}` is the Crawley-Boevey–Holland algebra `(T(V) ⋊ W)/([x, y] − z)` of McKaySkewGroup
  §§5.1 and 5.3 … `z = −t + 2 Σ_{s ∈ S} c(s) s`" (lines 933–938), the *Needs:* line, the Layer 4
  Dependencies, the scope section and the supplier entry name McKaySkewGroup §§5.1 and 5.3.
  Recomputed: `[y, x] = t − 2Σc(s)s` gives `xy − yx = −t + 2Σc(s)s`; in the supplier's
  `Suggested.lean`, `cbhRelator V b z` is `ι(b 0)ι(b 1) − ι(b 1)ι(b 0) − z` for any group and any
  two-dimensional `FDRep`, so `b 0 = x`, `b 1 = y` is the right order and non-faithful actions are
  covered.
- **Pass a F03 (§3.1, two associated projective representations): repaired.** The bullet now reads
  "two of them, `P` and `P′`, with the same restriction to `X` differ by a function
  `μ : A/X → ℂ^×` … in general `P′|_X = M P|_X M⁻¹` for an invertible `M`, and `P′` is such a
  multiple of `M P M⁻¹`" (lines 646–650). On `A = X = S₃`, `χ` of degree `2`, it gives `μ = 1` after
  conjugation.
- **Pass a C01 (layer-and-title citations of the completed path algebra): settled as disputed.** The
  reason holds: the unit `0.2` is not in RepresentationTheory/QuiverRepresentations on main, whose
  Layer 0 ends with `### 0.1`, so a `§0.2` on a *Needs:* line cannot resolve before the unit is
  applied. Not raised again.
- **Pass a C02, C03, C04, N01, N02; pass b C01, C02, C03, N01, N02, N03: applied.** Witnesses: the
  docstring of `IsRightEquivalent` ends "For finite arrow sets, such a `φ` is automatically
  continuous"; §2.5 defines "`π : 𝔤 → 𝔤(λ, −1)` the projection onto that weight space along the
  other weight spaces" (BDT20, Lemma 6.5, calls it the natural projection, BDT20 line 1001); §6.1
  reads "de Rham: `k` algebraically closed of characteristic `0`, `e = k`"; §7.3 cites "DG16,
  §1.4.2, after Corollary 1.4.3"; the module docstring says the §1.1 facts "are standard facts …
  not headline theorems"; §5.7 says "Both settings are targets of this section"; the unit's first
  Check uses "`1 − x` is a unit of `k[[x]]`, and its image would be `−x`"; §4.2 says BAL24 defines
  the homogenized family "in the exchanged convention" (BAL24 lines 324–335: `x ∈ 𝔱`, `y ∈ 𝔱*`,
  the same pairing); §1.2's *Needs:* line lists TypeAHeckeAlgebras §§1.1 and 1.4; the Layer 6
  Dependencies list every item of the *Needs:* lines of §§6.1–6.5.
- **No repair introduced an error.** Each changed sentence was recomputed (rows marked "r1" in the
  tables below).

## C01 — §§7.7 and 7.10 ask only `char k = 0`, while the de Rham context they work in asks `k` algebraically closed

A consumer who cites §7.10 alone reads "Let `char k = 0`, `e = k`" (line 1989) and §7.7 "Let
`char k = 0`" (line 1888), and takes the stack of de Rham local systems and the Whittaker
coefficient to be defined here over any field of characteristic zero. Both sections use `D(X)` "of
§6.1", and §6.1 now defines the de Rham context only for "`k` algebraically closed of
characteristic `0`, `e = k`" (line 1408), the coefficient field `e` being algebraically closed
throughout Layers 6 and 7 (line 1398). Nothing stated is false, since `e = k` already forces it;
the hypothesis is only out of sight. Writing "Let `k` be algebraically closed of characteristic
`0`" (or "in the de Rham context of §6.1") at the head of §§7.7 and 7.10 would say it where it is
used.

## N01 — The Dependencies paragraphs of Layers 3 and 5 say less, or more, than the *Needs:* lines of their sections

Layer 3 (line 858) gives for §3.6 only ModularCharactersAndBlocksPartII §§6.3, 6.4 and 9.2, where
its *Needs:* line also has ModularCharactersAndBlocksPartII §1.1 and
RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2 and 7.1, and it attaches
FiniteGroupInvariants §1.5 to §3.6 as well as §3.7. Layer 5 (line 1385) says "All sections use"
the completed path algebra, where only §§5.1, 5.3, 5.4, 5.6 and 5.7 list it. The *Needs:* lines are
right.

## The pass: `Suggested.lean`

No Lean command was run. The file has no `variable` line: every hypothesis is in the declaration's
own signature, which I compared with the README statement and with its elaborated type. I opened the pinned definitions the predicates rest on:
`TauCeti.PathAlgebra.cyclicDerivative` sends a path that is not a cycle to `0`
(`cyclicDerivative_ofPath_of_ne`) and kills the commutator submodule
(`commutatorSubmodule_le_ker_cyclicDerivative`), and it sends a cycle traversing `v`, then `a`, then
`u` to `ofPath v * ofPath u`, which is the README's `a_{k+1} ⋯ a_d a₁ ⋯ a_{k−1}`;
`CoxeterMatrix.HeckeAlgebra.T_mul_self` is `T_i T_i = c • T_i + 1`.

| declaration | section, context | instances tried | values computed on each side | result |
|---|---|---|---|---|
| `heckeCanonicalTrace` | §1.2; `[CommRing R]`, `c`, `cs` explicit | `A₁` | `τ(T_1) = 1`, `τ(T_s) = 0` | coordinate on `T_1` |
| `heckeCanonicalTrace_Tw_mul_Tw` | §1.2; adds `[DecidableEq W]` | `A₁`: `x = y = s`; `x = 1, y = s`; `A₂`: `x = t`, `y = ts`; `x = ts`, `y = st`; zero ring; infinite dihedral, `x = s`, `y = t` | `τ(cT_s + 1) = 1`, `s·s = 1`; `0`, `s ≠ 1`; `τ(cT_{ts} + T_s) = 0`, `t·ts = s ≠ 1`; `T_{ts}T_{st} = T_tT_s^2T_t = cT_{tst} + cT_t + 1`, `τ = 1`, `ts·st = 1`; `0 = 0`; `T_{st}`, `0` | true |
| `ArrowQuiver` and its two instances | Layer 5; `[Finite V]` on the second | `V = Unit`, `A = Fin d`; `V` empty | `d` loops; the zero algebra | carrier only |
| `completedPathAlgebra` | Layer 5; `[Field k] [Quiver Q] [Finite Q]` | one loop; acyclic `1 → 2` | `k[[x]]`; all series finite, `kQ` | as README |
| `IsCyclicallyEquivalent` | §5.1; implicit `k, Q` | `xy`, `yx`; a path `p : j → i ≠ j` and `0`; `x²` and `0` on one loop | `xy − yx` a commutator; `p = [e_i, p]`; `k[x]` commutative, commutators `0`, not equivalent | degreewise closure of commutators |
| `IsRightEquivalent` | §5.4; `[Finite V]`, arrows arbitrary | `x²`, `x² + x³`, `char ≠ 2` and `char 2`; a `W` with a non-loop arrow in degree one | `φ(x) = x(1+x)^{1/2}`; `P = k[[x]]` against `k[[x]]/(x²)`; `φ` preserves corners, so non-cyclic parts stay non-cyclic and do not touch the cyclic class | as README |
| `directSumPotential` | §5.4; real body | `ab` on `{a, b}`, `c³` on `{c}` | `ab + c³` on `A ⊔ B`, degreewise in the grading | as README |
| `IsTrivialPotential` | §5.5 | `ab`; `0` on `{a, b}`; `x²` in `char ≠ 2` and `char 2`; the non-cyclic path `ba` on `1 → 2 → 3` | span `{a, b}`; `0`; `kx`; `0`; `∂(ba) = 0` by the pinned lemma, so not trivial | agrees with `P = R`; a junk non-cyclic term cannot make a potential trivial |
| `IsReducedPotential` | §5.6 | `abc`; `ab`; `abab`; `W = x`; `ba` non-cyclic | reduced; `ab` no commutator; reduced; a loop is no commutator (`[e_i, x] = 0`); reduced | as README |
| `exists_isRightEquivalent_directSumPotential` | §5.7; `[∀ i j, Finite (A i j)]`, `hk`, `h₀`, `h₁` | no arrows; `V` empty; `W = x` (excluded by `h₁`); `x²`, `char 2`, one loop (excluded by `hk`); `ab + ba`, `char 2`, no loops; `ab + c³`; `x² + x(xy + y²)` | `B = C = ∅`; trivial; degree-one parts are preserved, no splitting; `λ²x²` never a commutator and `∂ = 0`, no splitting; `ab + ba ∼ 2ab = 0`, reduced, `B = ∅`; `B = {a, b}`, `C = {c}`; one step gives `x² − xwy/2 − w²/4 + w²y/4` | true; both exclusions are counterexamples without the hypothesis |
| `isRightEquivalent_of_directSumPotential` | §5.7; all arrow sets finite; no `h₀`, `h₁` | `ℝ`: `x²` against `−x²`; a `W` with `W^{(0)} ≠ 0` | they are not two splittings of one `W` (`λ² = −1` has no real root); `φ(W)^{(0)} = W^{(0)}` is then no commutator, hypotheses `e`, `e′` fail | true: the trivial summand is the nondegenerate part of `W^{(2)}`, unique up to isometry; `h₀`, `h₁` follow from `e` |
| `natCard_arrows_reduced_eq_corank` | §5.12; `d`, `h₀`, `h₁ : coeff 1 f = 0` | `x² + y³`; `x²y`; `xy + yx`, `char ≠ 2` and `char 2`; `x²`, `char 2`; `d = 0` | `2 − 1`; `2 − 0`; `2 − 2` and `2 − 0`; `e` unsatisfiable; `0 = 0` | true in every characteristic: `rank(C + Cᵀ)` is invariant under changes of arrows and under adding commutators (`E_ij − E_ji` is antisymmetric), equals `|B|` on a splitting, and `d = |B| + |C|`; no truncated subtraction |

Headline theorems of the README: the canonical trace identity (§1.2), the splitting theorem (§5.7,
existence and uniqueness), the corank theorem (§5.12), generic degrees and families (§§1.3–1.7).
The first two and the first clause of the third are stated; the second clause of the third and the
fourth are named in the module docstring with what is missing. None of the three theorems follows
from one library lemma: the pinned `GroupTheory/Coxeter/Hecke` files have no trace, and the only
canonical trace is `TauCeti.TypeAHeckeAlgebra.canonicalTrace_Tw_mul_Tw` on another carrier. No
`set_option`, no `lemma`, no sorry'd data, no padding.

## The pass: README targets

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| Conventions 2, 4, 5 | `A₁`; the 3-cycle; `ℤ/2` | `(T−v)(T+v⁻¹) = T² − (v−v⁻¹)T − 1`; `abc`: `t(a) = h(b)`, `t(b) = h(c)`, `cba`: `t(c) = 1 ≠ 3 = h(b)`; `t − 2cs` | hold |
| §1.1 | `M_n(K)` with `tr`, `tr/n`, `n·tr`; `K[S₃]` | `Σ tr(E_ij)E_ji = 1`; `n`; `1/n`; `6, 6, 3` | hold |
| §1.2 (r1) | `A₁`, `A₂` | Schur elements `1 + v²`, `1 + v⁻²`; Gram `(0 1; 1 c)`, `det −1`; `1` against `0` in `A₂` | hold |
| §1.3 | `1`, `sgn`; `S₃`; `B₂` | `P/P`; `P(t)/P(t⁻¹) = t^N`; `(1+t)(1+t+t²)/(t⁻¹+1+t) = t + t²`; `1 + t(t+1)² + t(t²+1) + t⁴ = (1+t)(1+t+t²+t³)` | hold |
| §1.4 | `a = 0` | `m₊v − m₋v⁻¹ ∈ ℂ[v]` forces `m₋ = 0` | holds |
| §1.5 | `B₂`, `Ind_{⟨s⟩}(sgn)`; `J = ∅` | `sgn + ρ + ε`, `1 + 2 + 1 = 4`, `a = 4, 1, 1`; regular representation, only `1` has `a = 0` | `j = ρ + ε`; `j(1) = 1` |
| §1.6 | `A₁`, `S₃`, `B₂`, with and without the `⊗ sgn` clause; full induction | singletons; `j(sgn_J) = ρ` in `S₃`; `{1}, {sgn}, {ρ, ε′, ε″}`; one class of five | hold |
| §1.7 | `B₂` | `ρ ⊗ sgn ≅ ρ`, `a = 1 ≠ N − 1 = 3` | holds |
| §2.1 | `SL₂`, `PGL₂` | both `q(q² − 1)` | holds |
| §2.2 | `PGL₂(q)`, `q` odd; `N_{PGL₂}(T)` | the involutions of the tori of orders `q − 1` and `q + 1`: exactly one lies in `PSL₂(q)` (`q ≡ 1` or `3` mod `4`), so two classes; `|H^F/T^F| = 2` | hold |
| §2.3 | `SL₂(q)`, `s` of order two in a split torus; the degree rule for a disconnected centralizer | `ε_Gε_{T*} = 1`, `⟨χ_i, R⟩ = 1 = ⟨λ_i, Ind 1⟩`; `(q² − 1)/(2(q − 1))`; `[G:C°]_{p′}ψ(1)/|A_ψ| = [G:C]_{p′}·ψ(1)[A:A_ψ]` | hold |
| §2.4 | `e = 0`; regular `e`; `GL₂` | `L = T`, `λ` trivial; `2ρ^∨` even; `diag(t², 1) ⊄ SL₂` | hold |
| §2.5 (r1) | `GL_n`; `−λ` in (KD1) | `(u−1)(v−1)` of weight `≥ 2i ≥ i + 1`; `γ = π ∘ φ` additive modulo `𝔤(λ, ≤ −2)`, kernel `U(λ, −2)` | holds, as BDT20, Definition 6.1 and Lemma 6.5 |
| §2.6 | `e = 0`; `GL₂` | `ζ(1)·q^{dim/2} = q^{dim}`; `q(q−1)²(q+1)`, `(q−1)²(q+1)` | hold |
| §3.1 (r1) | `A = X = S₃`; `(Q₈, Z, χ)` | conjugate, then `μ = 1`; `μ : Q₈/Z → ℂ^×` | holds |
| §3.2 | `A = X = C₂`; `J = X(J ∩ H)` | `H = C₂` forced, `1 ≠ −1`; Dedekind | hold |
| §3.3 | `ℓ ∤ |A|`; `S₃`, `ℓ = 5` | `C_A(1) = A ≤ H`; `Z(S₃) = 1` | hold |
| §3.4 | `A₅`, `ℓ = 2` | `1, 3, 3, 5` of height zero, `4` of defect zero | holds |
| §3.5 and Examples | centralizer in `X ⋊ Γ_χ`; `A₅`, `ℓ = 2, 5`; `SL₂(5)`, `ℓ = 5` | `γ = inn(x⁻¹)` fixes `S` only for `x ∈ N_X(S)`; `4 = 4` twice; `8 = 8`, four faithful on each side (`2, 2, 4, 6`; `1, 1, 2, 2` of the dicyclic group of order `20`, `20 = 4 + 16`) | hold; the definition is CS26, Definition 2.7 |
| §§3.6, 3.7 | central defect; `Z(H) = 1` | `N_G(D) = G`; `Z = 1` | hold |
| §4.1 | `α_s^∨`; hyperplane; `ℤ/3` | `α^∨ − ½(1 − λ⁻¹)·2α^∨ = λ⁻¹α^∨`; fixed; `λ = ζ⁻¹, ζ` | hold |
| §4.2 (r1) | `ℤ/2`; `S₂`; `S₃`; scaling; rank one | `t − 2cs`; `t − cs`, `cs`; `c·s_{ij}`, `t − cΣs_{ij}`; `[λy, x] = λt − λΣ`; `ab = 2`, `z = −t + 2Σc(s)s` | hold |
| §5.1 | `i ≠ j` | `e_ip − pe_i = p` | holds |
| §5.2 | `x²y`; `xy − yx`; `abc`; corners | `xy + yx`, `x²`; `0`; `bc, ca, ab`; `bc` runs from `1` to `3` for `a : 3 → 1` | hold |
| §5.3 | `x^{n+1}`; `xyz − xzy`; `x² − x³` | `(n+1)xⁿ`; three commutators; `x(2 − 3x)`, `k × k` against `k` | hold |
| §5.4 | `x²`, `x² + x³` | binomial coefficients have `2`-power denominators; in `char 2`, `2x + 3x² = x²` | holds |
| §5.6 | `W = x`, `φ(x) = x + x²`; `x²` in `char 2` | `φ(W)^{(2)} = x²`; `2x = 0` | hold |
| §5.7 (r1) | general `λ`; the fourth Check; `ℝ` | `λ(x − w/2λ)² + (x − w/2λ)(w + w′) ∼ λx² + xw′ − w²/4λ − ww′/2λ`; `w′ = −wy/2 ∈ 𝔪³`, the term `w²y/4 ∋ y⁵/4`; `c²x²` | hold |
| §5.7 route (iii) | the proofs of DWZ08, Propositions 4.9, 4.10, Lemmas 4.11, 4.12 (DWZ08 lines 687–834 and the appendix) | they use `J(S) ⊆ 𝔪²` for reduced `S`, cycles of length `≥ 3`, `T ∈ C²` with `∂T = C`, and the topology of the dual of a countable-dimensional space; none uses (4.1) | the route's claim is borne out; with loops `∂(λx²) = 2λx` spans in `char ≠ 2` |
| §5.8 | `A₃`; the 3-cycle at vertex `1`; degree one after premutation | `[ba]a*b*`; `c(b* + a**[ba]*)`, then `cb*`; a cycle through `k` twice has length `≥ 4`, once `≥ 3`, so no term of degree one | hold; the splitting theorem applies to the premutation |
| §5.9 | 3-cycle, `W = 0` | `[ba]a*b*` has no quadratic part | holds |
| §5.10 and Examples | `abc`; `(abc)²` | `(abc)ⁿ ∋ bc`; `J` generated by `bcabc` and rotations, `abc ∉ J`; mutation leaves the 2-cycle `a, [bc]` | hold |
| §5.11 | `x²`, `xy` in `char 2` | `0`; `(0 1; 1 0)` | holds; the notion is that of the Conventions of RightEquivalenceOfFormalPowerSeries, read at its open head |
| §5.12 | `xy + yx`; `x² + y³` | `C + Cᵀ = (0 2; 2 0)`; `k[y]/(y²)` | holds |
| §6.1 | `pt ⊔ pt`; `D_{𝔸¹}` | `(0, e) ↦ 0`; a compact filtered colimit of holonomic objects is a retract of one | hold |
| §6.3 | `X/G`; `𝔸¹` | `μ⁻¹(0)/G`, `pt/G`; `xξ = 0` | hold |
| §6.4 and Examples | `GL₂` | fibres: two points, one point, `ℙ¹` | hold |
| §6.5 | `G` finite; `G = 𝔾_m` | `G((t)) = G`; `End = e[c]` | hold |
| §7.3 | adjunction | `Hom(Eis_!F′, F) = Hom(F′, CT_*F)` | holds |
| §7.7 | torus; rank one | `i₀^!` of `exp` in degree `−1` is `e`; `dim = 1 − g`, shift `g − 1` | hold |
| §7.8 | `Spec e[ε]`; countable disjoint union | `Sing = 𝔸¹`; `∏e` against `⊕e` | hold |
| §7.10 | `d + tω` | `(t − t′)ω = d log f`, `f` constant | holds |
| the unit `0.2` | corner units; `x ↦ 1 + x` | `f − λe_i = −λ(e_i − f/λ)` invertible in the corner, image in `𝔪′`; `1 − x ↦ −x` | holds; `𝔪 ↦ 𝔪′` needs no finiteness of arrows, continuity uses `𝔪ⁿ = (𝔪)ⁿ` |

## Supplier citations

Every row was resolved at the head named in the section check below. "content" means I read the
section for what is used in this pass; "heading" means the section was found under that id and
title, its content having been read by round 1 pass b, whose table I did not repeat.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpringerResolutionAndCharacteristicCycles §11.3 | yes | yes | content: Hecke algebra with `(T_s−v)(T_s+v⁻¹)=0` |
| 1.2 | TypeAHeckeAlgebras §§1.1 and 1.4 | yes | yes | content: `canonicalTrace` in §1.4 |
| 2.1 | ReductiveGroups Layers 7 and 7a | yes | yes | heading |
| 2.1 | ReductiveGroups §7a.5 | yes | yes | heading: rational maximal tori |
| 2.1 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | heading: the dual group |
| 2.1 | DeligneLusztigTheory §1.2 | yes | yes | heading |
| 2.2 | DeligneLusztigTheory §§1.2, 1.8 | yes | yes | heading |
| 2.2 | RepresentationTheory/InductionRestriction Layer 5 | yes | yes | heading: Clifford theory over a normal subgroup |
| 2.3 | DeligneLusztigTheory §§1.2, 1.7 | yes | yes | heading: degree, sign |
| 2.4 | ReductiveGroups Layers 4, 7 and 7b | yes | yes | heading |
| 2.4 | NilpotentOrbits §§2.1, 2.2 | yes | yes | heading |
| 2.5 | ReductiveGroups Layer 4 | yes | yes | heading |
| 2.6 | ReductiveGroups §7i.1 | yes | yes | content: regular characters, `Γ_ψ` |
| 2.6 | RepresentationTheory/InductionRestriction Layer 2 | yes | yes | heading |
| 2.6 | RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups §2.1 | yes | yes | heading |
| 3.1 | RepresentationTheory/InductionRestriction §§7.2, 7.5 | yes | yes | content: `ρ(g)ρ(h) = α(g,h)ρ(gh)`; `IsProjectiveInertiaExtension` |
| 3.2 | RepresentationTheory/InductionRestriction §7.5 | yes | yes | content: `tensorRep` |
| 3.3 | RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | content of §4.2: transport by isomorphisms |
| 3.4 | ModularCharactersAndBlocksPartII §§6.3, 6.4 | yes | yes | heading |
| 3.5 | ModularCharactersAndBlocksPartII §1.1 | yes | yes | content: `(s·χ)(g) = χ(s⁻¹•g)` |
| 3.5 | ModularCharactersAndBlocksPartII Layer 1 | yes | yes | heading |
| 3.6 | ModularCharactersAndBlocksPartII §§1.1, 6.3, 6.4, 9.2 | yes | yes | content of §9.2: the `A₅` Check |
| 3.6 | RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | heading |
| 3.7 | FiniteGroupInvariants §1.5 | yes | yes | heading: quasisimple groups |
| 3.7 | ModularCharactersAndBlocksPartII §§6.3, 6.4, 9.2 | yes | yes | heading |
| 4.1 | ReflectionInvariantTheory Layer 2 | yes | yes | heading |
| 4.2 | McKaySkewGroup §§3.1, 3.2, 5.1 and 5.3 | yes | yes | content of §§5.1, 5.3 and of `cbhRelator` |
| 4.2 | ReflectionInvariantTheory Layers 2 and 3 | yes | yes | heading |
| 5.1, 5.3, 5.4, 5.6, 5.7 | RepresentationTheory/QuiverRepresentations Layer 0 (its section on the completed path algebra) | Layer 0 yes; the section is the unit this package adds | yes, in the unit | content: Layer 0 on main ends with `### 0.1`; `0.2` is free and nowhere mentioned there |
| 5.2 | ZigzagPreprojective §6.1 | yes | yes | content: `d(a*) = ∂_a W` |
| 5.3 | DonaldsonThomasTheoryDictionary §4.2 | yes (open head) | yes | content: `kQ/(∂_a W)` |
| 5.8 | ClusterAlgebras §1.1 | yes | yes | content: matrix mutation |
| 6.1 | SpringerResolutionAndCharacteristicCycles §§8.1, 9.1, 9.2 and 9.4 | yes | yes | heading |
| 6.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes | yes | content: `D^b_c(X, Λ)`, `Λ ∈ {ℚ, ℂ}`, separated `X` |
| 6.1 | EnhancedDerivedSheaves §0.1 | yes | yes | heading |
| 6.1 | EnhancedDerivedSheaves E5:presentability.1 | yes | yes | heading: ind-completion |
| 6.1 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | heading |
| 6.1 | EtaleDualityAndPerverseSheaves Layer 2 | yes | yes | heading |
| 6.2 | QuasicoherentSheavesOnPrestacks §2.1 and QuasicoherentSheavesOnPrestacks Layer 7 | yes (open head) | yes | heading |
| 6.2 | SchemeAndStackFoundations §§1.19, 1.21 | yes | yes | heading |
| 6.2 | EnhancedDerivedSheaves E3.1 | yes | yes | heading: Kan extensions and finality |
| 6.2 | EnhancedDerivedSheaves E5:presentability.2 | yes | yes | heading: limits of presentable categories |
| 6.2 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | heading |
| 6.3 | SpringerResolutionAndCharacteristicCycles §8.5 | yes | yes | heading |
| 6.3 | EtaleCohomologyFoundations §F.2.3 | yes | yes | heading |
| 6.3 | SchemeAndStackFoundations §§1.19 and 1.22 | yes | yes | heading |
| 6.4 | ReductiveGroups Layers 7 and 7b | yes | yes | heading |
| 6.4 | SchemeAndStackFoundations §1.21 | yes | yes | heading |
| 6.4 | SpringerResolutionAndCharacteristicCycles §2.1 | yes | yes | heading |
| 6.4 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | heading |
| 6.5 | MixedHodgeModulesAndIrregularHodgeTheory §2.3 | yes | yes | heading |
| 6.5 | FormalConnectionsOpers §§3.1, 3A.5 | yes | yes | heading |
| 6.5 | GlobalShtukasAndFunctionFieldLanglands §1.7 | yes | yes | content: the `𝔾_m` Check |
| 6.5 | GeometricRepresentationCategories §1.1 | yes | yes | heading |
| 6.5 | ReductiveGroups §6A.4 | yes | yes | heading: Levi decomposition, all complements |
| 7.1 | FormalConnectionsOpers §§3.1, 3A.5 | yes | yes | heading |
| 7.1 | GlobalShtukasAndFunctionFieldLanglands §§1.1, 1.7 | yes | yes | heading |
| 7.1 | KloostermanSheavesAndBesselIsocrystals §1.3 | yes | yes | heading |
| 7.1 | GeometricSatakeAndFusion §2.4 | yes | yes | heading |
| 7.1, 7.2, 7.3, 7.4, 7.7 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | heading |
| 7.2 | ReductiveGroups Layer 7b | yes | yes | heading |
| 7.3 | GlobalShtukasAndFunctionFieldLanglands Layer 0 | yes | yes | heading |
| 7.4 | NilpotentOrbits Layer 1 | yes | yes | heading |
| 7.4 | GlobalShtukasAndFunctionFieldLanglands §0.1 | yes | yes | heading |
| 7.5 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 | yes (open head) | yes | heading |
| 7.5, 7.6, 7.10 | EnhancedDerivedSheaves E5:presentability.2 | yes | yes | heading |
| 7.6 | QuasicoherentSheavesOnPrestacks §2.2 | yes (open head) | yes | heading |
| 7.6 | AutomorphicGaloisRepresentationsPartII AG2.6.13 | yes | yes | heading |
| 7.7 | VirtualFundamentalClass §0.2 | yes | yes | content |
| 7.8 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 | yes (open head) | yes | heading |
| 7.8 | EnhancedDerivedSheaves E5:presentability.1 and EnhancedDerivedSheaves E5:presentability.2 | yes | yes | heading |
| 7.8 | LanglandsParameterStacks §§1.16, 1.17 | yes | yes | content: `H¹(L^∨) → Ext²_B(N, N)` in §1.17 |
| 7.9 | EnhancedDerivedSheaves E5:presentability.3 | yes | yes | heading: Verdier quotients |
| 7.9 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | heading |
| 7.10 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 and 7.4 | yes (open head) | yes | content of §7.4: the classifying stack |

The dependency check printed `depcheck: 125 roadmaps, 579 edges, 0 problem(s)`: no UPWARD, CYCLE or
`moved:` line. The section check printed `sections: 0 finding(s) against 2dbe21327936 (CYCLE,
UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Verified sound

- Read in full: the README (2412 lines, 49 numbered sections, each with its *Needs:* line),
  `Suggested.lean` (12 declarations and two instances), the unit added to
  RepresentationTheory/QuiverRepresentations, `additions.json`, `metadata.toml` and the filed text.
- Policy: the pull request changes only the package folder; no `set_option`, no `lemma`, no sorry'd
  data, no pull-request number, process narrative, machine path, source line number, `gap:` token
  or "must provide" in the README, the Lean file, the unit or the manifest. No citation of another
  roadmap is in a form the tools misread: every list of sections carries `§§`, every repeated
  roadmap its full name.
- The supplier addition: RepresentationTheory/QuiverRepresentations is on main; its Layer 0 has the
  single unit `### 0.1`, so the unit `### 0.2`, a heading of the same level with Checks and a
  *Needs:* line, is the next free id; the supplier's `Suggested.lean` carries nothing for Layer 0,
  so no declaration is owed; its source locators (DWZ08, Definition 2.2, (2.2), (2.3), §2 and
  Proposition 2.4) are those this README's supplier contract gives; no record line. Its statements
  were recomputed (last row of the targets table). Both planned statements have a record: the unit,
  and §5.11 of this roadmap with the sentence saying where the notion belongs.
- Ownership by object, on main and at the open heads: the completed path algebra of
  AnabelianGeometryAndNonabelianChabauty is that of a unipotent fundamental groupoid, another
  object; nilpotent singular support in LanglandsParameterStacks and
  ModularityAndLanglandsExtensions is on parameter stacks, cited by §7.8; no other roadmap states
  Schur elements of symmetric algebras, generic degrees, character triples, Jordan decompositions
  of characters, rational Cherednik algebras beyond rank one, right-equivalence of quivers with
  potential, `Shv_Nilp`, restricted local systems or geometric Whittaker coefficients.
- Library: 31 Tau Ceti and 6 Mathlib declarations the README names were found at the pins, among
  them `Representation.finrank_dvd_card`, `CoxeterSystem.parabolic`, `TauCeti.IceQuiver.mutation`,
  `LinearMap.BilinForm.exists_orthogonal_basis` (with `[Invertible (2 : K)]`, as the supplier
  contract says) and the later-factor-first product of `TauCeti.pathAlgebra`.
- Locators verified in the texts in this pass: 33, in 5 sources (DWZ08 17, BDT20 7, CS26 5, BW25 3,
  BAL24 1); round 1 verified 88 and 174. All support the claims made.
- Checks: the 113 Check bullets of Layers 1–5 read and the computational ones recomputed (tables
  above); of the 50 of Layers 6 and 7, 18 recomputed, the rest read against the definitions. None
  false, none found vacuous.
- Sibling citations: 75 rows, 78 section or layer ids in 31 roadmaps, all found; 20 read for
  content in this pass.
- The filed text was compared section by section (the line below). The rows `corrected: F02` (reduced part: the
  splitting theorem with loops a target, `W^{(1)} = 0` required), `corrected: F03` (zero-section
  case is `QLisse`) and `corrected: F01` (the loop group is not of ind-finite type) of the design
  repairs, and the round 1 row for the rank-one Cherednik algebra, were checked on the mathematics
  and hold; the slip `GlobalShtukasAndFunctionFieldLanglands §1.5` for `§1.7` is recorded;
  InfinityCategoryTheory and RightEquivalenceOfFormalPowerSeries are not suppliers of this roadmap,
  so EnhancedDerivedSheaves is cited and §5.11 states the Hessian corank.

Filed text: 28 sections compared; departures: none

## Not verifiable

- DM20, GM20, Car85 and Lus84 are cited by locator without a text. The Jordan decomposition formula
  of §2.3 with a disconnected centralizer was tested on `SL₂(q)` and its degree rule derived from
  the connected-centre case, not read in DM20, §11.5, or GM20, Theorem 2.6.22.
- The cited theorems of Layers 6 and 7 (AGKRRV, AG15, Ber17, Ber21, GLC1, RY24, LNY24, FGV01, Bei16,
  FR25) and the locators into Gec17, EG02, Lus14, CG24, Lus03, Spa25, Ruh22, Ruh25, EM10 and DG16
  were not reopened in this pass; round 1 opened those it lists.
- The declarations were read, not elaborated in this pass.

## Source issues

- none

Source independence: 33 passages compared with 5 sources (DWZ08, BDT20, CS26, BW25, BAL24), none shared beyond formulas and definitions the mathematics forces; largest share DWZ08, 52 of 273 locators; contents compared with DWZ08: independent (§§5.1–5.3 draw on its §3, §§5.4–5.7 on §4, §5.8 on §5, §5.9 on §7, §5.10 on §§6 and 8; its §2 is the supplier unit, its §§9–13 are absent, and the order is forced by the *Needs:* lines of §§5.2–5.10).

Research link: Layer 5 states the notions of Derksen–Weyman–Zelevinsky (2008) that Casals–Gao (2024) and Brown–Wemyss (2025) use; Layers 1–3 those of Brunat–Dudas–Taylor (2020), Späth (2025), Cabanes–Späth (2026) and Ruhstorfer (2022, 2025); Layers 6–7 those of Færgeman–Raskin (2025). Rests on the README's sources and the filed list, five opened in this pass.

Scope: mainstream mathematics — representation theory; headline sources Lusztig, CRM Monograph Series 18 (AMS, 2003); Derksen–Weyman–Zelevinsky, Selecta Math. 14 (2008); Brown–Wemyss, Forum Math. Pi 13 (2025). Venues read from the README's references and the manifest's DOIs, not at the publishers' pages. No cited author is the pull request's author.

## For the human reviewers

- The splitting theorem with loops over any field of characteristic other than `2` (§5.7, two Lean theorems) is in no cited source at that generality: DWZ08, Theorem 4.6, excludes loops; BW25, Theorem 4.5, is one vertex over `ℂ`.
- Licence: DM20, GM20, Car85 and Lus84 are cited by locator only (recorded as uncertified); no text was read.
- Not tested: journal venues were taken from the README's reference list and the DOIs in `sources.toml`; the texts read are the arXiv versions.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3746e25be6a833fcece1ded00395bf0ae6813c81", "job": "RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
