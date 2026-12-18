# Review of SchemeKTheoryOperations (pull request #7211 at 30b2650)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 8 changed lines since `f50dae0`. I checked the rewritten §6.9 paragraph on K-representability, its new *Needs:* line and the new supplier contract against UnstableMotivicHomotopyTheory as this pull request adds it, against MotivesAndAlgebraicCycles on main, and against Riou's paper. There are two findings. First, the new supplier closes a supply cycle: UnstableMotivicHomotopyTheory consumes MotivesAndAlgebraicCycles, which consumes §§7.1–7.2 here. Second, UnstableMotivicHomotopyTheory §4.3 supplies only the fixed-rank Grassmannians `Gr(n, ∞)`, not the stable `Gr` in `ℤ×Gr`. There are three small corrections, none blocking, and no format notes. Nothing is left for a human to decide.

## R01 (P1) — §6.9's new supplier, UnstableMotivicHomotopyTheory, consumes MotivesAndAlgebraicCycles, which consumes this roadmap, so the change closes a supply cycle

**Why it matters.** The three roadmaps can no longer be put in any merge order. This roadmap is on main at line 44 of the order. It would now have to come after UnstableMotivicHomotopyTheory. That roadmap must come after MotivesAndAlgebraicCycles (line 102). MotivesAndAlgebraicCycles in turn consumes this roadmap.

**The three edges:**
- **This roadmap → UnstableMotivicHomotopyTheory.** The *Needs:* line of the K-representability paragraph of §6.9 (line 2684) cites UnstableMotivicHomotopyTheory §§1.3, 2.1, 2.3, 4.3. So does the new subsection From UnstableMotivicHomotopyTheory (lines 3261–3263).
- **UnstableMotivicHomotopyTheory → MotivesAndAlgebraicCycles.** Its §1.3 *Needs:* line (lines 665–666 of its README) cites MotivesAndAlgebraicCycles §4.2 and §4.3. Its §§2.1, 2.3 and 4.3 rest on §1.3, and its Layer 5 rests on MotivesAndAlgebraicCycles §§4.1–4.13.
- **MotivesAndAlgebraicCycles → this roadmap.** On main, MotivesAndAlgebraicCycles §2.4 (line 405) needs SchemeKTheoryOperations §§7.1–7.2. Here, §7.1 needs §§6.7–6.9 (line 2889).

**Why the automatic check missed it.** The section graph happens to be acyclic, but supply between roadmaps runs one way. The dependency check reported no problem for this roadmap because UnstableMotivicHomotopyTheory is neither on main nor in the merge order. Checked as a candidate, it is placed after the last line of the order, below this roadmap.

**Two further rules break.** A revision of a roadmap on main consumes only main and the pinned libraries. And when a roadmap on main and an open one both own an object, the open one cites the roadmap on main, not the reverse. Main's §6.9 already constructs `H•(S)` and the infinite Grassmannian as named preliminary targets.

**Smallest repair.** Restore main's wording of the paragraph: §6.9 constructs the pointed A¹-homotopy category and the infinite Grassmannian here, as named preliminary targets. Keep the finite Krull dimension hypothesis the head adds, which matches the Morel–Voevodsky setting. Drop UnstableMotivicHomotopyTheory from the *Needs:* line and remove the From UnstableMotivicHomotopyTheory subsection. UnstableMotivicHomotopyTheory already assigns K-representability to this roadmap in its Scope and ownership. It can then cite §6.9 for the overlap or narrow its own statement.

## R02 (P2) — UnstableMotivicHomotopyTheory §4.3 states only the fixed-rank Grassmannians, so nothing now provides the stable `Gr` in `ℤ×Gr`

**Why it matters.** §6.9's representability `[Sⁿ∧X₊,ℤ×Gr]≅K_n(X)` and Riou's uniqueness are statements about `ℤ×Gr`. After the change, the object they are about is written as if supplied, but no supplier states it.

**What the source and the supplier say.** Riou (Theorem 0.1, p. 2) defines `Gr` as the colimit over both the rank d and the codimension r of the `Gr_{d,r}`. Its transition maps add a trivial line on either side. UnstableMotivicHomotopyTheory §4.3 target 2 gives only `Gr(n, ∞) = colim_m Gr(n, m)` and `BGL_n ≅ Gr(n, ∞)`, for each fixed n. Its README has no rank-stabilisation map, no colimit over n and no `BGL`. Main's §6.9 had the infinite Grassmannian as its own target; the head hands it to a section that does not state it.

**Smallest repair.** Restoring §6.9's own construction, as R01 asks, repairs this too. If UnstableMotivicHomotopyTheory stays a supplier, add three things as targets here:
- the stable `Gr = colim_n Gr(n, ∞)`, along the maps adding a trivial line;
- `ℤ×Gr`;
- its identification with `ℤ × colim_n BGL_n`, compatible with §4.3's isomorphisms.

Then cite §4.3 only for the fixed-rank stages, in the paragraph and in the supplier contract.

## C01 — Two untouched sentences still say that this roadmap constructs the unstable A¹ category

The change contradicts two sentences it leaves alone:
- the Layer 6 Dependencies paragraph (line 2854): "The unstable A¹ category, K-representability and the supported strict-to-perfect comparison are explicit targets here";
- the same claim in Scope and ownership (line 3188).

The Dependencies paragraph also does not name UnstableMotivicHomotopyTheory. If R01 is repaired by restoring §6.9's own construction, both sentences are true again and nothing is needed. Otherwise, say that `H•(S)` comes from UnstableMotivicHomotopyTheory §2.3, and add that roadmap to the Layer 6 Dependencies.

## C02 — The description does not say that §6.9 now holds only over a base of finite Krull dimension

The description says that §6.9 "takes the pointed 𝔸¹-homotopy category and the infinite Grassmannian from UnstableMotivicHomotopyTheory §§2.3 and 4.3 and keeps K-representability as its own target". It leaves out three changes:
- K-representability and Riou's uniqueness, stated on main for every regular Noetherian separated base, are now stated only for one of finite Krull dimension;
- §§1.3 and 2.1 are cited too;
- a supplier contract From UnstableMotivicHomotopyTheory is added.

Right for this head would be: "§6.9 takes `H•(S)` from UnstableMotivicHomotopyTheory §2.3 (with §§1.3 and 2.1 for the comparison with sheaves) and the fixed-rank Grassmannians from its §4.3. It states K-representability and Riou's uniqueness over a regular base of finite Krull dimension, and adds a supplier contract for that roadmap." The sentence changes again with the repair of R01.

## C03 — Untouched text: in §6.9, line 2682, the Riou locator does not cover the comparison of products

"Riou, 3.3 (p. 13)" supports the comparison of the operations with Soulé's (Theorem 3.3.2, p. 14). Riou compares the product with Waldhausen's, in Proposition 3.2.1 (p. 13), not with Soulé's. Cite Proposition 3.2.1 for the product, and say how Waldhausen's product reaches Soulé's: through §6.8's comparison of the matrix tensor pairing with the derived K-product.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.9 `[Sⁿ∧X₊,ℤ×Gr]≅K_n(X)`, S regular Noetherian separated, finite Krull dimension | X=S=Spec k, n=0 and n=1 | n=0: ℤ×π₀Gr(k)=ℤ, K₀(k)=ℤ. n=1: GL(k)/E(k)=k^×=K₁(k) | holds | none |
| same, hypothesis "regular" | the cuspidal curve k[t²,t³] as base | Pic(A[x])≠Pic(A) since A is not seminormal, so K₀ is not 𝔸¹-invariant and representability fails | hypothesis needed and present | none |
| same, finite Krull dimension added | Nagata's infinite-dimensional regular ring | excluded; Riou p.3 conventions and the cited Morel–Voevodsky setting work with finite-dimensional bases | narrowing consistent with supplier and source | keep it (R01) |
| §6.9 `End_H(S)(ℤ×Gr)≅Nat(K₀,K₀)` (Riou Thm 0.2, p.2) | constant τ=1; λ² on rank two | τ=1 lies in Nat but is not pointed, so the unpointed H(S) is right; λ²(2)=[Λ²O²]=1 | matches Riou | none |
| §6.9 "equivalent to pointed Nisnevich sheaves localised" by UnstableMotivicHomotopyTheory §§1.3, 2.1 | pointed vs unpointed | §1.3 target 1 both; §2.1 target 3 unpointed only; pointed follows by localising §1.3's pointed equivalence | acceptable | none |
| §6.9 "the infinite Grassmannian of UnstableMotivicHomotopyTheory §4.3" | colimit over d vs over r | Riou: colim over (d,r)∈ℕ²; §4.3: Gr(n,∞), n fixed; no BGL or stabilisation in that README | not supplied | R02 |
| new contract From UnstableMotivicHomotopyTheory | base hypotheses; §4.3 content | §2.3: Noetherian, finite Krull dim ✓; §4.3: BGL_n≅Gr(n,∞) ✓, "infinite Grassmannians" plural accurate | true as written | none beyond R01 |
| supply direction | roadmap edges and merge-order lines | this (44) → UnstableMotivicHomotopyTheory (not listed; candidate after 508) → MotivesAndAlgebraicCycles (102) → this, via §2.4 line 405 | cycle | R01 |
| Layer 6 Dependencies l.2854, Scope l.3188 | against the head's §6.9 | both say the A¹ category is built here; head takes it from UnstableMotivicHomotopyTheory §2.3 | out of date | C01 |
| Riou locators at §6.9 | Thm 0.2 p.2; §3.3 p.13 | Thm 0.2 on printed p.2 ✓; §3.3 begins p.13, Thm 3.3.2 on p.14 (operations); products in Prop 3.2.1, p.13 | operations ✓, products not covered | C03 |
| seeded §6.7, §6.8 as the changed paragraph uses them | pointed sheaf model; natural K₀ operations | §6.7: model on X_Zar with C_Y; §6.8: τ on K^Y_m for natural τ with τ(0)=0, as Riou Thm 1.1.1 | supply what is used | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.9 (K-representability paragraph) | UnstableMotivicHomotopyTheory §2.3 | yes, at this head | yes: `H•(S)` over Noetherian S of finite Krull dimension | edge closes the cycle of R01 |
| §6.9 | UnstableMotivicHomotopyTheory §1.3 | yes | yes: sheafification Quillen equivalences, pointed and unpointed | its *Needs:* cites MotivesAndAlgebraicCycles §§4.2–4.3 |
| §6.9 | UnstableMotivicHomotopyTheory §2.1 | yes | yes for `H(S)`; the 𝔸¹-local sheaf comparison is stated unpointed | pointed case follows from §1.3 |
| §6.9 | UnstableMotivicHomotopyTheory §4.3 | yes | no: only `Gr(n, ∞)` of fixed rank | R02 |
| §6.9 (Moore comparison, line 2667) | GeneralizedCohomology G2.5 | yes, on main, unchanged at this head | yes: `Σ∞ ⊣` derived `Ω∞`, derived maps from suspension spectra into Ω-spectrum levels | untouched line; the internal function spectrum itself is consumed in G2.2 |
| §6.9 (line 2667) | StableHomotopyKTheory §§5.7–5.8, 5.18 and 7.1–7.7 | yes, on main; these sections unchanged since the merge base | yes: cones, fibre ≃ Σ⁻¹ cofibre, connective deloopings, `S/m`, `E/m`, Bockstein, UCT | `F(−,E)` on §7.1's triangle gives `fib(n:E→E)≃Σ⁻¹(E/n)`; `Σ∞P_m(n)≃Σ^{m−1}S/n`, so degree m matches; untouched line |
| §6.9 (line 2659) | StableHomotopyKTheory §§7.1–7.7 | yes, on main | yes: Moore spectra, `E/m` and the Bockstein sequence of §7.3 | untouched line |

- Source locators checked: Riou Theorems 0.1 and 0.2 (p. 2), §1.1 conventions (p. 3), Proposition 3.2.1 (p. 13), §3.3 with Theorem 3.3.2 (pp. 13–14); Riou lines 52–76, 118–120, 499–551 of the arXiv v2 text.
- Cross-roadmap citations resolved: UnstableMotivicHomotopyTheory §§1.3, 2.1, 2.3, 4.3 and its Scope, Downstream consumers and supplier contracts at this head. MotivesAndAlgebraicCycles §2.4 and §§4.1–4.3 on main. MotivicHomotopyAndCobordismDictionary at the head of its open pull request (its §6.9 citations at lines 780 and 1894).
- Record comparison with the merge base: no layer or section id removed or renumbered. One heading was added. The paragraph's own construction of `H•(S)` and the infinite Grassmannian was replaced by citations (R01, R02).
- The two other open pull requests changing this folder touch none of lines 2682, 2684 and 3261–3264. One only edits link texts elsewhere; the other changes no line of the README.
- Automatic checks: all passed. The dependency check printed `depcheck: 43 roadmaps, 149 edges, 0 problem(s)` and does not see UnstableMotivicHomotopyTheory, so it misses R01. The candidate check of that roadmap places it after the last line of the order.
- Elaboration of `Suggested.lean`: three `sorry` warnings (lines 74, 92, 110), no error. The file is unchanged; its docstring mentions neither the A¹ category nor representability.
- Seeded targets other than §§6.7–6.8 lie in untouched, unaffected text and were not re-read. The downstream-use check belongs to a full review and was not run.
- Overlap check: I read the scope of KTheoryFiniteLocalFields, GeneralAlgebraicKTheory and KTheoryLowDegrees; they share nothing with the changed text. Three roadmaps state `H•(S)` and the stable Grassmannian: MotivicHomotopyAndCobordismDictionary (open, §§3.2 and 4.3, citing §6.9 here as narrower), UnstableMotivicHomotopyTheory (this pull request) and §6.9 here (main), which R01 keeps as the owner on main.

Source independence: changed passages only: 3 passages (the rewritten setting sentence, the "In symbols" sentence and the new contract paragraph) compared with 1 source (Riou, pp. 2, 13–14), none shared; largest share of locators Weibel, about 209 of 780 bracketed locators; contents not compared (no layer added, removed or reordered).

Research link: §6.9's Morel–Voevodsky representability and Riou's uniqueness (Riou 2010, Theorems 0.1–0.2) are how the λ- and Adams operations of Soulé (1985) and Gillet–Soulé (1999), built in §§6.7–6.8, extend uniquely to all higher K-groups. This rests on the README's §§6.8–6.9 and on Riou's introduction.

Scope: mainstream mathematics — the change adds no target or source. §6.9 rests on Riou, Journal of Topology (DOI 10.1112/jtopol/jtq005, read on the arXiv page). The roadmap's headlines rest on van der Kallen, Inventiones Mathematicae 60 (1980), which I verified on the Göttingen scan's header.

## Not verifiable

- TT90, 2.1.2(d), p. 284, cited in §6.9: the README links only a third party's copy, and the Birkhäuser volume has no open copy; I did not read it.
- Morel–Voevodsky's representability theorem (their §4, Theorem 3.13): I read it only as Riou's Theorem 0.1 quotes it. The README gives no locator of its own for it.

## Source issues

- none

## For the human reviewers

- none
