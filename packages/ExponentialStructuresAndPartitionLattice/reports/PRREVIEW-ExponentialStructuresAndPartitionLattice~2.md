# Review of ExponentialStructuresAndPartitionLattice (pull request #6060 at 4610b53)

**Verdict:** needs changes

**Summary.** Changes are needed, for one small repair: the unit criterion of §2.1 and the inverse of Proposition 5.1.12 rest on the fact that an incidence function is invertible exactly when its diagonal values are, which the pinned libraries do not have and which IncidenceAlgebrasAndBinomialPosets §1.2 of this same pull request states; §2.1 names it in prose and cites nothing. Both findings of the previous review are repaired, and every identity, count and worked value recomputed here agrees with the text. There are three small corrections and two format notes, none blocking. Stanley's EC2 still could not be read legally; that and the kinship of some Lean names with the Axiom formalization are left to the human reviewers.

## R01 (P2) — The unit criterion and the inverse of §2.1 use a theorem that no cited section and no pinned declaration provides

The route of §2.1 (line 240) proves `IsMultiplicativeWith.isUnit_iff` from "an element of an incidence algebra of a finite poset is a unit exactly when its diagonal entries are", and the route of Proposition 5.1.12 uses the same fact to pass from `F G' = δ` and `F G = 1` to `G = G'`. The `*Needs:*` line of §2.1 lists only §1.1 and Mathlib's `IncidenceAlgebra`, `IncidenceAlgebra.zeta`, `Fintype.toLocallyFiniteOrder`. An implementer scheduled from that line finds the criterion nowhere: Mathlib's `Combinatorics/Enumerative/IncidenceAlgebra.lean` at the pin has no statement on units (it inverts `zeta` only, and lists the general inverse among its open tasks), and Tau Ceti's `Combinatorics/Enumerative/IncidenceAlgebra.lean` has `mu_map`, `map_mu` and Weisner's theorem, nothing on units.

The criterion is the first target of IncidenceAlgebrasAndBinomialPosets §1.2 (over a ring, `f` is a unit exactly when every `f(t, t)` is), a roadmap this pull request adds and which needs nothing from this one. Add `IncidenceAlgebrasAndBinomialPosets §1.2` to the `*Needs:*` line of §2.1, to the Dependencies of Layer 2 and to the supplier contracts, and name it in the route sentence.

## C01 — Three declarations attributed to GradedPosetsAndGeometricLattices §1.2 are not the ones that section states

§1.1 (lines 113–114), the supplier contracts (lines 754–756) and the module docstring cite `Finpartition.orderIsoIci`, `Finpartition.orderIsoIic` and `Finpartition.orderIsoSetoid`, the last as an isomorphism `Finpartition (univ : Finset α) ≃o Setoid α`. GradedPosetsAndGeometricLattices §1.2 at this head states `Finpartition.nonempty_orderIso_Ici`, `Finpartition.nonempty_orderIso_Iic` and `Finpartition.exists_orderIso_setoid`, and the last is `Finpartition s ≃o Setoid s`, a relation on the subtype of `s`, for every finset `s`. A reader who searches for the three names finds nothing, and the compatibility clause of the `Setoid` form needs one more transport (from `Setoid (univ : Finset α)` to `Setoid α`) than the text says. Use the supplier's names, and say that the `Setoid α` form is its isomorphism at `s = univ` carried along `univ ≃ α`.

## C02 — `Pi.isMin_iff` follows in one term from Tau Ceti's `IsMin.apply`, which §1.2 does not cite

The pinned Tau Ceti has `IsMin.apply` (`TauCeti/Order/Pi.lean`): every coordinate of a minimal element of a dependent product is minimal. With it `Pi.isMin_iff` is `⟨fun h i => h.apply i, fun h y hy i => h i (hy i)⟩`, which elaborates against the file. As a target it asks an implementer for nothing. Cite `IsMin.apply` in the `*Needs:*` line of §1.2 and in the Tau Ceti contracts, and either mark the statement as a sanity check or leave it to the README; the count `Pi.card_isMin` is the statement with content.

## C03 — The three Lean statements of §1.1 assert less than the README bullets that carry their names

`Finpartition.nonempty_orderIso_Icc`, `Finpartition.nonempty_orderIso_of_equiv` and `Setoid.nonempty_orderIso_Icc` say only that some order isomorphism exists. The bullets say more, and Layers 2 and 3 use the extra part: the blocks of `τ` inside `B` correspond to the blocks of `τ|_{σ,B}` (so `#τ = ∑_B #(τ|_{σ,B})`), and relabelling preserves block types and is stated for every finset `s`, not only `univ`. A proof of the Lean statements as written would not give §2.1 its product formula. Either state them as GradedPosetsAndGeometricLattices §1.2 states its isomorphism with `Setoid` (`∃ e, ∀ τ, …` with the property), or say in the bullets that the Lean form is the existence part only.

## N01 — Hidden markers and a dated phrase

The README carries ten `<!-- UNVERIFIED -->` comments (Doubilet–Rota–Stanley §5, Bergeron–Labelle–Leroux pp. 40–46 and p. 96, Anand–Dumir–Gupta). A reader of the rendered page sees these locators as checked. Say it in the References in a visible clause, or drop the locators that stay unchecked. "The open Mathlib pull request" (lines 127 and 738) dates the text; "Mathlib does not have it at the pin" says what a reader a year on needs.

## N02 — Stanley's 1978 paper is cited five times without a locator

Its numbers, read on the author's copy: the three axioms and the type are §2, p. 74; r-partitions with `M(n) = n!^{r−1}` are Example 2.5, p. 76; the count by type is Lemma 3.1, p. 76; the compositional formula is Theorem 3.2, p. 77; the exponential formula is Corollary 3.3, p. 78. The same paper (p. 74) cites Doubilet–Rota–Stanley "Sec. 5.2" for multiplicative functions and composition, which would sharpen "§5" once that text is read.

## Verified sound

Previous review, finding by finding: R01 (sorried bodies) repaired, `multiplicativeSubmonoid` (lines 198–201) and the `Monoid` instance (lines 231–237) now carry proofs and the file elaborates; R02 repaired, the last Check of §4.3 now reads "the unordered pair `{σ, τ} = {1}` is unique. The ordered pairs … coincide only there"; C01 and C02 settled by moving rooted forests to FormalLagrangeInversion §§7.4–7.6; C03 repaired (docstring marks the sanity check); C04 repaired (the comment on Examples 5.5.2(a)–(c) is gone; see N01 for the new markers); C05 and C06 repaired; N01 repaired but for the phrase in N01 above; N02 repaired; N03 unchanged and explained in §3.1.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 interval decomposition | `Fin 4`, `⊥ ≤ 01\|23`; `Fin 5`, `0\|1\|2\|34 ≤ 012\|34`; `01\|2 ≤ ⊤`; `σ = π` | 4 = 2·2; 5 = 5·1; 2 vs wrong model 5; point | holds; EC1 Ex. 3.10.4 read | C01, C03 |
| 1.2 products | `x ≰ y`; empty index; chain × antichain; `Π_2 × Π_2`; `m = 0` | both sides empty; one point each; minimal 1·2 = 2; chain 3 = 1+1+1; chain 1 | holds | C02 |
| 1.3 factors determined | `{2,2}`, `{3,1}`, `{4,2,1}`, `{3,3,2}`, `k = 2,3,4`; `{2}` vs `{2,1}`; `{2}` vs `{2,0}` | counted (2,0,0), (3,1,0), (7,4,1), (7,2,0) = `∑ C(b_j,k)`; sums 2 ≠ 3; `Π_0` one point | holds; both hypotheses needed | none |
| 2.1 multiplicative sequences | `δ`, `ζ`; `n = 0`; `F = #σ`; `f ≡ 2` over ℤ, ℚ; diagonal | `[blocks = 1]` product is `[σ = π]`; `F_0 = 1`; needs `f(1)² = 2`; 2 not a unit in ℤ; `f(1)^{#π}` | statements hold; unit criterion unowned | R01 |
| 2.2 composition monoid | `X²∘(X+X²)`, `(X+X²)∘X²`; inverse of `X+X²` | `X²+2X³+X⁴` vs `X²+X⁴`; `X−X²+2X³−5X⁴`; `FormalCoordinate` product is `φ.subst ψ` at the pin | holds | none |
| 2.3 convolution as composition | `F = ζ`, `g = (1,1,0,…)`, `n = 4`, both orders; `f = [n=2]`, `G = ζ`; `E_μ` | 8 = 4!·16/48; 10 = involutions; 3 = 24/8; 1, −1, 2, −6, 24 | holds; order `E_G(E_F)` right | none |
| 2.4 lower-interval sums | random `F` (not multiplicative), random `g`, `n ≤ 4`, all `k`; `n = 0`; `k = 0`; Stirling rows; order Check | product rule equal in every case; 1 = 1; 0 = 0; `1 7 6 1`, `−6 11 −6 1`; 8 vs 10 | holds | none |
| 3.1 exponential structures | `Π_n`; chains `Fin n`; `Q_1`; `n = 0`; reading of (E3) rederived; independence of type across two minimal elements | `M ≡ 1`; 3-chain is no `Π_k` (1,1,2,5); one element; `m = 0`; `[ρ,π] ≅ ∏[ρ_j,⊤] ≅ ∏Π_{b_j}`; §1.3 forces one multiset | holds; Stanley 1978 §2 read | none |
| 3.2 Lemma 5.5.3, Thm 5.5.4, Cor 5.5.5 | `Π_4`, `(2,1,1)`; 2-partitions `n = 2, 3`; `n = 0`; `Π_3` | 6·4 = 24; 1·4 = 2·2 = 4; 6·6 = 9·4 = 1·36 = 36; `h(0) = g(0)`; 1·6 = 3·2 = 1·6 | holds; Stanley 1978 Lemma 3.1, Thm 3.2, Cor 3.3 read | none |
| 3.3 r-partitions | `r = 2`, `n = 1, 2, 3` enumerated; `r = 0`; `r = 1` | 1; 3; 16 = 6 + 9 + 1 by type; one element for all `n`, (E1) fails for `n ≥ 2`; `Π_n` | holds; Stanley 1978 Ex. 2.5 read | none |
| 4.1 components | all matrices for `(r,n)` = (2,2), (2,3), (3,3), (1,3), (2,4); `r = 0`; `n = 0` | irreducible components partition rows and columns in every case; overlapping singletons; `f_r(0) = 0` | holds | none |
| 4.2 Prop 5.5.8, Cor 5.5.9 | random `t`, `r = 2`, `n ≤ 4`; `r = 3`, `n ≤ 3`; `r = 1` | both sides equal coefficientwise; `H_3(3) = 55`, `f_3(3) = 31`, `H* = 31`; `e^{t(1)X}` | holds | none |
| 4.3 line sum two | `n = 1, 2, 3, 4`; `[X³]` of both series; `permMatrix` convention | `f_2` = 1, 1, 6, 72, so 2 = 2!·1!, 12 = 3!·2!, 144 = 4!·3!; 7/12 → 21, 1/6 → 6; `σ i = j` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GradedPosetsAndGeometricLattices §1.2 | yes (this pull request) | yes | under other names, and `Setoid s`: C01 |
| 1.2 | GradedPosetsAndGeometricLattices §§1.1–1.2 | yes | yes | lengths of intervals by grades; grade `#s − #P.parts` |
| 1.3 | GradedPosetsAndGeometricLattices §§1.1–1.2 | yes | yes | ranks, covers |
| 2.3 | BellPolynomialsAndRiordanArrays §§4.1, 5.1 | yes (main) | yes | definition and relabelling; Faà di Bruno over any commutative ring |
| 2.3 | ExponentialFormulaAndLabelledStructures §1.1 | yes (main) | yes | `egf` |
| 2.4 | GradedPosetsAndGeometricLattices §1.2 | yes | yes | upper interval |
| 2.4 | BellPolynomialsAndRiordanArrays §§4.1, 5.2, 6.4 | yes (main) | yes | `B(f ∘ g) = B(g) B(f)`; `[1, g]` for `g(0) = 0` |
| 3.1 | GradedPosetsAndGeometricLattices §§1.1–1.2 | yes | yes | |
| 3.2 | BellPolynomialsAndRiordanArrays §4.2 | yes (main) | yes | block-type count, `0 ∉ m` |
| 3.2 | SymbolicMethodAndCombinatorialClasses §4.5 | yes (main) | yes | `g(0) = 0`, any value at 0 of the outer function |
| 3.2 | ExponentialFormulaAndLabelledStructures §1.1 | yes (main) | yes | |
| 3.3 | GradedPosetsAndGeometricLattices §§1.1–1.2 | yes | yes | |
| 4.1, 4.2 | LatticePointEnumeration §6.1 | yes (this pull request) | yes | `magicCount`, finiteness; local copy agrees with its definition |
| 2.1 (route, prose) | none; owner IncidenceAlgebrasAndBinomialPosets §1.2 | yes (this pull request) | not cited | R01 |

- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Source locators checked against the text: 6. EC1 Example 3.10.4 (StanleyEC1 lines 15222–15255, author's version pp. 318–319); Stanley 1978: axioms (lines 69–84), Example 2.5 (lines 141–153), Lemma 3.1 (lines 162–182), Theorem 3.2 (lines 185–201), Corollary 3.3 (lines 231–233). EC2: 0 of about 20.
- Library declarations opened at the pins: Tau Ceti `IsMin.apply` (`Order/Pi.lean`), `Pi.gradeMinOrder` (`Order/Grade.lean`), `FormalCoordinate` with its `Mul` and `toPowerSeries_mul` (`RingTheory/PowerSeries/Coordinate/Basic.lean`), `Combinatorics/Enumerative/IncidenceAlgebra.lean` (no unit criterion); Mathlib `IncidenceAlgebra.lean` (no unit criterion), `PowerSeries.log`, `subst_exp_log`, `subst_log_exp_sub_one`, `binomialSeries`, `binomialSeries_add`, `Equiv.Perm.permMatrix`, `PEquiv.toMatrix_apply`, `card_of_cycleType_singleton`.
- Cross-roadmap citations resolved: the 14 rows above, and the Scope pointers to FormalLagrangeInversion §§7.2–7.6, MobiusFunctionsOfLattices §4.1, LatticePointEnumeration §6.3, SymbolicMethodAndCombinatorialClasses §1.2.
- Elaboration: `Suggested.lean` elaborates at the pins, `sorry` the only warning; no `set_option`, no sorried data. The elaborated types of the 73 declarations were compared with the README; the six flagged for a lost section binder lose only instances their types do not use.
- One-tactic probes on a copy: `Pi.isMin_iff` closes (C02); `isMultiplicativeWith_one`, `multiplicativeEGF_one`, `card_lineSumMatrices`, `FormalSubstitution.isUnit_iff`, `Pi.card_isMin`, `denom_rPartition`, `isExponentialStructure_partitionLattice` do not close by `simp`; library search finds nothing for `Pi.nonempty_orderIso_Icc` and `Finpartition.nonempty_orderIso_of_equiv`.
- Downstream use: Theorem 5.1.11 as a monoid anti-isomorphism (Summary), 4 clauses: multiplicative sequences as a monoid → §2.1 `multiplicativeSubmonoid`; series with constant term 0 under substitution → §2.2 `FormalSubstitution`; `E_F` → `multiplicativeEGF`; reversed order → `exists_mulEquiv_multiplicativeEGF` through `ᵐᵒᵖ`, recomputed. Stated in Lean.
- Downstream use: Theorem 5.5.4 (Summary), 4 clauses: exponential structure → §3.1; type and `|π|` → `IsExponentialStructure.type`; `M(n)` → `denom`; composition with `f(0) = 0` → Mathlib `subst` and SymbolicMethodAndCombinatorialClasses §4.5. Stated in Lean. Corollary 5.5.11, 3 clauses: `H_n(2)` → `lineSumMatrices`, LatticePointEnumeration §6.1; `n!²` normalisation → `sqFactorialEGF`; `(1 − X)^{−1/2}` → Mathlib `binomialSeries` with `rescale`. Stated in Lean.

Overlap check: read BellPolynomialsAndRiordanArrays, SymbolicMethodAndCombinatorialClasses, ExponentialFormulaAndLabelledStructures (main, and as this pull request changes them), GradedPosetsAndGeometricLattices, IncidenceAlgebrasAndBinomialPosets, MobiusFunctionsOfLattices, LatticePointEnumeration (this pull request); FiniteOperatorCalculus and RandomMappingsAndFunctionalGraphs name none of this roadmap's objects. Shared: units of incidence algebras, owner IncidenceAlgebrasAndBinomialPosets §1.2 (R01); upper and lower intervals of `Finpartition`, owner GradedPosetsAndGeometricLattices §1.2, cited; the interval decomposition on `Setoid` is a step inside the route of MobiusFunctionsOfLattices §4.1 and a stated target only here; partial Bell polynomials and Bell matrices, owner BellPolynomialsAndRiordanArrays, cited. Ownership against open pull requests other than these was searched by object over main and this pull request's folders only.

Source independence: 6 passages compared with 2 sources (EC1 Example 3.10.4 with §1.1; Stanley 1978 §2, Example 2.5, Lemma 3.1 and its proof, Theorem 3.2, Corollary 3.3 with §§3.1–3.3), none shared beyond what the mathematics forces; largest share EC2, about 20 of 36 locators, text and contents page not read; by its published section list Layers 1–2 draw on the end of §5.1 and Layers 3–4 split §5.5, with §§5.2–5.4 and 5.6 absent: not a run of sections, and the order 1 → 2, 1 → 3 → 4 is forced by the `*Needs:*` lines of §§2.1, 3.1 and 4.1.

Research link: Layer 3 is Stanley, Exponential structures (1978), whose Theorem 3.2 generalizes the correspondence between multiplicative functions on partition lattices and composition of series of Doubilet–Rota–Stanley (1972), which is Layer 2; Layer 4 is its application to matrices with equal line sums. Rests on the 1978 paper as read (p. 74) and the README's References.

Scope: mainstream mathematics — Stanley, Exponential structures, Stud. Appl. Math. 59 (1978) 73–82, venue read on the paper's first page, carries Layer 3; Stanley, Enumerative Combinatorics vol. 2, Cambridge University Press 1999, carries Layers 2 and 4 (venue from the README, text not read); EC1, Cambridge 2012, Example 3.10.4 read in the author's version. No cited author or repository owner matches the pull request's author; the lowest rung is Mathlib's `Finpartition`, `IncidenceAlgebra` and `PowerSeries.subst`.

## Not verifiable

- Every EC2 locator ((5.11), Lemma 5.1.10, Theorem 5.1.11, Proposition 5.1.12, Definition 5.5.1, Example 5.5.2(d), Lemma 5.5.3, Theorem 5.5.4, Corollaries 5.5.5, 5.5.9, 5.5.11, Propositions 5.5.8, 5.5.10, and the second-edition pages 8, 45, 47, 48, 52): the publisher's page is paywalled and no open copy exists. The statements of Layer 3 were checked against Stanley's 1978 paper instead.
- Doubilet–Rota–Stanley §5, flagged unverified in the README: the Project Euclid page refused the request, the publisher's page is in no licence class, and the paper was not found among the files of Stanley's own page that were tried. Stanley 1978, p. 74, cites its "Sec. 5.2" for this material.
- Bergeron–Labelle–Leroux pp. 40–46 and p. 96, and Anand–Dumir–Gupta, both flagged unverified in the README: Cambridge page in no licence class; the Duke DOI did not resolve.
- Comtet [3a'], Theorem 3.3A, Theorem 3.4A [4c] (pp. 133–137): paywalled. Pitman (1.7), (1.11), Exercise 1.2.4: the author's copy does not extract in usable time. BellPolynomialsAndRiordanArrays on main cites the same locators for the same statements.

Automatic checks set aside as false positives: the remark that the type of an element is defined by a choice (the value is a partition of `n`, determined by its multiset of parts, and `map_eq_type_parts` states that every admissible list gives that multiset, so nothing depends on the choice); the two names reported as undeclared, which are BellPolynomialsAndRiordanArrays' own declarations of its §§4.2 and 6.4, cited as that roadmap's; the file under `goals/fingerprint-changes/`, which is the classification the repository requires for this pull request's edits to roadmaps on main and belongs to no single folder.

## Source issues

- none

## For the human reviewers

- Not tested: EC2 carries about 20 of the README's 36 source locators and could not be read; the description says its numbers rest on the Axiom labels and on a colleague's page numbers.
- Licence: `Suggested.lean` shares names and statement shapes with Axiom's Apache-2.0 formalization at commit `21382f1` (`Finpartition.nonempty_orderIso_of_equiv`, `PartitionIncidence`, `multiplicativeEGF`; `ExponentialFormula/ExponentialStructure.lean`, `MultiplicativeFunction.lean`), which the README cites.
- Ownership: the interval decomposition on `Setoid` is proved inside the route of MobiusFunctionsOfLattices §4.1 (on main) and stated as a target in §1.1 here; both READMEs say neither uses the other.
