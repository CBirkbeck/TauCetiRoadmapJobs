# Review of FreeGroupsAndLimitGroups (pull request #2221 at af19785)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 3209 changed lines since `29845f9`. Accepted: the previous finding is repaired (§11.6 is now stated on the pin's NTQ systems), and no stated result, Check or route in the changed text was found false. Checked: every substantive changed passage (about 110 of the 902 changed lines are typography only), the twelve statements of `Suggested.lean` against the pinned definitions and against degenerate instances, the sampled sections, and 67 source locators in nine texts. There are two small corrections and one format note, none blocking, and one question for the author. The status of §10.9, the description's six questions and two points of licence are left to the human reviewers.

## C01 — The description does not say that one supplier citation is added and one is replaced

A reader of the description learns of no change to the suppliers, but the head changes two. §2.2a now consumes `GraphConnectivityAndFlows` Target 2.1 for multigraph forests (the definition of spanning forests, line 301, and its *Needs* line, line 318; `main` cites Target 1.1 only). §10.1a no longer cites `ClassifyingSpaces` Stage 2 item 7 for presentation complexes: its *Needs* line (line 2321), the scope bullet (line 2708) and the ownership table name the pinned `TauCeti.PresentationComplex` and `TauCeti.PresentationComplex.fundamentalGroupMulEquiv` instead, and `ClassifyingSpaces` is no longer named anywhere in the README.

Both resolve: Target 2.1 of `GraphConnectivityAndFlows` on `main` defines `Graph.IsForest`, and both declarations are in TauCeti/AlgebraicTopology/ClassifyingSpace/PresentationComplex.lean at the pin. One sentence in the description would do: "§2.2a additionally consumes GraphConnectivityAndFlows Target 2.1 (multigraph forests); §10.1a cites the pinned `TauCeti.PresentationComplex` in place of ClassifyingSpaces Stage 2 item 7."

## C02 — Two sentences still present the exact Schreier formula as only asked for

The contract bullet on `Subgroup.rank_le_one_add_index_mul_rank_sub_one` ends "Layer 2 asks for the exact integer equality for free groups" (line 2804), and the scope bullet says "The equality for finite-index free subgroups is Layer 2" (line 2707). Since this head, §2.11 names the pin's proof on its *In Tau Ceti* line (`Subgroup.rank_sub_one_eq_index_mul_natCard_sub_one`, TauCeti/GroupTheory/FreeGroup/Schreier.lean), so a reader of the contracts alone is told that the equality is open. Adding "which the pin proves (§2.11)" to each sentence settles it. This is the one item of the previous review's third correction that the repair left.

## N01 — About thirty-eight names in code font are now declared nowhere

`main`'s `Suggested.lean` declared `SerreGraph.reachable_toGraph`, `SerreGraph.graphPresentation_rank`, `LimitGroup.NTQ.finite_tower_cover` and `SurfaceModel.presentation_normalForm`, among others; the headline-only file does not, and the pin has none of them, so a reader who searches for them (or for `FreeGroup.GenEq.cancellationFamily_finite`, `FreeGroup.GenEq.exists_bounded_solution`, `GraphOfGroups.dehnTwistAmalgam`, which were proposals on `main` already) finds nothing. Would a sentence in the Conventions saying that names in code font other than the twelve of `Suggested.lean` and the library's are proposed names be acceptable, or the names written in prose as the API bullets now are?

## Questions for the author

- The overview states Makanin's bound with its hypotheses ("a generalised equation with a solution has one whose length is bounded by a recursive function of the rank and of its size", §7.6), and the pin has `TauCeti.FreeGroup.GenEq` with solutions and constraints (TauCeti/GroupTheory/FreeGroup/GenEq). Is §7.6 meant as a headline, and if so is it statable at the pin? I did not write the statement: the notational size `‖Ω‖` and the form of the alphabet constraints in it are yours to fix, and I did not find which declaration of the pin is the size.

## Previous findings

- R01 (§11.6 statable and absent): repaired. `hasCompleteLift_of_isRegular_ntq` states it on `TauCeti.LimitGroup.NTQ.System` with `U.IsRegular`, and the docstring's "Not statable at the pins" now lists §10.7 only.
- C01 (five headlines proved at the pin): repaired. They are in the docstring's list of theorems the pin proves, and §§2.10, 2.11, 5.12, 7.10 and 8.6 carry *In Tau Ceti* lines with their statements kept.
- C02 (local definitions duplicating the pin's carriers): repaired. The file defines nothing; Grushko, Lyndon length, regularity and lifts are the pin's.
- C03 (stale library pointers): repaired, except the last item, which is C02 above.
- C04 (description on the earlier pins): repaired. The description names Mathlib `9a422c5` and Tau Ceti `f98bd9c`, eight other pull requests, and the twelve headlines.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `rank_coprod` (§4.11(2)) | `G` trivial; `ℤ/2 ∗ ℤ/3`; `F₂ ∗ ℤ` | `0 + rank H`, product `≅ H`; 2 = 1 + 1; 3 = 2 + 1. FOLD Theorem 6.2 assumes nontrivial factors, as the route says | true | none |
| `nonempty_grushkoDecomposition` | trivial group; `ℤ`; `ℤ/2`; `ℤ² ∗ F₂` | `(p, q)` = (0, 0); (0, 1); (1, 0); (1, 2). Pin: trivial group and `ℤ` are freely indecomposable, excluded by separate fields | true | none |
| `grushkoDecomposition_unique` | `ℤ/2 ∗ ℤ` with `t = (c)` and `t = (s c)`; no `Group.FG` | same factor `⟨s⟩`, `q = 1` both; free parts not conjugate (images `(0,1)`, `(1,1)`); Kurosh needs no finite generation | true | none |
| `satisfiability_recursive` (§7.7) | `n = 0`; `n = 1`; index `j ≥ n`; constraint list with indices `≥ n` | trivial group: inequations fail; letter reads `1`; such indices name no letter of `Fin n` | matches §7.7 | none |
| `computablePred_existentialTheory`, `…universalTheory` (§7.8) | `n = 0, 1`; coding instances | symbol code is `Primcodable` via `Fin 3 ⊕ Fin n`; `code_injective` at pin; `∃x (x=x)` true at `n = 0` | well posed | none |
| `computablePred_positiveTheory` (§7.11) | shape of `⊔`, `ex`; `⊥` | pin's `IsPositive`: atomic, `⊓`, `⊔`, `all`, `ex`; `⊥`, `⊤` not positive; atoms are equations only | matches §7.11 | none |
| `isFinitelyPresented_of_fullyResiduallyFree` (§8.7(3)) | trivial group; `ℤ²` | both fully residually free and finitely presented | true | none |
| `exists_free_lyndonLength` (§9.5) | trivial group; `ℤ²` | `n = 0` forces `G` trivial (pin: `isFree_zero_iff`); `ℤ²` with the absolute value in `Lex (Fin 2 → ℤ)` | consistent | none |
| `exists_isJSJ_abelian` (§10.2(2)) | trivial group; `ℤ` with `ℋ = ∅`, `{⊤}`; `ℤ²`; closed genus-2 group | point tree; hypothesis fails (line action), holds; point tree, flexible abelian vertex exempt; point tree QH, `χ = −2` | GL-JSJ Theorem 9.5 | none |
| `hasCompleteLift_of_isRegular` (§11.5) | `S` inconsistent; `[x,y] = 1`; `T = ∅` | excluded by `IsRegular` (pin: no complete lift when `V = ∅`); not regular; constants witness every compatible `W` | consistent | none |
| `hasCompleteLift_of_isRegular_ntq` (§11.6) | `nil`; one empty level; regular levels | coordinate group `F`; Merzljakov with inequation; `V_F(U) ≠ ∅` by `IsRegular.isNondegenerate` | IFT Theorem 11 | none |
| §1.1 (sample) | `a b`, `b a`; `a b a⁻¹`, `b` | rotations; cyclic reductions both `b` | change is typography | none |
| §1.4 (sample) | `b a² b⁻¹` | `(b a b⁻¹)² = b a² b⁻¹`, pair `(b a b⁻¹, 2)` | change is typography | none |
| §1.5 (sample) | `a b`, `(a b)³`; `ℤ²` | commute, common root `a b`; `(1,0)`, `(0,1)` no common root. Mathlib `IsFreeGroup.commute_iff_exists_zpow` named in scope | true | none |
| §2.1a (sample) | one-loop bouquet | one component; one native walk, two Serre lifts `e`, `rev e`. FOLD Convention 2.1 at p. 5 | true | none |
| §2.7 (sample) | `⟨a b⟩`, `⟨b a⟩` | 2-cycles based at different vertices; KM02 Theorems 5.1–5.2 p. 11, Lemma 5.4 p. 12, Proposition 7.7 p. 17 | locators exact | none |
| §4.10 (sample) | `U` trivial | `X_U = {x₀}`, finite. FOLD Definition 2.8 at p. 8 | locator exact | none |
| §4.11 Checks (sample) | `ℤ² ∗ F(c,d)` with `t = (c, d²)`; `c ↦ s c` | `ℤ²`, `c`, `d²` in kernel of `d ↦ 1 ∈ ℤ/2`, `d` not; `s·(s c) = c` | true | none |
| §5.4 (sample) | `G = H = ℤ`; `F₂` | every `x ≠ 1` is a zero divisor (`y = x`); none | ALG not readable | none |
| §6.0c (sample) | — | HATCHER Proposition 1.26 on printed p. 50 (pp. 50–52 cited) | heading typography only | none |
| §6.8 (sample) | `[a,b][b,a²]` in §6.5 Check | both sides `a⁻¹b⁻¹a⁻¹ba²`; IFT Theorems 1–2 on pp. 8–9; Form 2 locator in VAR-I not readable | consistent | none |
| §7.5 (sample), §7.4 Checks | ET1: `λ=[1,3]`, `(2,λ,4)`, `U=(a,a⁻¹,a,a⁻¹)`; ET3 pair over `h₁h₂`, `U=(a,a⁻¹)` | successor equations hold on single items; source side `a a⁻¹` not reduced. IFT §5.1 pp. 27–30 | true | none |
| §7.6 (sample) | — | IFT §§5.3–5.5 pp. 35–58, Proposition 1 p. 54; RECOMP Proposition 1 p. 8, Theorem 1 p. 12 | locators exact | none |
| §8.6 (sample) | — | IFT §2.5 pp. 6–7; pin: `CentralizerExt.isDiscriminatedBy` needs BP, CSA, `u ≠ 1` | line added is exact | none |
| §9.4 (sample) | `Λ = ℤ` | reduced words of `FreeGroup X`; LENGTH Theorems 2–4, Corollary 1 on p. 9 | locators exact | none |
| §11.6 (sample) | — | IFT Theorem 11 on p. 137, proof to p. 141; regular: levels of type 1) or 4), quadratic ones standard and regular | supports the statement | none |
| §7.2 inequation example | `x y z⁻¹`, table `(z₁, z₂, z₂⁻¹z₁⁻¹)`, `U=(a,a⁻¹,a,a⁻¹)` | basic equations on single items hold; `z = a a⁻¹ = 1`, so `x y = 1` | old encoding unsound, as stated | none |
| §7.2 length `N` | one inequation; one variable | `t z_t⁻¹` and `z_t z_t⁻¹` add 3; `x x⁻¹` adds 2 | three per inequation, two per variable | none |
| §7.10 route | `θ: x_i ↦ (g_i′ b a^m)⁻¹ x_i (b g_i″)⁻¹` | `θ(g_i′ b a^m x_i b g_i″) = x_i`; adjacent blocks share one `b`, so a boundary is strictly inside at most one | true | none |
| §7.4 ET3 remark | bases `[1,2]`, `[1,3]`, no connections | IFT Definition 10 conditions 1)–5) hold; basic equation `h₁ = h₁h₂` | true | none |
| §4.1 Check | `ℤ → 1 ≤ A`, `ℤ = B`; `ℤ ↠ ℤ/2` twice | pushout `A`, `B ↦ 1`; pushout `ℤ/2`, both embed | true | none |

Downstream use: implicit function theorem for regular NTQ systems (README overview, §11.6), 5 clauses: free group on two letters → Mathlib `FreeGroup`, `Nontrivial A`; regular NTQ system → pin `NTQ.System.IsRegular` (§8.8, §6.7); finite system in `X ⊕ Y` → pin `GX` (§5.1); compatibility → pin `Lift.IsCompatible` (§11.1); complete lift → pin `Lift.HasCompleteLift` over `CoordGroup` (§5.2); the statement is `hasCompleteLift_of_isRegular_ntq`, which elaborates.

- Source locators checked against the text: 67 (KM02 18, IFT 14, GL-JSJ 11, JSJ 8, FOLD 5, RECOMP 4, LENGTH 4, LIMITS 2, HATCHER 1); all agree with the head. GL-JSJ Theorem 9.5 read at GL-JSJ line 4406, Definition 5.13 at line 2245.
- Library declarations opened at the pins: 31 (Grushko, `GTree` with `IsMinimal`, `IsRelative`, `IsJSJ`, `IsFlexibleVertex`, `QH`; `code`, `IsPositive`, `structureOfGroup`, symbol encodings; `Lift`, `Quadratic.Standard` with `vars`, `kappa`, `IsRegular`; `NTQ.System` with `equations`, `IsRegular`; `LyndonLength`, `IsFree`; `IsFullyResiduallyFree`, `IsCSA`; `MRDiagram`; `PresentationComplex`); 70 cited names resolved by search.
- One-tactic probe: all twelve theorems stay open under `simp`, `rfl`, `infer_instance`, `trivial`; no pin theorem concludes any of them.
- Elaboration: `sorry` the only warning, twelve times (lines 57, 65, 72, 86, 106, 118, 130, 144, 152, 165, 179, 190). Elaborated signatures compared with the README statements: no binder lost.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 161 edges, 0 problem(s)`. No file changed outside the folder.
- Record: 11 layers at the merge base, none removed, retitled or added; six headings differ only by code-span marks; API bullets keep their statements.
- Cross-roadmap citations resolved: `GraphConnectivityAndFlows` Targets 1.1 and 2.1 on `main`. GraphsOfSpaces and AutomorphismsOfFreeGroups cite §§2.8, 4.1–4.5 here, all kept.
- Overlap check: read SurfaceTopology, RandomGraphs, GraphsOfSpaces, AutomorphismsOfFreeGroups, SequentCalculusAndCutElimination; nothing shared (Grushko, group-theoretic JSJ, Makanin and Merzljakov are named by no other roadmap on `main`; GeometricTopology's JSJ is the 3-manifold theorem).

Source independence: changed passages only; 9 passages compared with 6 sources (IFT, GL-JSJ, KM02, FOLD, JSJ, LIMITS), none shared beyond theorem statements the mathematics forces; largest share IFT, 58 of 266 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Makanin's decidability of equations and of the positive theory of free groups (1982, 1984), Merzljakov's theorem, limit groups and Makanin–Razborov diagrams (Kharlampovich–Myasnikov 1998, Sela 2001), abelian JSJ decompositions (Guirardel–Levitt 2017) and the implicit function theorem of Kharlampovich–Myasnikov (2005), a prerequisite of their work on Tarski's problems; README overview and IFT §1.

## Not verifiable

- ALG, VAR-I, VAR-II, SUBGROUPS, MRS-REGULAR: the cited copies are on a host the sources service did not accept as an author's page, so their locators (among them those of the sampled §§1.1, 1.4, 1.5, 5.4, 6.8, 8.6, 9.4) were not read.
- TREES, CHISWELL, KM06, INFINITE-WORDS: publisher pages, cited by locator only. MAK, MAK82, SELA-I, LIFT, SURFACES, DIESTEL: not fetched this round.
- The description's statements about open Tau Ceti pull requests, the Lean counterexamples compiled there, and where the eight tree-wide revisions conflict with this head: not among the materials of this review.
- That the pin's five library theorems close the five former headlines was not re-elaborated; the names and files were confirmed by search.

## Source issues

- **Gap** in IFT at §4.4, proof of Merzljakov's Theorem, condition 3), p. 25: the source says no block of the new word occurs in the earlier words; it should also exclude inverses of blocks, which the replacement step rewrites; affects the proof.
- **Gap** in IFT at §4.4, proof of Merzljakov's Theorem, p. 26: the source says the modified tuple gives the required solution directly; it should first apply an automorphism of the free extension sending the image of each variable back to that variable; affects the proof.
- **Error** in IFT at §2.7, Definition 6, second formulation, p. 9: the source says regularity is at least four in the invariant with a non-commutative solution, or the one-commutator equation with constant; it should also list the genus-two equation without constant, all of whose solutions are commutative; affects a stated result.

## For the human reviewers

- **Scope.** README §10.9 (line 2448) says that no listed source proves its statements: JSJ Theorem 3.23 (p. 125) and KM06 Theorem 32 state decidability over a limit group without proof and attribute it to an unpublished 2002 preprint.
- **Open questions.** The description ends with six questions for the maintainers (§§6.5, 7.1, 7.2, 7.10, 10.9, 11.4) and lists five corrections to §§7.4, 7.5, 7.10 and 10.1a that it does not make.
- **Licence.** The references [ALG], [VAR-I], [VAR-II], [SUBGROUPS] and [MRS-REGULAR] link to copies on one author's institutional page whose status the sources service could not classify.
- **Licence.** Untouched text: the reference [DIESTEL] links to a copy of the book on another person's university page, not the author's or the publisher's.
