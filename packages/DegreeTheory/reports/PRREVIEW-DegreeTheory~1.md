# Review of DegreeTheory (pull request #6896 at f0e2637)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, and it is not about the mathematics: the Dependencies paragraph of Layer 0 cites ComputabilityTheory's Friedberg–Muchnik section in a form that the repository's tools can silently drop. No stated result was found false: the statements checked against Shore and Lempp–Lerman hold at their locators with their hypotheses, the file elaborates with `sorry` as the only warning, and the supplier citations resolve. There are four small corrections and two format notes, none blocking. Miller's lecture notes and Soare's paper could not be read legally, so §§3.2, 3.3, 4.1 and 4.4 were checked as mathematics and against the Lean file only; that is left to the human reviewers.

## R01 (P2) — The Dependencies paragraph of Layer 0 cites ComputabilityTheory §8.3 after a list of layers without repeating the roadmap's name, a form in which the supplier edge can be lost

In "Layer 0 uses ComputabilityTheory Layers 1–4 and §8.3, Mathlib and Tau Ceti" (`TauCetiRoadmap/DegreeTheory/README.md`, line 169), the section sign after "and" stands alone. An id written this way is one the tools may read as this roadmap's own, and they drop it as soon as this roadmap has a section of that number; nothing warns anyone when that happens, and the merge order built from these lines then lacks the edge to the Friedberg–Muchnik theorem that the Check of §0.3 uses.

I ran the repository's citation reader on the README at this head: today it attributes `8.3` on that line to ComputabilityTheory only by continuing the list that "Layers" opened. The same reader, on line 639 ("§3.4 uses ComputabilityTheory §1.2, and §3.6 uses ComputabilityTheory §0.2"), attributes this roadmap's own `§3.6` to ComputabilityTheory, which shows how little separates the two readings.

The smallest change: "Layer 0 uses ComputabilityTheory Layers 1–4 and ComputabilityTheory §8.3, Mathlib and Tau Ceti."

## C01 — The Check of §4.3 can be read as asserting one c.e. degree below all the others

"With `D` computable, the theorem gives a nonzero c.e. degree strictly below every noncomputable c.e. degree" (line 784). Read with the existential first, this says that a single nonzero c.e. degree lies below every noncomputable c.e. degree, which the minimal pair of §4.4 refutes. The intended statement is the other order, and it is what `sacks_density` with `D = ∅` gives and what ComputabilityTheory §9.4 states ("no nonzero c.e. degree is minimal").

Would read unambiguously as: "below every noncomputable c.e. degree there is a nonzero c.e. degree strictly below it".

## C02 — "The direct proof of density" in §4.3 refers to nothing in the roadmap

The paragraph on `A ≤_T C ⊕ D` ends "This uniform decision at a true-path node is what the direct proof of density lacked" (lines 775–776). No direct proof of density is described anywhere in the README, and Lempp–Lerman (p. 13) say only that they do not build an explicit reduction. A reader cannot tell which proof is meant or what it lacked.

Either say which proof (for instance "a construction that builds the reduction `A ≤_T C ⊕ D` explicitly") or end the paragraph one sentence earlier.

## C03 — `exists_incomparable_le_jump` follows in one step from the `1`-generic form stated after it

In `TauCetiRoadmap/DegreeTheory/Suggested.lean`, the cone-avoidance theorem (line 366) and its `1`-generic strengthening (line 372) are both admitted. On a scratch copy the first closes with `(exists_isOneGeneric_incomparable_le_jump hA).imp fun _ h => h.2`, so as a separate `sorry` it asks an implementer for nothing beyond the second.

The file already proves its other corollaries from the admitted headline (for instance `exists_isMinimalPair_le_zeroJump` from `exists_isMinimalPair_low`). Stating the `1`-generic form first and proving the plain form from it would bring the count of admitted targets to 16.

## C04 — Two dependency lines do not list what their sections use

§3.5 states that `Λ_i` is "computable in `∅⁽ⁱ⁾`" and that `par` and `⪯` are effective, but its *Needs:* line (line 577) lists only Mathlib `List` and `Nat.find`, and the Dependencies paragraph of Layer 3 (line 639) says §3.5 uses Mathlib only. The iterated jump and relative computability come from ComputabilityTheory §3.1 (and §2.2); an implementer reading the line would not know that §3.5 waits on them.

Likewise the Dependencies paragraph of Layer 1 (line 308) names ComputabilityTheory Layers 3–5, while the *Needs:* line of §1.1 (line 189) cites ComputabilityTheory §§1.1 and 2.2. Adding the missing items to each line settles both.

## N01 — `Suggested.lean` carries the whole proved development of §§3.1–3.4 and 3.6

About 1,230 of its 1,834 lines (lines 525–1754) are definitions and proved lemmas of Layer 3 that no headline statement mentions, several of them Lean versions of README Checks. The module docstring says the file prototypes these interfaces, so nothing misleads; if the file is meant as the list of headline statements, this block would be the part to move out when the layer is implemented.

## N02 — The embedding theorem takes `P : Type`

`exists_orderEmbedding_le_zeroJump` (line 407) is stated for `P : Type`, while §1.3 says "every countable partial order". A countable order in a higher universe is isomorphic to one in `Type`, so no mathematics is lost; `P : Type*` would match the prose.

## Questions for the author

- §4.1 cites "Sacks 1963; Soare 1976, Thm 4.2, p. 524" for the jump theorem with cone avoidance for every noncomputable `C ≤_T ∅′`. Does either source state it with `C` an arbitrary noncomputable `Δ⁰₂` set, rather than a c.e. one? Neither paper could be read (both are behind their publishers' paywalls).
- §3.2 says that Miller (p. 71) proves that after the first stage visiting `β = f↾n` no guess lies left of `β`. Is that the statement on that page, with those hypotheses? Miller's notes could not be read.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1 Check, `zeroOn X` vs constant `0` | `X` not c.e. | constant `0` extends `zeroOn X`; domain of `zeroOn X` is `X`, not c.e., so not partial computable | holds; proved in Lean | none |
| §0.2 `SetDegree`, Checks | `A` noncomputable; `X = K̄` | `⊥ < deg f_X < deg A`; every total function below `f_X` computable, so `deg f_X ∉ SetDegree` | holds; Shore Thm 3.0.15, p. 8 matches | none |
| §0.3 `zeroJump`, `IsCE` | `∅`, `∅′`, Friedberg–Muchnik pair | `of ∅ = ⊥` c.e.; `∅′` c.e.; two incomparable c.e. degrees | holds; `jump ⊥ = zeroJump` by `rfl` after `jump_of` | none |
| §0.4 `IsExactPair`, `IsMinimalPair` | eventually constant sequence; comparable pair | ideal principal, pair has meet `d`; smaller of two comparable nonzero degrees is a nonzero lower bound | definitions exclude the wrong models | none |
| §1.1 `IsOneGeneric` | even numbers; an infinite c.e. set `A` | strings with a `1` at an odd place: never met, always extendable; strings with a `0` inside `A`: dense, c.e., meeting gives `G ≠ A` | Check true; Shore 6.2.13 (`n = 1`), 6.2.19, 6.2.23 match | none |
| §1.2 cone avoidance, low minimal pair | `B ≤_T A` | then `B` is comparable with `A`, so `A′` cannot be lowered to `A` | Shore Thm 5.2.2 (p. 37) has `B ≤_T A′`; 5.2.9 (p. 39), Ex. 5.2.11 (`a′ = b′ = c′`, `c = 0`) match | none |
| §1.3 embedding | `p ≤ p′`; `p ≰ p′`; empty `P` | `{q ≤ p} ⊆ {q ≤ p′}`; `p ∉ {q ≤ p′}`, so the join for `p′` is below `⊕_{j≠p} G^[j]`; empty embedding exists | holds; needs very independence as stated | N02 |
| §1.4 exact pairs and corollaries | strictly increasing `a`; iterated jumps | lub `u ≤ b, c` gives `u ≤ a_n < a_{n+1} ≤ u`; glb `g ≤ a_n` while `a_{n+1} ≤ g` | Shore 5.2.14–5.2.16 (p. 40), 5.2.18 (pp. 41–42) match; corollaries proved in Lean | none |
| §1.5 jump inversion | `J ≱_T ∅′`; a `Δ⁰₃` degree with no set c.e. in `∅′` | every jump is `≥_T ∅′`; `B′` is c.e. in `∅′` when `B ≤_T ∅′` | Shore 5.3.1 (p. 44), Ex. 5.3.4, 5.3.5 (pp. 45–46, enumeration recursive in `0′`) match | none |
| §2.1 trees | identity tree, copying and oracle-ignoring functionals | `Φ_e^{σ0}(|σ|) ≠ Φ_e^{σ1}(|σ|)`: splitting; constant values: no splits | Shore Defs 9.2.1, 9.2.10, 9.2.17, 5.2.10, Lemmas 9.2.16, 9.2.19, 9.2.20, Prop. 9.2.18 match | none |
| §§2.2–2.3 minimal degrees | `c = 0`; a c.e. minimal degree | cover below `0″`; Tau Ceti's low c.e. set gives a set degree strictly between | Shore Thm 9.2.21 (p. 121), Ex. 9.2.37, Thm 9.3.1 (p. 124) match; corollaries proved in Lean | none |
| §3.1 liminf outcome | root outcomes `0,1,0,2,…`; `0,1,2,…`; alternating `∞,0` | `LeftVisits` of `0` infinite; no outcome infinite; liminf `∞`, node `0` initialized infinitely often | three Checks true; uniqueness proved in Lean | none |
| §3.2 negative-node criterion | `∞` finitely often, final counter `c*` | earlier outcomes are values `< c*`, which lie right of `c*`; left visits are the finitely many `∞` | holds; proved in Lean | none |
| §3.3 preservation | `T = {0,2}`, `l = U = 1`, `0` enters both sides; `l ≡ 1`, `T = ℕ` | value at stage `0` is `0`, at stage `2` is `1`; no stage has `1 < l t` | both Checks true and proved in Lean | none |
| §3.4 true stages, hat convention | stage `3` of `s ↦ s`, use `10`; use `≤ a + 1` | `4 < 10` enters later; nothing `≤ a` enters after a true stage | Check true; "least `a`" and Lean's "every `a`" agree | none |
| §3.5 iterated trees | `T₀`, `T₁`; constraint (5) | `T₀` binary, `T₁` has outcomes `∞` and every node of `T₀`; each pair has finitely many forced predecessors | Lempp–Lerman (1)–(6.2), Lemma 1, pp. 2–5 match | C04 |
| §3.6 normalized uses | `x < ⌊s/2⌋`; the two Check programs | `û ≤ x + 1 + ⌊s/2⌋ ≤ s`; unhalved use `3 + 4 = 7 > 6`; running maxima `2,2` become `3,4` | holds; Lempp–Lerman p. 2 and p. 14 match; ComputabilityTheory §9.1 has uses `0, 2, 0` | none |
| §4.1 jump theorem with cone avoidance | `J = ∅″`, `C = ∅′`; `x ∉ J`; `A` finite | column `x` of `B` full iff `x ∉ J`; `J(x) = 1 − lim_y A(⟨x,y⟩)`; finite `A` forces a cofinite column into `A` | statement and route consistent; sources unread | question |
| §4.2 consequences | `J = ∅″`, `C = ∅′` | `∅″` is `Σ⁰₂` and above `∅′`; `∅′ ≰_T A` gives `a < 0′` | Lempp–Lerman p. 9 matches; `zeroJump ≤ of A.jump` holds for every `A` | none |
| §4.3 density | `D <_T C`; `D = ∅` | (19)–(21) give `D <_T A ⊕ D <_T C`; `C ⊕ D ≡_T C` | Lempp–Lerman pp. 13, 14, 19 match (p. 19 read from the page image) | C01, C02 |
| §4.4 minimal pair | acting node between `α⌢∞` stages | it extends `α⌢l_α` or lies right of `α`, so its restraint includes `u_α` | statement is the classical one; Miller unread | question |
| `exists_incomparable_le_jump` | one-step probe | closes from the `1`-generic form by `Exists.imp` | follows in one step | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | ComputabilityTheory §§2.2, 3.1 | yes | yes | set oracles, parity join, degrees; the jump |
| 0.3 | ComputabilityTheory §§1.1, 3.1, 8.3 | yes | yes | relative c.e. sets; jump; Friedberg–Muchnik |
| 1.1 | ComputabilityTheory §§1.1, 2.2, 3.1 | yes | yes | |
| 1.2 | ComputabilityTheory §3.1 | yes | yes | |
| 1.3 | ComputabilityTheory §5.3 | yes | yes | Kleene–Post, for the Check |
| 1.4 | ComputabilityTheory §3.1 | yes | yes | |
| 1.5 | ComputabilityTheory §§3.2, 4.3 | yes | yes | Post's theorem; Limit Lemma for every `Z` |
| 2.1 | ComputabilityTheory §§0.2, 3.1 | yes | yes | |
| 2.3 | ComputabilityTheory §§4.3, 9.4 | yes | yes | "no nonzero c.e. degree is minimal" |
| 3.4 | ComputabilityTheory §1.2 | yes | yes | fresh entries `A_{s+1} ∖ A_s` |
| 3.6 | ComputabilityTheory §0.2 | yes | yes | stage evaluation, use principle |
| 4.1 | ComputabilityTheory §§0.2, 1.2, 3.2, 4.3 | yes | yes | |
| 4.2 | ComputabilityTheory §3.2 | yes | yes | |
| 4.3 | ComputabilityTheory §§0.2, 1.2, 9.4 | yes | yes | §9.4 for the Check |
| 4.4 | ComputabilityTheory §§0.2, 9.1 | yes | yes | length of agreement |

- Source locators checked against the text: 30 in Shore's draft (theorem numbers and printed pages), 17 in Lempp–Lerman's preprint; 0 in Miller, 0 in Soare.
- Library declarations opened at the pin: `exists_low_degree_mem_Ioo` and `not_covBy_degree_of_rePred` (`TauCeti/Computability/SacksSplitting/Degree.lean`), `evalStage_use_le` and `evalStage_eq_some_of_eqOn` (`TauCeti/Computability/SingleOracle/Stage.lean`), `isSigma_one_jump`, `isSigma_two_iff_isSigma_one_jump`, `strictMono_degree_iterate_jump`, `computableIn_jump_iff_exists_converges`, `setAnswers`; the pinned Tau Ceti has no `1`-generic sets, exact pairs, minimal pairs, set-degree carrier or true stages.
- Cross-roadmap citations resolved: 15 *Needs:* lines and the Conventions' §§6.1, 6.3 against ComputabilityTheory on main; all sections exist.
- Dependency check: `43 roadmaps, 144 edges, 0 problem(s)`; the repository's section check reports 0 cycles and 0 unresolved citations.
- Elaboration of `TauCetiRoadmap/DegreeTheory/Suggested.lean`: 17 `declaration uses sorry` warnings, no other message. The elaborated types of all 194 declarations were compared with the README; the 12 that looked to have lost a binder had not (definitions that do not use the order on outcomes; `h` is present).
- One-step probes on a scratch copy: `exists_incomparable_le_jump` closes (C03); `not_rePred_of_isOneGeneric` and `IsCE.sup` do not.
- Headline theorems, all stated in Lean: `exists_exactPair` with `not_isLUB_range_of_strictMono` and `not_exists_inf`; `exists_covBy_le_jump_jump`, `exists_isMinimal_le_zeroJump`, `not_isCE_of_isMinimal`; `sacks_jump_coneAvoiding`, `sacks_jump`, `exists_isCE_high_lt_zeroJump`; `sacks_density`, `exists_isCE_mem_Ioo`; `lachlan_yates`; `exists_orderEmbedding_le_zeroJump`, `friedberg_jump_inversion`, `shoenfield_jump_inversion`.
- The description was read against the head: five layers, 17 admitted targets, the proved list and the page locators it gives for Shore and Lempp–Lerman agree with the files.

Downstream use: Sacks density (`exists_isCE_mem_Ioo`), 4 clauses: c.e. degree → §0.3 `IsCE`; order on degrees → §0.2 `SetDegree`; `a < b` → hypothesis; a c.e. degree strictly between → §4.3 `sacks_density` with §0.3 closure under joins.

Downstream use: Sacks jump theorem (`sacks_jump_coneAvoiding`), 6 clauses: `Σ⁰₂` → Tau Ceti `ArithmeticalHierarchy.IsSigma ∅ 2`; `J ≥_T ∅′` and `C ≤_T ∅′` → §0.3 `zeroJump`; `C` noncomputable → Mathlib `ComputablePred`; `A` c.e. → Mathlib `REPred`; `A′ ≡_T J` → Tau Ceti `Set.jump` and §0.2; `C ≰_T A` → §0.2.

Downstream use: Lachlan–Yates (`lachlan_yates`, `exists_isMinimalPair_isCE`), 3 clauses: c.e. and noncomputable → Mathlib `REPred`, `ComputablePred`; common lower bounds computable → §0.2; minimal pair → §0.4 `IsMinimalPair`.

Overlap check: read ComputabilityTheory, SecondOrderArithmetic, TypeTwoComputability; nothing shared (ComputabilityTheory names infinite injury, permitting, density and jump inversion as outside its scope; SecondOrderArithmetic owns the low basis theorem and PA degrees, which this roadmap does not state).

Source independence: 15 passages compared with 2 sources (Shore, Lempp–Lerman), none shared beyond formulas; the closest is the decision of `A` from `C ⊕ D` in §4.3, which keeps the five steps of Lempp–Lerman p. 19 in order, reworded and with reasons added; largest share Shore, about 33 of 65 locators; contents compared with Shore: independent (Layer 1 opens with Shore §6.2, splits §5.2 between §1.2 and §1.4 and puts §5.1 between them). Miller's notes were not read.

Research link: the headline targets are the structure theorems of `D` and the c.e. degrees (Spector 1956; Sacks 1963, 1964; Lachlan 1966; Yates 1966) that Shore's chapters on the theories of `D` and `D(≤0′)` build on; Lempp–Lerman's framework (p. 2) serves the existential theory of the r.e. degrees with jump relations. Rests on the sources read.

Scope: mainstream mathematics — headline targets are stated in Sacks, Ann. of Math. 77 (1963) and 80 (1964) and Trans. AMS 108 (1963), and Soare, J. Symbolic Logic 41 (1976); venues verified from Lempp–Lerman's reference list and the journal's page; no cited author is the pull request's author.

## Not verifiable

- A. W. Miller, *Lecture notes in computability theory*: the address given in the README was not accepted as an author's page and no other legal copy was found, so Prop. 17.1, Thm 31.1, §32 and Thm 32.1 (§§3.2, 3.3, 3.4, 4.1, 4.4) were not checked at their pages.
- R. I. Soare, "The infinite injury priority method", J. Symbolic Logic 41 (1976): behind the publisher's paywall; Thm 4.2 (p. 524) and Thm 3.2 (p. 521) not checked.
- The original papers of Spector, Friedberg, Shoenfield, Sacks, Lachlan and Yates, cited without locators: not read.
- Shore's `Fu(T, σ)` and the printed pages of §6.2 were not looked up; §6.2 is cited by number only.

Automatic checks set aside as false positives: three definitions flagged for choosing their datum (`SetDegree.jump`, `truePathNode`, `truePath`), where the file proves the value independent of the choice (`jump_of`; uniqueness of the liminf outcome); a report that ComputabilityTheory has no Layer 0, 1 or 3, where that roadmap writes its layers `L0`–`L9` and the section check resolves them; a report that `TrueStages.IsTrueStage` is declared nowhere, where `Suggested.lean` declares it in its own namespace.

## Source issues

- **Misprint** in Shore, *The Turing Degrees* (draft of 2015-05-20) at Corollary 5.1.23, p. 35: the source says every countable partial "older" embeds in the degrees below `0′`; it should be partial order; affects nothing.

## For the human reviewers

- Miller's lecture notes, the source of §§3.2–3.4 and 4.4, could not be read: the wording and arrangement checks were not made against them.
- The route of §4.1 (persistent commitments, true stages, no tree) is the pull request's own derivation, as its description says; no cited source was read that states it. The theorem itself is Sacks's.
- Shore is cited from a 2015 draft and Lempp–Lerman from a preprint, both on their authors' pages with no stated licence; the README gives no published version of either.
