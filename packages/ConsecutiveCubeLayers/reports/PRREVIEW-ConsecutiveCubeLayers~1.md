# Review of ConsecutiveCubeLayers (pull request #5533 at 5c4f3b4)

**Verdict:** needs changes

**Summary.** Needs changes, for two defects of the Lean part and none of the mathematics: the folder has no `Suggested.lean` (its seven admitted statements sit in code blocks of the README, where nothing builds them), and the recognition target `recognize` is an executable search written with a `set_option` that it does not need. Every statement of the four layers was recomputed and holds, including the split inequality of 3.2 and both estimates of Layer 4. There are one small correction and three format notes. The main source [H] and the archive [L] are on a host that could not be read, so their locators are unchecked, and the standing of that preprint as a source is left to the human reviewers.

## R01 (P2) — The folder has no `Suggested.lean`: the headline statements exist only as code blocks of the README

The acceptance test of a roadmap is the file `TauCetiRoadmap/ConsecutiveCubeLayers/Suggested.lean`, built against the pinned libraries; here the folder holds `README.md` and `metadata.toml` only, so nothing is built, and the limit theorem `density`, the equivalence `layered_iff_bounded` and the attained maximum `isGreatest_edges` are tested against nothing. The names the README puts in code font (`Represents`, `Layered`, `D`, `F`, `crossing`, …) are declared in no file.

The content is ready: the five blocks of the README, concatenated in order, elaborate at the pins with seven `sorry` warnings and no error. The smallest change is to move them into `Suggested.lean` and leave the README as prose: a module docstring saying that the roadmap is the README and that all headline theorems are statable; the namespace `TauCetiRoadmap.ConsecutiveCubeLayers` (the blocks open `TauCeti.ConsecutiveCubeLayers`, which is the library's own namespace); a docstring on each declaration; the binders of `bounded` and `layered_iff_bounded` written in their signatures rather than through the `variable` line of 1.2 (line 95). R02 changes what is moved.

## R02 (P2) — `recognize` (1.2) is an executable search carrying a `set_option`, and its correctness theorem is `layered_iff_bounded` again

The text of 1.2 asks to "Implement a Boolean search by enumerating the two maps on the bounded cube" (line 89), and the block defines `recognize : (I → J → Bool) → Bool` with `set_option synthInstance.maxSize 5000 in` inside its body (line 108). A roadmap states mathematics, not procedures, and no statement may depend on an option override. Two probes on a copy of the blocks: with the `set_option` line deleted the file still elaborates, so the override is not needed; and `recognize_correct` closes by `simp [recognize, layered_iff_bounded]`, so it asks an implementer for nothing beyond `layered_iff_bounded`.

The mathematical content is one sentence: for finite parts with decidable equality, being layered is decidable, because `layered_iff_bounded` reduces it to a bounded quantification over finitely many maps. State that in the prose of 1.2 as a consequence of the equivalence, and drop `recognize`, `recognize_correct` and the sentence on implementing the search (the sentence that the bound gives decidability with no efficiency claim can stay).

## C01 — The coordinate split of 2.2 cites [AS] with no locator

A reader cannot find the argument from "[AS]" alone (line 164). It is in [AS] §2, the inequality displayed just before (1): no edges from the lower sets containing the coordinate to the upper sets avoiding it, and a matching the other way. Write "[AS, §2]". Note that [AS] gets strictly smaller children from a ground set of least size, whereas 2.2 chooses the coordinate along an edge; both are correct, and the README's choice is its own.

## N01 — TeX delimiters throughout

The README writes its mathematics between `$…$` and `$$…$$` (from line 3 on, and every display). House style is Unicode, with formulas in code spans or indented code blocks.

## N02 — Two roadmaps are named by their titles

The scope section (lines 318–320) cites *Symmetric chain decompositions, Sperner properties and Dedekind numbers* and *Entropy and source coding*; cite them by name, `SymmetricChainDecompositions` and `EntropyAndSourceCoding`.

## N03 — Universe and process wording

The blocks fix `{I J U : Type}` and `{α : Type}`, so the statements live in universe 0 only; universe-polymorphic binders cost nothing here. "Prototypes" and "admitted statements … mark proof obligations" (lines 39–40) describe the drafting, not the mathematics.

## Questions for the author

- 1.2, 2.1, 2.3 and 4.2 cite only modules of the Lean archive ([L, Cube], [L, Families], [L, Lower]). Does [H] state the bounded-witness equivalence (ranks `s`, `s+1` on `2s+1` coordinates) and the packing bound of 4.2, and where? A module name locates no statement for a reader of the mathematics. I could read neither [H] nor [L].
- Is there a copy of [H] on a host that can be classified (arXiv, HAL)? The repository it is on was refused as a source host, so its seven locators stay unchecked.

## Verified sound

No changed section cites another roadmap in a `*Needs:*` line (Mathlib and Tau Ceti only), so there is no table of supplier citations.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 common upper neighbour; Check | k-sets a≠a′; K₂,₂; 3×3 with i≠j | \|a∪a′\| ≥ k+1 so neighbour = a∪a′; {i} ⊆ {1,2,3}∖{j} iff i≠j, k=1 | true; C₄ fails, C₆ holds | none |
| 1.2 `layered_iff_bounded` | profile map; k=0; empty I, J | image sizes r ≤ s; edge adds one profile (value 0 at i); pads s−r = (s+1)−(r+1); s + (s+1) = 2s+1 coordinates | true | none |
| 1.2 `recognize_correct` | one-tactic probe; file without the option | closes by `simp [recognize, layered_iff_bounded]`; elaborates without `set_option` | padding, override unneeded | R02 |
| 1.2 Check | empty relation, 1×1 | singletons and 2-sets on disjoint supports: 0 inclusions; ∅⊆{1}, {1}⊄{2} | true | none |
| 2.1 `isGreatest_edges`, Check | m=0; n=0; (2,2) | 0 attainable for all m,n; bound mn; {1},{2} vs {1,2},{2,3}: 3 edges; 4 impossible by 1.1 | D(2,2)=3 | none |
| 2.2 split bound | edge a⊂b, x=b∖a; A₁=∅ | A₀→B₁: b=a∪{x}, matching ≤ min(m₀,n₁); child 0 loses b, child 1 loses a | true | C01 |
| 2.3 block identities, Check | d=4,k=2; k=d−1 | u=C(d−1,k−1), v=C(d−1,k), u/B=k/d, z=kv=(d−k)u; (3,3,6): six-cycle | true | none |
| 2.3 superadditivity | markers per copy; D(1,0)=0 | lower set of copy 1 holds marker 1, upper set of copy 2 does not | true, monotone | none |
| 3.1 R″ formula | a=−ln x, b=−ln(1−x) | numerator h²+(1−2x)(a−b)h−x(1−x)(a−b)² = (h+(1−x)(a−b))(h−x(a−b)) = ab; h < 2ab from b>x, a>1−x | R″=(h−2ab)/h³ ≤ 0 | none |
| 3.1 `crossing` | t=0, 1−q, 1; q=0, 1 | at t=1−q both sides q(1−q); at 0,1 both 0; q=0: 0 ≤ 0 | true | none |
| 3.1 Check | x=1/2 | R=(1/4)/ln 2; F=1/4 | true | none |
| 3.2 split inequality | X,Y>0 real, t=X/(X+Y) | crossing = min(tp,(1−t)(1−p))+t(1−t)s; \|s\|>δ: gap ≥ 2t(1−t) ≥ min(t,1−t); \|s\|≤δ: t(1−t)δ ≤ (ε/2)h(t) | true with C=2/(εδ²) | none |
| 4.1 upper estimate | N<exp C; D=0; children X,Y≥1 | mn ≤ N²/4 ≤ cN; min(Xa,Y(1−b)) = min(m₀,n₁) | true | none |
| 4.2 lower estimate | m=0; rounding | jz ≥ (min(p/a,(1−p)/(1−a)) − B/N)·N·k(1−a); m=0: right side < 0 = D | true | none |
| 4.3 `density`, `square` | q=1/2 | q(1−q)/H₂(q) = F(q); 1/4 over 2m·log₂(2m), 1/2 over m·log₂ m | README = Lean | R01 |
| Tau Ceti bound | n<k | `(n.choose k : ℝ) ≤ exp (n * binEntropy (k / n))`, no hypothesis | as used in 4.2 | none |

- Source locators checked against the text: 1 ([AS] §2, for 2.2; the 4-cycle and 6-cycle of the Check of 1.1 agree with [AS] §1); 7 into [H] and 4 into [L] not readable.
- Library declarations opened at the pin: 14 Mathlib names of the supplier contracts found (among them `Real.strictConcave_binEntropy`, `Real.deriv2_binEntropy`, `Nat.findGreatest_is_greatest`, `Set.Sized`, `tendsto_nat_floor_div_atTop`); `TauCeti.choose_le_exp_mul_binEntropy` in `TauCeti/Analysis/SpecialFunctions/BinaryEntropy.lean`.
- Cross-roadmap citations resolved: 2 (the two titles of the scope section are `SymmetricChainDecompositions` and `EntropyAndSourceCoding` on main; neither is a supplier).
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: the README's blocks concatenated elaborate with seven `sorry` warnings; `#check @name` on `Layered`, `bounded`, `recognize`, `edges`, `density`, `crossing` shows the binders the prose states (finiteness and decidable equality reach `bounded` and `recognize` through the `variable` line).
- Automatic checks: one failed (the missing `Suggested.lean`), real, raised as R01.
- Downstream use: the limit of `D(m,n)/(N log₂ N)` (README summary), 5 clauses: D → 2.1; F → 3.1; N → ∞ and m/N → q on a filter → Mathlib `Filter.Tendsto`; q ∈ (0,1) → hypothesis; base-2 logarithm → Mathlib `Real.logb`. Statable and stated, but only inside the README (R01).
- Downstream use: recognition of a finite bipartite relation as a whole incidence relation (README summary), 3 clauses: `Represents`, `Layered` → 1.1; the bound → 1.2; decidability → Mathlib decidable finite quantification (R02).

Overlap check: read TameSzpiro, RateDistortionTheory, GolombRulersAndPlanarGapCertificates, ExpanderGraphsPartII, ChannelCoding, BooleanFunctionAnalysis, and also SymmetricChainDecompositions, EntropyAndSourceCoding and DifferentialPosets; nothing shared (the entropy roadmaps consume Mathlib's `Real.binEntropy` as this one does; DifferentialPosets treats the spectrum of two consecutive levels, not induced subfamilies).

Source independence: 5 passages compared with 2 sources ([AS] §§1–3, [AMW] abstract and §1), none shared beyond the forced phrase on the matching; largest share [H], 6 of 11 locators; contents not compared with [H], whose text could not be read.

Research link: the headline limit refines, for a prescribed ratio of the two parts, the bounds of Axenovich–Sagdeev (2026) on the largest number of edges induced by t vertices in two layers of a hypercube, within the layered-graph and Turán-density questions of Axenovich–Martin–Winter (2024); rests on [AS] and [AMW] as read, and the README's scope section.

## Not verifiable

- [H] (Henriksson, preprint v1): Theorem 1.1 condition (2), §3, Lemma 3.2, Theorem 3.1 and its proof, cited in 1.1, 2.2, 3.1, 3.2, 4.1, 4.3. The record's host is in no licence class the sources service accepts; no other copy was sought.
- [L] (the Lean archive): modules `Cube`, `Families`, `Lower`, cited in 1.2, 2.1, 2.3, 4.2. Same host.
- The description's "Mathlib 4.36.0": the prototypes were checked here at this repository's pins instead (seven `sorry` warnings, as the description says).

## Source issues

- none

## For the human reviewers

- **Scope.** The headline limit is stated only in [H], a single-author preprint of 12 December 2026 on Zenodo that, by the README (line 350), credits an AI model for the main contributions to the proof. No refereed source states it; [AS] (arXiv, 2026) has the unsplit bound.
- **Licence.** The README's Lean declarations may derive from the archive [L] (Zenodo record 25138461), which the README calls a reference implementation; its licence could not be read.
- **Not tested.** [H] has 6 of the 11 locators and could not be read: wording and arrangement were not compared with it.
