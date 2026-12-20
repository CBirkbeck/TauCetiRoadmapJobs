# Review of DehnFunctions (pull request #6801 at ad70fff)
**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired: §2.1 now states reflexivity of `≼` and the pointwise comparison with their monotonicity hypotheses, and §3.3 takes quasi-isometries, word metrics and quasi-isometric groups from CoarseGeometryOfGroupsDictionary §§1.2 and 1.4, which is on main and states them. Every statement, Check and worked example was recomputed, the new counterexample to transitivity included, and all are correct. There are two small corrections and one format note, none blocking, and four points for the human reviewers (reuse of a Mathlib pull request, an unread main source, ownership of area against another open roadmap, a proof route not taken from a source).

## C01 — The branch does not contain the roadmap that §3.3 cites, although main does

The needs line of §3.3 (README line 322) cites CoarseGeometryOfGroupsDictionary §§1.2 and 1.4. That roadmap is on main and states what is used (table below), but the branch was cut before it arrived, so in the branch's own tree the two citations name a folder that is not there, and a tool that reads the needs from the branch point finds no roadmap of that name. The text needs no change. Merging main into the branch makes the citations resolve where they are read; a trial merge of this head with main has no conflict.

## C02 — The description's sentence on the section check describes an earlier head

The description says that on this branch the check "reports as unresolved the citations of the roadmaps of this series that are not on `main` yet, and those of CoarseGeometryOfGroupsDictionary". At this head no needs line cites a roadmap of the series (QuasiIsometries §5.2 is cited in a Check of §3.3 only), and the check reports two lines, both for CoarseGeometryOfGroupsDictionary §§1.2 and 1.4. The sentence would be right as: "On this branch alone it reports as unresolved the two citations of CoarseGeometryOfGroupsDictionary, which is on `main` but not on the branch."

## N01 — Twelve proposed names stand in code font

For example `area_eq_zero_iff`, `area_pow_le`, `kerBall_finite` and `IsConjRelDecomp.exists_chain`. Each section now says which of its names are proposals, so a reader is not misled; the house convention reserves code font for names that `Suggested.lean` or a library declares, and writing the proposals in prose would follow it.

## Earlier findings

- R01 of the previous review (reflexivity of `≼` and `f ≤ g ⇒ f ≼ g` without hypothesis): repaired. §2.1 now reads "`DehnLE f f` for monotone `f`; `f ≤ g` pointwise implies `DehnLE f g` when `f` or `g` is monotone", with the odd/even function as a Check; the Conventions say "reflexive and transitive on monotone functions … and neither on all functions".
- R02 (needs of §3.3 cited the open roadmap QuasiIsometries): repaired. The needs line reads "§§3.1–3.2; CoarseGeometryOfGroupsDictionary §§1.2, 1.4"; the Dependencies of Layer 3, the scope, the supplier contract, the summary and the module docstring agree, and the statement is written in that roadmap's words.
- C01 (`core = true`): applied. C03 (sanity checks named in the module docstring; `[Finite α]` dropped from the case without relators): applied. C04 (`4k + 4` for `k ≥ 1`): applied. N01: each section now marks its proposed names. N02: the pull-request number is gone from the prose and stays only in the link of the References.
- C02 of the previous review was mistaken, and the head is right not to follow it. It claimed that `≼` is transitive when the middle function is monotone; the bound it sketched does not close (the linear term needs a constant `CDk + C` while the argument of `h` fixes it at `Dk`). The new Check of §2.1 refutes the claim: with `g m = k·k!` on `[k!, (k+1)!)`, `f n = g(n+1) + n + 1` and `h m = g(m−1) ∸ m`, both `f` and `g` are monotone, `f ≼ g ≼ h` with `C = 1`, and at `n = C! − 1` one gets `h(C·C!) = 0`, right side `C·C!`, left side `(C+1)!`. So "for monotone `f`" in §§3.1 and 3.3 is needed by the route, as the text has it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 area, Checks | `⟨a,b∣b⟩`; `⟨a∣a²,a³⟩`; `b⁻¹` | `area(bⁿ)=n` by exponent sum; `a = a³(a²)⁻¹`, area 2 not 1; no inverse relators: exponent sum `≥ 0` | true | none |
| 1.1 API | `k = 0` in `area(wᵏ) ≤ k·area w`; `w` outside kernel | `0·⊤ = 0 = area 1`; `area ≤ 1` iff trivial or one conjugate | true | none |
| 1.2 Dehn function, Checks | `⟨a,b∣b⟩`, `⟨a∣a²⟩`, family `aₖ` | `dehn n = n`; `⌊n/2⌋`; `x(2k+1)+y(2k+3)=1` least at `(k+1,−k)`, sum `2k+1`; `⊤.toNat = 0` | true | none |
| 1.2 `dehn_le_iff`, `dehn_mono` | `α` infinite | junk `dehn 1 = 0` with unbounded areas: `Finite α` needed, present in Lean | true | none |
| 1.3 transport | `M = 0`, `P = Q = ⟨a∣⟩`, `w = a`; `a⁵` | `⊤ ≤ 0·⊤ = 0` false outside kernel; area of `a⁵` 2, then 1 | true as stated | none |
| 2.1 reflexivity, pointwise | `f = n²` odd, `0` even; `g` monotone, `f ≤ g` | `n² ≤ C(n+1)` fails for odd `n > C+1`; `f n ≤ g(n+1)`, `C = 1` | true with hypotheses | repaired |
| 2.1 transitivity | factorial triple of the Check; `C = 0, 1, 2` | `C=0`: `2 ≤ 0` false; `C=1`: `2 ≤ 1` false; `C=2`: `6 ≤ 4` false; general `(C+1)! > C·C!` | true: last function monotone needed | none |
| 2.1 linear growth, eventual bound | `f ≼ 0`; `n ≥ n₀` | `f n ≤ Cn + C`; finitely many `n < n₀` absorbed in the additive `C` | true | none |
| 2.2 polynomials, exponentials | `(a,b) = (1,0), (2,1)`; `3ⁿ` vs `2ⁿ` | `n ≼ 1` true so `a,b ≥ 1` needed; `n² ⋠ n`; `3ⁿ ≤ 2^(2n)` | true; agrees with Ril06 line 913 | none |
| 3.1 comparison lemma, independence, retracts | `P.rel = ∅`; retraction `p∘i = id` | `Q.dehn n ≤ M₁·P.dehn(Kn) + M₂n`; `b⁻¹ψφ(b)` in kernel since `p i = id`; only `P.rel` finite used | true; README = Lean | none |
| 3.1 `IsDehnFunction` | trivial group; `ℤ` with any `f` | `f ≃ 0` iff linear growth; Check of 5.1 holds without monotone `f` (`f ≼ P.dehn ≼ 0` computed directly) | true | none |
| 3.2 short relators | `ℤ²`, `k = 3, 4` | kernel words have even length; none reduced of length 2 | true | none |
| 3.3 quasi-isometry invariance | chains `Q.dehn ≼ P.dehn ≼ f` and `f ≼ P.dehn ≼ Q.dehn` | last terms `f` (monotone assumed) and a Dehn function; transfer of `x r x⁻¹` is a conjugate of `T_{hx} r` | true; agrees with Ril06 Theorem 2.7.1 (line 905) | repaired (supplier) |
| 4.1 cocycles, chains | `f(uwu⁻¹)`; `a⁶` in `⟨a∣a²,a³⟩` | `ρ(u)f(w)`; chains `3·[a²]` and `2·[a³]` | true | none |
| 4.2 injectivity criterion | `P.rel = ∅`; `⟨a∣a²,a³⟩`; Fox value on commutator | `0 ≤ 0`; `3 > area(a⁶) = 2` without injectivity; `1 − aba⁻¹` | true; README = Lean after unfolding | none |
| 5.1 no relators | `α` infinite | kernel trivial, `kerBall = {1}`, `sSup {0} = 0`: no `Finite α` | true; Lean now without it | none |
| 5.2 finite groups | trivial group; inverse letter | `(of g)⁻¹ → of g⁻¹` costs 2; total `2n + (n−1) + 1 = 3n`; `⟨e∣e⟩` has `dehn n = n` | true | none |
| 5.3 `ℤ²` | `n = 0, 1, 2`; `dehn 4` | Fox value `(1+…+aⁿ⁻¹)(1−bⁿ) = c(1−b)`, `‖c‖₁ = n²`; `pq ≤ n²/4`; `k² ≤ dehn(4k)` | true | none |
| 5.4 `BS(1,2)` | matrices; `k = 0, 1`; `BS(1,1)` | `s⁻¹as = [[1,2],[0,1]] = a²`; Fox value at relator `s⁻¹a − s⁻¹`; `w₁ = r·a r⁻¹a⁻¹`; in `ℤ²` winding numbers `+1, −1` on `k` cells each: area `2k` | true | none |
| 5.4 relator against Tau Ceti | `t⁻¹(a^m t a^(−n) t⁻¹)t` | `t⁻¹a^m t a^(−n)`: conjugate of the inverse of `t aⁿ t⁻¹ a^(−m)` | true | none |
| 6.1 bounded conjugators | `N = 0`; `aᵏba⁻ᵏ` | empty list; `k ≤ 1 + (2k+1)` | true; README = Lean | none |
| 6.2 word problem | `k = 0`; `ℤ²` | three items as Ril06 Theorem 2.5.8 (line 786); `g n = n²` | true; README = Lean | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | CoarseGeometryOfGroupsDictionary §1.2 | on main | yes | a quasi-isometry is a coarse Lipschitz map with a coarse Lipschitz coarse inverse; composites and coarse inverses are quasi-isometries |
| 3.3 | CoarseGeometryOfGroupsDictionary §1.4 | on main | yes | word metric of a `Group.Generators`, change of generators for a finite family, quasi-isometric finitely generated groups independent of the families |
| 3.3 (Check) | QuasiIsometries §5.2 | at the head of its open pull request, which adds the roadmap | yes | finite-index subgroups; used by the Check only, not on the needs line |

- Downstream use: quasi-isometry invariance of the Dehn function (the summary's second headline; HyperbolicGroups and QuasiIsometries name it), 4 clauses: quasi-isometric finitely generated groups → CoarseGeometryOfGroupsDictionary §1.4; finitely presented → Mathlib `Group.IsFinitelyPresented`; `Group.IsDehnFunction` → §3.1; short relators → §3.2. Not stated in Lean: neither pinned library has quasi-isometries (searched both; Mathlib has `Group.Generators.wordLength` only), and the supplier's Lean file declares none, as the docstring says.
- Downstream use: a hyperbolic group has `Group.IsDehnFunction G 0` and a decidable word problem (HyperbolicGroups, open), 4 clauses: area → §1.1; `dehn` → §1.2; presentation by short relators → §3.2; decidability → §6.2.
- Source locators checked against the text: 0 of the cited sources could be read; the definition of `≼`, §2.2, §3.3 and §6.2 were compared with Riley, arXiv:math/0603059 (Ril06 lines 46–50, 786–789, 905–915), by the author of the cited chapter.
- Library declarations opened at the pins: 27, all present where cited (among them `Group.Presentation.ker_lift`, `isFinitelyPresented_iff_exists_finite_presentation`, `FreeGroup.norm_mul_le`, `FreeGroup.prod`, `groupCohomology.cocycles₁`, `Representation.leftRegular`, Tau Ceti `Representation.freeCocycle`, `freeCocycle_mul`, `freeCocycle_of`, `Group.IsFinitelyPresented.isFinitelyNormallyGenerated_ker`, `FreeGroup.primrec_reduce`, `primrecPred_mk_eq_one`, `wordsOverOfLengthLE`, `TauCeti.GraphOfGroups.baumslagSolitarRelator`). Neither library has area or a Dehn function.
- Cross-roadmap citations resolved: 3 (table above).
- Dependency check: `depcheck: 55 roadmaps, 187 edges, 0 problem(s)`. Section check: two `UNRESOLVED` lines, CoarseGeometryOfGroupsDictionary §§1.2 and 1.4 at README line 322, "no roadmap has that name", read against the branch point `b6636c4`, which predates that roadmap on main (C01).
- Elaboration of `Suggested.lean`: 16 `sorry` warnings and nothing else; no `set_option`, no sorried data. One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`, `exact?`) on a copy: none of the 16 closes. `#check @name` for the 25 declarations compared with the README: no binder lost; `dehn_eq_zero_of_rel_eq_empty` carries `[DecidableEq α]` only, as §5.1 says.
- No change outside the folder.

Overlap check: read CoarseGeometryOfGroupsDictionary, ThompsonGroupF and AsymptoticDimension (main), and HyperbolicGroups, QuasiIsometries, RightAngledArtinGroups, GromovHyperbolicGroups and RelativelyHyperbolicGroupsAndDehnFilling (open). Quasi-isometries, word metrics and quasi-isometric groups: CoarseGeometryOfGroupsDictionary §§1.2, 1.4, cited. Area, the Dehn function and their invariance: this roadmap; HyperbolicGroups and ThompsonGroupF cite it. GromovHyperbolicGroups §5.2 also defines area in prose, citing neither (for the human reviewers). The relative Dehn function of RelativelyHyperbolicGroupsAndDehnFilling §1.2 is another object. The Baumslag–Solitar relator: Tau Ceti, over `Bool`; §5.4 says how its copy relates.

Source independence: 4 passages compared with 1 source (Riley, arXiv:math/0603059, standing in for the unread chapter by the same author), none shared; largest share clayMargalit17, 9 of 14 locators; its text and table of contents could not be read, so wording and arrangement were not compared with it. By the theorem numbers the README cites, the layers do not run in the chapter's order (Theorem 8.2 is Layer 6, Theorems 8.6–8.7 Layer 3), and Layer 4 is not from it.

Research link: Dehn functions as quasi-isometry invariants of finitely presented groups (Alonso 1990; Gersten 1992, 1993), behind the linear isoperimetric characterisation of hyperbolic groups and the theory of filling invariants; README references and Riley, arXiv:math/0603059, §§2.5–2.7.

Scope: mainstream mathematics — geometric group theory: Riley's chapter in Clay–Margalit (eds.), Princeton University Press 2017 (text unread), Alonso, C. R. Acad. Sci. Paris 311 (1990), Gersten, MSRI Publ. 23, Springer 1992 and LMS Lecture Notes 181, CUP 1993 (venues from Riley's bibliography, arXiv:math/0603059, where the headline theorems are stated).

## Not verifiable

- clayMargalit17 (Theorems 8.2, 8.6, 8.7, 8.8; Exercises 3, 5, 11; §§8.2, 8.4; Lemmas 8.1, 8.3; Theorems 8.4, 8.5, 8.9–8.11): no legal copy found by title; every sampled locator of §§1.2, 2.1, 3.1, 3.3, 5.2, 5.3, 5.4 and 6.2 is unchecked. §§1.1, 1.3, 2.2, 4.1, 5.1 and 6.1 of the sample cite no source at their statements.
- gersten92: paywalled publisher. fox53, gersten93: the publisher's host is in no licence class. alonso90, lyndonSchupp77: no legal copy found.
- That the lower bound of §4.2 is in gersten92 in the form stated, and that §6.1 is in gersten93: not read; both statements were checked directly instead.

Automatic checks set aside as false positives: two lines reporting that no roadmap is named CoarseGeometryOfGroupsDictionary, for §§1.2 and 1.4 on the needs line of §3.3. The roadmap is on main and states both sections; the names were looked up in the tree of the branch point, which is older than that roadmap's arrival on main.

## Source issues

- none

## For the human reviewers

- Reuse: the definitions of §§1.1–1.2 and of `Suggested.lean` (`symmRel`, `IsConjRelDecomp`, `area`, `kerBall`, `dehn`) repeat those of pull request 42005 of mathlib4, file `Mathlib/Geometry/Group/DehnFunction.lean`, whose GitHub author is this pull request's author; the README credits H. L. Su and J. Springer.
- Not tested: the main source, Office Hour 8 of clayMargalit17 (9 of 14 locators), could not be read, so neither the wording nor the arrangement was compared with it.
- Ownership: GromovHyperbolicGroups (open, another author) defines area in its §5.2 and proves the linear bound and its independence of the presentation there, citing neither roadmap; which of the two owns area is undecided.
- Route: the description says the proof of §3.3 is not taken from a source and has no machine check; the review followed the sketch and found no gap, and the theorem itself is Alonso's.
