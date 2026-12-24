<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44722#issuecomment-8049650333 -->
Red team round 1 pass b (claude) of 12b470c

Verdict: needs_changes

**Source independence:** 60 passages compared with 11 sources, none shared; largest share DWZ08, 50 of 271 mentions; contents compared with DWZ08: independent (Layer 5 has seven sections inside DWZ08 §§3–4, none for its §§6 and 9–13; its order is forced by the `*Needs:*` lines of §§5.2–5.10).

**Research link:** Layer 5 states the notions of Derksen–Weyman–Zelevinsky (2008) used by Casals–Gao (2024) and Brown–Wemyss (2025); Layers 1–3 those of Brunat–Dudas–Taylor (2020), Späth (2025), Cabanes–Späth (2026), Ruhstorfer (2022, 2025); Layers 6–7 those of Færgeman–Raskin (2025). Rests on the README's sources, opened as listed above.

**Scope:** mainstream mathematics — headline targets in Lusztig, CRM Monograph 18 (AMS, 2003); Derksen–Weyman–Zelevinsky, Selecta Math. 14 (2008); Brown–Wemyss, Forum Math. Pi 13 (2025). Venues read from the manifest's DOIs, not at the publishers. The loop case in characteristic other than 2 generalizes these.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check of §1.2 says that the coordinate on `T_s` is not symmetrizing, but in type `A₁`, the case it computes, that coordinate is a symmetrizing trace

   A reader takes from this Check that the coordinate on `T_1` is singled out by the trace property
   and nondegeneracy, and the computation offered shows the opposite. In the second Check of §1.2
   (README line 198) the functional `τ′`, the coordinate on `T_s`, is given the Gram matrix
   `(0 1; 1 c)` on `(T_1, T_s)`. I recomputed it: `τ′(T_1 T_1) = 0`, `τ′(T_1 T_s) = 1`,
   `τ′(T_s T_s) = τ′(c T_s + 1) = c`. Its determinant is `−1`, a unit of every ring, so the form is
   nondegenerate; and the Hecke algebra of type `A₁` is `R[T]/(T² − cT − 1)`, which is commutative, so
   `τ′(ab) = τ′(ba)` for all `a, b`. By the definition of §1.1 (a trace whose form is nondegenerate)
   `τ′` is therefore a symmetrizing trace on that algebra. What the computation does show is the
   second half of the sentence: the form is not of the shape `δ_{xy,1}`.

   The smallest repair is to replace "is not symmetrizing" by what is true, for instance "is not the
   canonical trace: … its form … is not of the shape `δ_{xy,1}`". If the Check is meant to show that
   the coordinate on `T_s` fails to be a trace, the witness has to be noncommutative: in type `A₂`
   with simple reflections `s, t`, `T_t · (T_t T_s) = (c T_t + 1) T_s = c T_{ts} + T_s` has
   `T_s`-coordinate `1`, while `(T_t T_s) · T_t = T_{tst}` has `T_s`-coordinate `0`, for every ring
   with `1 ≠ 0` and every `c`. I tested both rewordings on the `A₁` instance that refutes the original:
   the first is true there, the second does not mention it.

**Summary.** One finding (a Check of §1.2 asserts something false), three small corrections and
three format notes. The three theorems of `Suggested.lean` are true as typed on every instance
tried, the supplier citations all resolve and state what is used, the dependency and section checks
are clean, and the filed text is carried with the corrections the earlier rounds recorded.

## C01 — §5.7 and the scope section call the splitting theorem without loops "cited", while the Summary and `Suggested.lean` make it a theorem the roadmap proves

Conventions item 8 says that a cited theorem "is not a target of this roadmap"; §5.7 (line 1173)
says that without loops the theorem "is DWZ08, Theorem 4.6 (cited)", and the scope section (line
2061) lists "the splitting theorem for quivers with potential without loops" among the results that
are only cited. But the Summary (line 25) lists the theorem, without loops or in characteristic
other than `2`, among "the theorems the roadmap proves", and
`exists_isRightEquivalent_directSumPotential` and `isRightEquivalent_of_directSumPotential` carry
the hypothesis `2 ≠ 0 ∨ no loops`, so the acceptance test asks for the loop-free case in every
characteristic, characteristic `2` included. An implementer cannot tell from the text whether that
case is owed. The route (i)–(iii) of §5.7 does cover it (with no loops there is no symmetric form to
diagonalize), so one sentence in §5.7 and in the scope section, saying that the loop-free case is
proved here by the same route, DWZ08's own, would make the four places agree.

## C02 — The bullet of §2.5 on BDT20, Lemma 6.5, uses a map `π` that the README does not define

In "`v ↦ π(φ(v))` is a surjective homomorphism `U(λ, −1) → 𝔤(λ, −1)`" (line 554) the symbol `π`
appears nowhere else. In the source it is the projection of `𝔤` onto its weight space `𝔤(λ, −1)`
(BDT20 line 1002). Adding "with `π : 𝔤 → 𝔤(λ, −1)` the projection onto the weight space" makes the
bullet readable; §2.6 uses this homomorphism for `[U(λ, −1)^F : U(λ, −2)^F]`.

## C03 — The first Check of the unit added to RepresentationTheory/QuiverRepresentations gives a reason that assumes what the unit has just proved

The unit (`additions/completed-path-algebra.md`) proves that every algebra homomorphism fixing the
vertex idempotents is continuous, by an argument on units. Its first Check then says that
`x ↦ 1 + x` defines no endomorphism of `k[[x]]` because "the series `Σ_n xⁿ` would go to
`Σ_n (1 + x)ⁿ`, whose constant term diverges", which presupposes that the endomorphism commutes
with infinite sums. The statement is true, and the unit's own argument gives it in one line: `1 − x`
is a unit of `k[[x]]` and would go to `−x`, which is not. Using that witness would keep the Check
within what the unit proves.

## N01 — §4.2 attributes two relations to BAL24, §2.3, which states one

BAL24, §2.3 (line 323), gives the relation with `ℏ` in the convention `x ∈ 𝔱`, `y ∈ 𝔱*`. The README
cites it once for the `ℏ`-family in the convention `x ∈ 𝔥*`, `y ∈ 𝔥` and once for the exchanged
convention with `t`. Saying that BAL24 writes the `ℏ`-family in the exchanged convention would let a
reader find it.

## N02 — §1.2 compares with TypeAHeckeAlgebras §§1.1 and 1.4 in its statement, but neither its `*Needs:*` line nor the supplier contracts name that roadmap

Both sections exist on main (the canonical trace is in §1.4). Since the comparison is not needed for
the statement, either list it on the `*Needs:*` line as used for comparison, with an entry under the
supplier contracts, or leave it in the scope section alone.

## N03 — The Dependencies paragraph of Layer 6 lists fewer suppliers than the `*Needs:*` lines of its sections

For §6.1 it omits EnhancedDerivedSheaves E5:presentability.1, GlobalShtukasAndFunctionFieldLanglands
§1.4 and EtaleDualityAndPerverseSheaves Layer 2; for §6.4, SchemeAndStackFoundations §1.21 and
GlobalShtukasAndFunctionFieldLanglands §1.4; for §6.5, GlobalShtukasAndFunctionFieldLanglands §1.7
and GeometricRepresentationCategories §1.1. The `*Needs:*` lines are right.

## Questions for the author

- The docstring of `IsRightEquivalent` says that an algebra isomorphism fixing the vertex
  idempotents "is automatically continuous". The argument I checked (the unit's, and DWZ08 line 333)
  uses finitely many arrows, so that `𝔪ⁿ` is the `n`-th power of `𝔪`; the definition itself carries
  no finiteness of the arrow sets. The three theorems do. Is the sentence meant only for finite
  arrow sets? I did not find a counterexample for infinitely many arrows, so this is a question.

## The pass: `Suggested.lean`

No Lean command was run in this pass. Each declaration carries its hypotheses in its own
signature (the file has no `variable` line), and each signature was compared with the README.

| declaration | context | instances tried | values computed | result |
|---|---|---|---|---|
| `heckeCanonicalTrace` | no section variables; `[CommRing R]`, `cs : CoxeterSystem M W` explicit | `W = 1`; `A₁` | coordinate on `T_1`: `τ(1) = 1`; `τ(T_s) = 0` | the README's `τ` |
| `heckeCanonicalTrace_Tw_mul_Tw` | as above, `[DecidableEq W]` | `A₁`, `x = y = s`; `x = 1`; zero ring; `c = 0`; infinite `W` (`Ã₁`, `x = s`, `y = t`) | `τ(T_s²) = τ(cT_s + 1) = 1`, `s·s = 1`; `τ(T_y) = δ_{y,1}`; `0 = 0`; group algebra `δ_{xy,1}`; `T_sT_t = T_{st}`, `0` | true; not in the pinned library for `CoxeterMatrix.HeckeAlgebra` (only `TauCeti.TypeAHeckeAlgebra.canonicalTrace_Tw_mul_Tw`) |
| `ArrowQuiver`, its two instances | explicit | `V = Unit`, `A = Fin d` | the `d`-loop quiver | carrier only |
| `completedPathAlgebra` | `[Field k] [Quiver Q] [Finite Q]` | one loop | series `Σ f_d xᵈ`, `k[[x]]` | as README |
| `IsCyclicallyEquivalent` | implicit `k, Q` | `xy` and `yx`; `x²` and `0` on one loop | `xy − yx` a commutator: equivalent; commutators of `k[x]` are `0`: not equivalent | equals closure of commutators (degree `d` part of `[u, v]` is `Σ_{i+j=d} [u_i, v_j]`) |
| `IsRightEquivalent` | `[Finite V]`; arrows arbitrary | `x²`, `x² + x³`, char `≠ 2` and char `2` | `φ(x) = x(1+x)^{1/2}`; Jacobian algebras `k[[x]]` and `k[[x]]/(x²)` in char `2` | as README §5.4 |
| `directSumPotential` | real body, membership proved | `W = ab`, `W′ = c³` | `ab + c³` on `A ⊔ B` | as README |
| `IsTrivialPotential` | — | `ab`; `0` on `a, b`; `x²` char `≠ 2`; `x²` char `2`; `x² + xy` char `2` | spans `{a,b}`; `0`; `kx`; `0` (not trivial); `{y, x}` (trivial, Jacobian algebra `k`) | agrees with `P = R` |
| `IsReducedPotential` | — | `abc`; `ab`; `abab`; `W = x` | reduced; `ab` not a commutator; reduced; degree one, a loop is no commutator: not reduced | as README §5.6 |
| `exists_isRightEquivalent_directSumPotential` | `[∀ i j, Finite (A i j)]`, `hk`, `h₀`, `h₁` | no arrows; `W = x` (excluded by `h₁`); `x²` char `2` with a loop (excluded by `hk`); `xy + x²y`; `ab + c³`; `W` with a non-loop arrow in degree one | `B = C = ∅`; no splitting exists, since degree-one parts are preserved; no splitting exists; `B` two loops, `C = ∅`; `B = {a,b}`, `C = {c}`; the arrow is `[e_j, a]`, harmless | true on all; both excluded cases are counterexamples without the hypothesis |
| `isRightEquivalent_of_directSumPotential` | all arrow sets finite | `ℝ`: `x²` and `−x²` | each is its own trivial summand; they are not right-equivalent to each other, and the theorem compares two splittings of one `W`, so no conflict | consistent with the last Check of §5.7 |
| `natCard_arrows_reduced_eq_corank` | `d`, `h₀`, `h₁ : coeff 1 f = 0` | `x² + y³`; `x²y`; `xy + yx` in char `2` and `≠ 2`; `x²` one loop char `2`; `x² + xy` char `2`; `d = 0` | `2 − 1 = 1`; `2 − 0`; `2 − 0` and `2 − 2`; hypothesis `e` unsatisfiable (neither `B` nor `C` can hold the loop); rank `2`, `C = ∅`; `0 = 0` | true in every characteristic: `rank span ∂S₂ = |B|` and `d = |B| + |C|`; `d − finrank` never truncates |

Headline theorems of the README: the canonical trace identity (§1.2), the splitting theorem (§5.7),
the corank theorem (§5.12, two clauses), and the generic degree with its values (§1.3). The first
two and the first clause of the third are stated; the second clause of the third and the fourth are
named in the module docstring with the missing carriers (I confirmed that the pin has no topology or
closure on `TauCeti.gradedCompletion`, that Mathlib's topology on `PowerSeries` is a scoped
instance, and that `TauCeti.gelfandGraev` is for `GL_n`). No declaration follows in one tactic from
the library or restates a definition.

## The pass: README targets

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| Conventions 2 | `A₁` | `(T − v)(T + v⁻¹) = T² − (v − v⁻¹)T − 1` | agrees with `c = v − v⁻¹` |
| §1.1 Schur elements | `M_n(K)` with `tr`, `tr/n`, `n·tr`; `K[S₃]` | `1`, `n`, `1/n`; `6, 6, 3` | hold |
| §1.2 second Check | `A₁`, coordinate on `T_s` | Gram `(0 1; 1 c)`, determinant `−1`, algebra commutative | **false as worded: R01** |
| §1.3 generic degrees | trivial, sign; `S₃`; `B₂` | `P_W/P_W = 1`; `P_W(t)/(t^{−N}P_W(t)) = t^N`; `(1+t)(1+t+t²)·t/(1+t+t²) = t + t²`; `1 + t(t+1)² + t(t²+1) + t⁴ = 1 + 2t + 2t² + 2t³ + t⁴ = (1+t)(1+t+t²+t³)` | hold |
| §1.4 `a(E) = 0` only for `1` | trace of `T_s` | `m₊v − m₋v⁻¹ ∈ ℂ[v]` forces `m₋ = 0` | holds |
| §1.5 `B₂` | `Ind_{⟨s⟩}(sgn)` | dimension `4 = 1 + 2 + 1`; `a = 4, 1, 1` against `1` | `j = ρ + ε` |
| §1.6 families | `S₃`; `B₂`, with and without the `⊗ sgn` clause; full induction | singletons; `{1}, {sgn}, {ρ, ε′, ε″}` both ways; one class of five | hold |
| §2.1 | `SL₂`, `PGL₂` | both of order `q(q² − 1)` | holds |
| §2.3 third Check | `SL₂(q)`, `s` in a split torus | `(q² − 1)/(2(q − 1)) = (q+1)/2` | holds |
| §2.3 equivariance | Spa25 (2.9), `χ ↦ χ∘σ` and `σ ↦ σ*` an antiautomorphism | `χ∘σ⁻¹ ∈ E([σ*⁻¹(s)])`, `J_s(χ)∘σ*` on `C(σ*⁻¹(s))` | well typed, matches the source |
| §2.5 `GL_n` | `u ↦ u − 1` | `φ(uv) − φ(u) − φ(v) = (u−1)(v−1)`, of weight `≥ 2i` | holds |
| §2.6 degrees | `GL₂(q)` | `q(q−1)²(q+1) = |GL₂(q)|`; `(q−1)²(q+1) = |G|/q` | hold |
| §3.2 `≥` without `≥_c` | `A = X = C₂` | `P = 1`, `P′ = sgn` forced, `1 ≠ −1` | holds |
| §3.3 | `ℓ ∤ |A|`; `S₃`, `ℓ = 5` | `C_A(1) = A ≤ H`; `≥_c` with trivial centre | holds |
| §3.5 and Examples | `A₅`, `ℓ = 2, 5`; `SL₂(5)`, `ℓ = 5` | `4 = 4` twice; `8 = 8`, four faithful on each side (`2, 2, 4, 6`; two linear and two of degree `2` of the dicyclic group of order `20`) | hold |
| §4.1 | `ℤ/2`; `ℤ/3` | `s(y) = y − ½·2·1·2y = −y`; `λ_s = ζ⁻¹, ζ` | hold |
| §4.2 | `ℤ/2`; `S₂` on `ℂ²`; exchanged convention | `t − 2cs`; `t − cs`, `cs`; root `α^∨`, coroot `α` for `𝔥*` | hold, as EM10 Example 3.4 |
| §5.2 | `x²y`; `xy − yx`; `abc` | `xy + yx`, `x²`; `0`; `bc, ca, ab` | hold |
| §5.3 | `x^{n+1}`; `x² − x³` | `k[[x]]/(xⁿ)`; `k × k` against `k` | hold |
| §5.7 fourth Check | `W = x² + x(xy + y²)` | `w′ = −wy/2`; `φ(W) ∼ x² + xw′ − w²/4 − ww′/2` | holds, with the general formula for `S_{1,l}` |
| §5.8 second Check | 3-cycle at vertex `1` | `c(b* + a**[ba]*)`, then `c b*` | holds |
| §5.10 | `(abc)²` | DWZ08 Example 8.5 with `n = 2`: dimension `1` | holds |
| §5.12 | `xy + yx` | `C + Cᵀ = (0 2; 2 0)`: rank `2` or `0` | holds |
| §6.2 reduced schemes | adjunction | `S ↦ S_red` right adjoint, hence final; `F(S) ≃ F(S_red)` | the limit argument is right |
| §7.7 | torus; rank one | `!`-fibre of `exp[1]` at `0` is `e`; `dim = 1 − g`, shift `g − 1` | hold |
| §7.8 third Check | countable disjoint union of points | `Hom(c, ⊕δ_n) = ∏e` against `⊕e` | holds |
| §7.10 | `d + tω` | `(t − t′)ω = d log f` forces `t = t′` | holds |

## Supplier citations

Every section below was opened on main, or at the head of the open pull request that adds the
roadmap (DonaldsonThomasTheoryDictionary, QuasicoherentSheavesOnPrestacks).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpringerResolutionAndCharacteristicCycles §11.3 | yes | yes | the Hecke algebra with `(T_s − v)(T_s + v⁻¹) = 0` is constructed there |
| 2.1 | ReductiveGroups Layers 7 and 7a | yes | yes | maximal tori; `q`-Frobenius |
| 2.1 | ReductiveGroups §7a.5 | yes | yes | rational maximal tori |
| 2.1 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | dual group and root datum |
| 2.1 | DeligneLusztigTheory §1.2 | yes | yes | `R_T^G` |
| 2.2 | DeligneLusztigTheory §§1.2, 1.8 | yes | yes | geometric conjugacy and Lusztig series |
| 2.2 | RepresentationTheory/InductionRestriction Layer 5 | yes | yes | characters lying over |
| 2.3 | DeligneLusztigTheory §§1.2, 1.7 | yes | yes | degree and sign |
| 2.4 | ReductiveGroups Layers 4, 7 and 7b | yes | yes | `P_G(λ)` of a cocharacter is in Layer 7 |
| 2.4 | NilpotentOrbits §§2.1, 2.2 | yes | yes | over `ℂ`, used by a Check |
| 2.5 | ReductiveGroups Layer 4 | yes | yes | unipotent elements |
| 2.6 | ReductiveGroups §7i.1 | yes | yes | regular characters |
| 2.6 | RepresentationTheory/InductionRestriction Layer 2 | yes | yes | induced characters |
| 2.6 | RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups §2.1 | yes | yes | comparison |
| 3.1 | RepresentationTheory/InductionRestriction §§7.2, 7.5 | yes | yes | `ρ(g)ρ(h) = α(g,h)ρ(gh)`; the `Q₈` Check and the tensor factorization are in §7.5 |
| 3.2 | RepresentationTheory/InductionRestriction §7.5 | yes | yes | `tensorRep` |
| 3.3 | RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | transport by isomorphisms is a bullet of §4.2 |
| 3.4 | ModularCharactersAndBlocksPartII §§6.3, 6.4 | yes | yes | heights |
| 3.5 | ModularCharactersAndBlocksPartII §1.1 and Layer 1 | yes | yes | `(s·χ)(g) = χ(s⁻¹·g)`, the README's convention |
| 3.6 | ModularCharactersAndBlocksPartII §§1.1, 6.3, 6.4, 9.2 | yes | yes | the `A₅` Check is in §9.2 |
| 3.6 | RepresentationTheory/ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | |
| 3.7 | FiniteGroupInvariants §1.5 | yes | yes | quasisimple groups |
| 3.7 | ModularCharactersAndBlocksPartII §§6.3, 6.4, 9.2 | yes | yes | |
| 4.1 | ReflectionInvariantTheory Layer 2 | yes | yes | pseudoreflections |
| 4.2 | McKaySkewGroup §§3.1, 3.2 | yes | yes | action on the tensor algebra |
| 4.2 | ReflectionInvariantTheory Layers 2 and 3 | yes | yes | |
| 5.1, 5.3, 5.4, 5.6, 5.7 | RepresentationTheory/QuiverRepresentations Layer 0 (its section on the completed path algebra) | Layer 0 yes; the section is the unit this package adds | yes, in the unit | on main Layer 0 ends with §0.1, so `0.2` is the next free id; the README of that roadmap cites no `§0.2` |
| 5.2 | ZigzagPreprojective §6.1 | yes | yes | `d(a*) = ∂_a W` |
| 5.3 | DonaldsonThomasTheoryDictionary §4.2 | yes (open head) | yes | `kQ/(∂_a W)` |
| 5.8 | ClusterAlgebras §1.1 | yes | yes | matrix mutation; the quiver form is Tau Ceti's |
| 6.1 | SpringerResolutionAndCharacteristicCycles §§8.1, 9.1, 9.2 and 9.4 | yes | yes | |
| 6.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes | yes | `D^b_c` |
| 6.1 | EnhancedDerivedSheaves §0.1; E5:presentability.1 | yes | yes | |
| 6.1 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | |
| 6.1 | EtaleDualityAndPerverseSheaves Layer 2 | yes | yes | |
| 6.2 | QuasicoherentSheavesOnPrestacks §2.1 and Layer 7 | yes (open head) | yes | |
| 6.2 | SchemeAndStackFoundations §§1.19, 1.21 | yes | yes | |
| 6.2 | EnhancedDerivedSheaves E3.1; E5:presentability.2 | yes | yes | |
| 6.2 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | |
| 6.3 | SpringerResolutionAndCharacteristicCycles §8.5 | yes | yes | |
| 6.3 | EtaleCohomologyFoundations §F.2.3 | yes | yes | local acyclicity |
| 6.3 | SchemeAndStackFoundations §§1.19 and 1.22 | yes | yes | |
| 6.4 | ReductiveGroups Layers 7 and 7b | yes | yes | |
| 6.4 | SchemeAndStackFoundations §1.21 | yes | yes | |
| 6.4 | SpringerResolutionAndCharacteristicCycles §2.1 | yes | yes | |
| 6.4 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | |
| 6.5 | MixedHodgeModulesAndIrregularHodgeTheory §2.3 | yes | yes | |
| 6.5 | FormalConnectionsOpers §§3.1, 3A.5 | yes | yes | |
| 6.5 | GlobalShtukasAndFunctionFieldLanglands §1.7 | yes | yes | the `𝔾_m` Check is there |
| 6.5 | GeometricRepresentationCategories §1.1 | yes | yes | comparison |
| 6.5 | ReductiveGroups §6A.4 | yes | yes | Levi complements |
| 7.1 | FormalConnectionsOpers §§3.1, 3A.5 | yes | yes | |
| 7.1 | GlobalShtukasAndFunctionFieldLanglands §§1.1, 1.7 | yes | yes | |
| 7.1 | KloostermanSheavesAndBesselIsocrystals §1.3 | yes | yes | |
| 7.1 | GeometricSatakeAndFusion §2.4 | yes | yes | |
| 7.1, 7.2, 7.3, 7.4, 7.7 | EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | `Bun_G` of the curve of that layer |
| 7.2 | ReductiveGroups Layer 7b | yes | yes | |
| 7.3 | GlobalShtukasAndFunctionFieldLanglands Layer 0 | yes | yes | |
| 7.4 | NilpotentOrbits Layer 1 | yes | yes | |
| 7.4 | GlobalShtukasAndFunctionFieldLanglands §0.1 | yes | yes | |
| 7.5 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 | yes (open head) | yes | |
| 7.5, 7.6, 7.10 | EnhancedDerivedSheaves E5:presentability.2 | yes | yes | |
| 7.6 | QuasicoherentSheavesOnPrestacks §2.2 | yes (open head) | yes | |
| 7.6 | AutomorphicGaloisRepresentationsPartII AG2.6.13 | yes | yes | comparison |
| 7.7 | VirtualFundamentalClass §0.2 | yes | yes | |
| 7.8 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 | yes (open head) | yes | |
| 7.8 | EnhancedDerivedSheaves E5:presentability.1 and E5:presentability.2 | yes | yes | |
| 7.8 | LanglandsParameterStacks §§1.16, 1.17 | yes | yes | `H¹(L^∨) → Ext²_B(N, N)` is in §1.17 |
| 7.9 | EnhancedDerivedSheaves E5:presentability.3 | yes | yes | |
| 7.9 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | |
| 7.10 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 and 7.4 | yes (open head) | yes | |

The dependency check printed `depcheck: 124 roadmaps, 577 edges, 0 problem(s)`: no UPWARD, CYCLE or
`moved:` line. The section check printed `sections: citations of roadmaps not on main read against
the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at
b885610); QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)` and `sections: 0 finding(s) against
b4f57f20b8e3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Verified sound

- Declarations read: 12 (and the two unnamed instances); every line of `Suggested.lean` and of the
  README. Targets read: 49 sections. No `set_option`, no `lemma`, no sorry'd data, no pull-request
  number or machine path in the README, the Lean file or the unit; the pull request changes only the
  package folder.
- Checks: the 113 Checks of Layers 1–5 recomputed, one false (R01); of the 50 Checks of Layers 6
  and 7, those that are computations (about 20) recomputed, the rest read against the definitions.
- Library: 37 Tau Ceti and 6 Mathlib declarations the README names were opened at the pins; all
  exist. The pinned Tau Ceti has no canonical trace on `CoxeterMatrix.HeckeAlgebra`.
- Locators verified in the texts: 88, in 11 sources (DWZ08 28, Lus03 15, Ruh22 8, DG16 7, BW25 6,
  BDT20 6, Spa25 6, EM10 4, FR25 4, CS26 3, BAL24 1). All support the claims made, including the
  later-factor-first convention (DWZ08, Definition 2.1), the split-case properties P1–P15 for every
  finite Coxeter group (Lus03, §15.1, arXiv v2) and the transport of rational series under
  automorphisms (Spa25, (2.9)).
- Sibling citations checked: 71 rows above, 33 roadmaps; ownership searched by object on main and
  in the open heads given (Schur elements, generic degrees, families, rational series and Jordan
  decomposition of characters, character triples, Cherednik algebras, quivers with potential,
  completed path algebras, `Shv_Nilp`, restricted local systems, Whittaker coefficients, `IndCoh`):
  no second owner. PSHAlgebras' "abstract Schur element" of a partition and
  ModularityAndLanglandsExtensions §5.9 (the Fargues–Scholze spectral action) are different objects.
- The unit added to RepresentationTheory/QuiverRepresentations: placed after the last unit of
  Layer 0, in that unit's form, with the next free id; its statements checked (the unit argument on
  corners, `𝔪ⁿ` as a power for finitely many arrows, the three Checks); its source locators are
  those the README's supplier contract gives; no record line.
- Filed text: 28 sections compared; departures: none. The rows `corrected: F02` (reduced part, board
  issue 41466: the splitting theorem with loops made a target), `corrected: F03` (sheaves with
  nilpotent singular support) and `corrected: F01` (convolution of D-modules) of the earlier repairs
  were checked against the mathematics: `W = x` on one loop has no splitting, which refutes the
  filed wording of the reduced part; `G((t))` is not of ind-finite type. The filed citations of
  RightEquivalenceOfFormalPowerSeries and of InfinityCategoryTheory are still not suppliers (neither
  is on main or in the merge order), so §5.11 and the EnhancedDerivedSheaves citations stand.

## Not verifiable

- DM20, GM20, Car85 and Lus84 are cited by locator without a text: the Jordan decomposition formula
  of §2.3 with a disconnected centralizer and the definition of families of §1.6 were compared with
  Spa25, §2.6, and Lus03, §20.15, only.
- Route (iii) of §5.7 says that the proofs of DWZ08, Propositions 4.9 and 4.10 and Lemmas 4.11 and
  4.12, do not use the absence of loops. I read the statements, not the proofs.
- The cited theorems of Layers 6 and 7 from AGKRRV, AG15, Ber17, Ber21, GLC1, RY24, LNY24, FGV01 and
  Bei16, and the locators into Gec17, EG02, Lus14 and CG24, were not opened in this pass.
- The declarations were read, not elaborated: that the file compiles is not something this pass
  tested.

## Source issues

- none

Source independence: 60 passages compared with 11 sources, none shared; largest share DWZ08, 50 of 271 mentions; contents compared with DWZ08: independent (Layer 5 has seven sections inside DWZ08 §§3–4, none for its §§6 and 9–13; its order is forced by the `*Needs:*` lines of §§5.2–5.10).

Research link: Layer 5 states the notions of Derksen–Weyman–Zelevinsky (2008) used by Casals–Gao (2024) and Brown–Wemyss (2025); Layers 1–3 those of Brunat–Dudas–Taylor (2020), Späth (2025), Cabanes–Späth (2026), Ruhstorfer (2022, 2025); Layers 6–7 those of Færgeman–Raskin (2025). Rests on the README's sources, opened as listed above.

Scope: mainstream mathematics — headline targets in Lusztig, CRM Monograph 18 (AMS, 2003); Derksen–Weyman–Zelevinsky, Selecta Math. 14 (2008); Brown–Wemyss, Forum Math. Pi 13 (2025). Venues read from the manifest's DOIs, not at the publishers. The loop case in characteristic other than 2 generalizes these.

## For the human reviewers

- The splitting theorem with loops over any field of characteristic other than `2` (§5.7, two Lean theorems) is in no cited source in that generality: DWZ08 Theorem 4.6 excludes loops, BW25 Theorem 4.5 is one vertex over `ℂ`.
- Licence: DM20, GM20, Car85 and Lus84 are cited by locator only (recorded as uncertified); no text was read.
- Not tested: journal venues were taken from the DOIs in `sources.toml`; the texts read are the arXiv versions.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "12b470cfc50d91c530c26606811995dac0ebf20b", "job": "RT-RepresentationTheoryOfGroupsAndAlgebrasDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
