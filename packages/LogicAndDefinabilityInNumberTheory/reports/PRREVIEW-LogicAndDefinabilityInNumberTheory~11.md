# Review of LogicAndDefinabilityInNumberTheory (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `7d85c93`. The new §0.5 (homotopy of interpretations and bi-interpretability) and its References entry were checked against Aschenbrenner–Khélif–Naziazeno–Scanlon §2.3, p. 10, the pinned libraries, the consumer LogicAndDefinabilityInNumberTheoryPartII, the dependency check and the elaboration; the folder is accepted with no finding. The definitions agree with the source, statements (a)–(d) and the three Checks are true as computed, and (b), which is stronger than the source's Lemma 2.1, is proved by the route given. There is one small correction (the title and the description give different numbers of closed gaps) and one format note; neither blocks. Nothing new is left for a human beyond the four declared supplier gaps already on record.

## C01 — The title says 49 gaps are closed and the description says 48

A reader cannot tell how many gap declarations the pull request closes. The title reads "Close 49 declared supplier gaps of the analytic, explicit and Diophantine number theory roadmaps"; the description's first paragraph says "This pull request closes 48 of them", and its second bullet "48 gap declarations become ordinary citations: 32 of the new sections, and 16 of sections that `main` already had". I did not recount the declarations across the 27 consumers, so I cannot say which number is right; make the two agree.

## N01 — The scope section and the Mathlib contract list this roadmap's interpretation targets without §0.5

"This roadmap owns definable quotient presentations and their semantic translation" (Scope and ownership, line 1862) and "Interpretations and their quotient invariance (§§0.1–0.2) … are targets here" (From Mathlib, line 1887) could each add homotopy of interpretations and bi-interpretability (§0.5), so that a reader looking for the owner finds it in both places. Carried over from the previous review; the folder's text is unchanged since.

## Verified sound

| Statement | Instances tried | Left side / constructed value | Right side / required value | Result; change |
| --- | --- | --- | --- | --- |
| §0.5 homotopy and its "equivalently" | f = pairs on ℤ², g = id_ℤ; f = conjugation on ℂ, g = id_ℂ | pullbacks {((a,b),x) : x = a−b}; {(z, z̄)} | `akns` lines 444–450: pullback [f=f′] definable ⇔ definable isomorphism α of copies with f′∘α = f | Agrees with source; none |
| §0.5 parametric bi-interpretation | pair (f,g) of Check 3 | composite A-in-A ≃ id_A and B-in-B ≃ id_B | `akns` lines 462–465: g∘f ≃ id_A and f∘g ≃ id_B; parameters allowed there by default | Agrees; none |
| (a) equivalence relation | f = g; B a one-point structure; three interpretations f, g, k | f = g: pullback is E_f; one point: D_f × D_g; transitivity: ∃y∈D_g (R(x,y) ∧ R′(y,z)) | E_f definable by §0.1; product of definable sets; witness y exists since π_g is onto | True; `akns` p. 10 states it |
| (b) compatibility with composition | h = pair interpretation of ℤ in ℤ (not injective), h′ = id_ℤ, f ≃ f′ arbitrary | (x̄,ȳ) related ⇔ ∃z̄ ∈ D_f^k′ : ψ(z_i,y_i) for all i ∧ θ^f(x̄,z̄) | π_h(π_f x̄) = π_h′(π_f′ ȳ); z̄ exists because π_f is onto; θ^f correct by §0.2 | True without injectivity, which `akns` Lemma 2.1(2) assumes only for its one-line proof |
| (c) units and associativity | id_B after f; f after id_A; three composable interpretations | domains D_f in both unit cases; tuples in A^(m(kl)) and A^((mk)l) | pullbacks E_f, E_f and the composite kernel after rebracketing coordinates | True |
| (d) bi-interpretability is an equivalence | (f,g) = ℕ–ℤ pair; (f′,g′) = (pairs, id_ℤ) | g∘g′∘f′∘f ≃ g∘id_B∘f ≃ g∘f | ≃ id_A by (b), (c), (a); C side symmetric; nonemptiness is §0.1's hypothesis | True |
| Check 1 (ℤ on pairs) | (3,5) and (0,2) | 3+2 = 5+0, one class; both ↦ −2 | relation x = a−b quantifier-free | True |
| Check 2 (conjugation on ℂ) | graph Γ = {(z, z̄)}; vertical line z = a | Γ ∩ {z = a} = {(a, ā)}, one point; P(z, z̄) ≡ 0 forces P = 0, so Γ dense | a dense constructible subset of ℂ² contains a nonempty open set, which meets a general vertical line in infinitely many points | True: Γ is not definable |
| Check 3 (ℕ and ℤ) | 5 ∈ ℕ; pairs (7,2) and (2,7) | ℤ-in-ℤ: domain S×S, (7,2) ↦ 5; ℕ-in-ℕ: domain {a ≥ b}, (2,7) excluded | x = a−b and a = x+b quantifier-free; S = ℕ by `Nat.sum_four_squares` | True |

- Source locators checked against the text: 1, the only one the change adds: `akns` §2.3, p. 10 (lines 444–470; the running head at line 434 prints page 10); §2.2, p. 9 (lines 397–407, composition) read for context. No target of the seeded sample lies in §0.5; §0.2, which §0.5 composes with, is untouched and cites a text that is not readable (below).
- Library declarations opened at the pin: `Set.Definable` (Mathlib/ModelTheory/Definability.lean), `FirstOrder.Language.Formula` (Mathlib/ModelTheory/Syntax.lean), `Nat.sum_four_squares` (Mathlib/NumberTheory/SumFourSquares.lean). A search of the pinned Mathlib and Tau Ceti for bi-interpretation finds nothing, and Mathlib/ModelTheory has "interpretation" only of symbols, so nothing duplicates §0.5.
- Cross-roadmap citations: §0.5 cites only §§0.1–0.2 and Mathlib. LogicAndDefinabilityInNumberTheoryPartII at this head cites §0.5 (its §7.5 and §8.1 *Needs:* lines and its supplier contract, which asks for definable homotopy, parametric bi-interpretability and closure under composition: the definitions, (b) and (d) supply all three); on `main` the same places carry `gap:biinterpretation-homotopy`.
- The record: 26 insertions, 0 deletions; the eight layers keep ids and titles; §0.5 is a new id at the end of Layer 0. Every file the pull request changes lies in a folder named as its own.
- Previous review: no finding. Its small correction (the description said each supplier gains a line naming its consumer) is repaired in the description, which now reads "in some suppliers, lines naming the roadmaps that consume the new units". Its format note is not taken up and stands as N01.
- Automatic checks: all passed. Dependency check, my run: `depcheck: 48 roadmaps, 185 edges, 0 problem(s)`; no UPWARD or CYCLE line. The four declared gap contracts are unchanged.
- Elaboration of `TauCetiRoadmap/LogicAndDefinabilityInNumberTheory/Suggested.lean` with `lake env lean`: exit 0, eleven `sorry` warnings and nothing else. The file is unchanged since the merge base, so the headline list and signatures stand; §0.5 is a supporting unit, not a headline.
- Pull request text against this head: the table row "LogicAndDefinabilityInNumberTheory | §0.5", "Each is a new unit at the end of its layer, with an identifier the README did not use", "No existing statement of a supplier is moved or renumbered" and "Every cited roadmap is on `main`" all hold for this folder; C01 is the one inconsistency.

Downstream use: Part II §7.5, an infinite finitely generated field K and its ring R are bi-interpretable, 5 clauses: interpretation of K in R → §0.3 on §0.1; R in K → §0.1; the two composites → §0.2; each composite homotopic to the identity → §0.5 definition; chaining with further bi-interpretations → §0.5(d).

Overlap check: read SaturationAndQuantifierElimination, LogicAndDefinabilityInNumberTheoryPartII, AxKochenErshov and ShimuraVarieties. Homotopy of interpretations and bi-interpretability are owned here (§0.5) and cited by Part II; on `main` no other README mentions bi-interpretation; SaturationAndQuantifierElimination names this roadmap as owner of interpretations. Nothing shared.

Source independence: changed passages only; 7 passages (the homotopy definition, the bi-interpretation paragraph, (a)–(d) as a group, the proof route, three Checks) compared with 1 source, `akns` lines 397–407 and 444–470: none shared, longest common run 7 words in a statement the mathematics forces; largest share `cluckers_loeser_2008`, 19 of 93 citation lines; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 lead to Ax–Kochen transfer and Cluckers–Loeser motivic integration (2005, 2008); Layer 4 to Koenigsmann (2016) and Colliot-Thélène–Van Geel (2014); Layers 6–7 to Pila–Wilkie (2006), Pila (2009), Tsimerman (2018). §0.5 is the bi-interpretation notion of Aschenbrenner–Khélif–Naziazeno–Scanlon (2020) that Part II uses. Rests on the README and `akns` §2.3.

## Not verifiable

- Hodges, *Model Theory*, §5.3 (recorded as uncertified), the locator of the sampled §§0.2–0.3 and of the composition that §0.5 uses: text not readable; the cited statements are untouched.
- The published IMRN pagination of AKNS: not read; the README says it cites arXiv v1, which was read.

Automatic checks set aside as false positives: the citation lookup's lead that the name `Diophantine.mrdp` of §4.15 occurs nowhere; `Suggested.lean` declares `mrdp` inside `namespace Diophantine`, and the file elaborates.

## Source issues

- **Misprint** in `akns` at §2.1, p. 8: the source writes the product of two definable quotients with the first set and relation in both factors and takes the second pair of elements in the first set; it should be (S/E)×(S′/E′) with a′, b′ ∈ S′; affects nothing.

## For the human reviewers

- Conditional acceptance: as before, it rests on four declared gaps not yet stated by their suppliers (NeronModelsAndSemistableAbelianVarieties §4.6, ShimuraVarieties §§3.5a and 3.5d, AbelianSchemesAndArithmeticModuliPartII B2.6); this pull request does not change them.
- Sources: the README's References now cite AKNS, which this roadmap's board manifest does not record; LogicAndDefinabilityInNumberTheoryPartII's manifest records it as `akns` (arXiv v1, open repository).
