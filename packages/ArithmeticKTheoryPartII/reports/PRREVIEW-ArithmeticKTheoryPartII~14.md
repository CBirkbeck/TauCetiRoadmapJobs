# Review of ArithmeticKTheoryPartII (pull request #5277 at a7e3662)

**Verdict:** accepted

**Summary.** An incremental re-review of the 58 lines changed since `5a55bde`, with the pull request's title and description read against this head. The change repairs the previous small correction: §2.4 keeps its statement and names the Tau Ceti declarations that prove it, and `Suggested.lean` no longer restates it; every name on the new line resolves at the pin with the stated meaning. No finding remains, the two deferred findings stand as recorded, and the description agrees with the head. There is one format note, carried over and not blocking; nothing is left for a human to decide.

## N01 — SmoothRepresentationsOfLocalGroups §SR.5.4 is added by two open pull requests

This pull request and #4856 each add a unit numbered §SR.5.4 to SmoothRepresentationsOfLocalGroups: the second to merge renumbers its addition and its citations. This roadmap does not cite that section.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- C01 — repaired: §2.4 now ends "*In Tau Ceti:* `TauCeti.NumberField.IsCMField.conjugateFractionalIdeal`, … `IsCyclotomicExtension.Rat.exists_isSkewCMLine_pair_mul_eq` (level p^(k+1), Φ a `TauCeti.CMType`, and a=1)"; `Suggested.lean` drops the three declarations and its docstring says why.
- N01 — not repaired: this pull request and #4856 still each add a unit §SR.5.4; written again as N01.
- R01 of the earlier report (§8.7 also stated by #5314) — not repaired: deferred (D01).
- C01 of the earlier report (seven general sections) — not repaired: deferred (D02).

The repair introduced no new problem: the three names that left `Suggested.lean` (`conjugateFractionalIdeal`, `IsSkewCMLine`, `exists_cm_lines_with_ideal_product`) no longer occur in the README as names of its own, in §2.4, the Summary or the supplier contracts; the Summary's sentence on the companion file and the module docstring both say that the pinned Tau Ceti proves the CM-line theorem.

## Verified sound

| Statement | Instances | This roadmap's side | Library side at the pin (computed) | Result |
|---|---|---|---|---|
| §2.4 ideal-product theorem against `IsCyclotomicExtension.Rat.exists_isSkewCMLine_pair_mul_eq` | p=3, n=1, K=ℚ(√−3); n=0 | q=p^n odd, n≥1; a≠0 with B₁B₂=(a)L(bar L)⁻¹ | `p ≠ 2`, level `p^(k+1)` (k=0 gives n=1; n=0 excluded on both sides), `B₁*B₂ = L*(conj L)⁻¹`, i.e. a=1 | library implies README; parenthesis on the line is exact |
| "Φ a set with exactly one embedding from each conjugate pair" against `TauCeti.CMType` | ℚ(i): Φ={id}, Φ=∅, Φ={id, conj} | {id} admitted; ∅ and both excluded | `star φ ∈ Φ ↔ φ ∉ Φ`: {id}: false↔false holds; ∅: false↔true fails; both: true↔false fails | same class of Φ |
| Skew CM line (five conditions in prose) against the structure `IsSkewCMLine` | δ=0; B=0; B=ℤ[i], δ=i/2 | B≠0, δ≠0, bar δ=−δ, (δ)B bar B=𝔡⁻¹, type | three fields; δ=0 or B=0 gives 0≠𝔡⁻¹, so `ne_zero`, `scalar_ne_zero` are theorems; (i/2)·1·1=(1/2)=𝔡⁻¹ | same predicate; the line's parenthesis is right |
| Law "B to aB changes δ to δ/(a bar a)" against `IsSkewCMLine.spanSingleton_mul` | B=ℤ[i], δ=i/2, a=2 | README Check: 2B with i/8, (i/8)(2)(2)=(i/2) | conclusion `IsSkewCMLine Φ ((a)*B) (δ/(a*conj a))`: (i/2)/4=i/8 | agree |
| Laws of conjugation against `conjugateFractionalIdeal`, `…_conjugateFractionalIdeal`, `…_spanSingleton` | (2+i) in ℚ(i); (1/2) | involution; products, 1, inverses kept; (a)↦(bar a): (2+i)↦(2−i) | a `≃+*` (so products, 1, inverses); twice = B; `(a) ↦ (complexConj K a)`; (1/2)↦(1/2) | agree |

The rows for all other statements stand as in the previous review, of `5a55bde`: the three remaining theorems of `Suggested.lean` and every other section of the README are unchanged.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.4 (the one changed section) | no other roadmap: its needs line names §2.1, §2.3 and three Mathlib declarations | — | — | the new line names library declarations only |

- The change: `README.md` 10 lines (the Summary's sentence on the companion file; three passages of §2.4 where a name of the roadmap's own becomes prose; the new *In Tau Ceti* line), `Suggested.lean` 48 lines (three declarations removed, docstring adjusted). No heading, layer, id or supplier changes.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`) and elaborated with `#check` in a probe importing `TauCeti.NumberTheory.NumberField.Cyclotomic.SkewCMLine`: all eight names of the new line and `TauCeti.CMType` resolve under exactly the written names (`CMField/FractionalIdeal.lean`, `CMField/SkewCMLine.lean`, `Cyclotomic/SkewCMLine.lean`, `CMType/Basic.lean`); the pair theorem sits in the root namespace, as written.
- Source locators: none added or changed; the seeded sample falls in no changed passage (§2.4's locators into FGV are untouched text).
- Cross-roadmap citations: none added or changed; the citation search finds none unresolved.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 142 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticKTheoryPartII/Suggested.lean` gives three `sorry` warnings (lines 62, 97, 120) and nothing else; 4 declarations (three theorems and `pHilbertClassField`, which has a real body), no binder lost.
- The pull request's text against this head: the title and the paragraphs on this roadmap were compared with the folder's change against the base. Twelve gap tokens at the merge base, none at the head: ten stated here (§§0.6, 0.7, 4.6, 4.7, 5.5, 7.8, 7.9, 7.10, 8.7, 8.8, the ten added unit headings), one a citation of SchemeKTheoryOperations §6.14, one of IntegralIwasawaTheory §12.7, as described. Three new supplier headings (CohomologyOfGroups, SelmerIwasawaCohomology, InverseGaloisAndArithmeticFundamentalGroups), each named as a new supplier. Three Lean declarations removed, each named with the reason and the library theorem. 24 README files and seven Lean files, as stated. No sentence is contradicted and no change of this folder is left unstated. The description as quoted is cut inside its paragraph on the Artin formula; what follows was not read.
- Overlaps: #5417 changes this folder and merges cleanly with this head; no id cited here is dropped by an open pull request, and none this pull request drops is cited elsewhere.

Overlap check: read ArithmeticKTheory, KTheoryFiniteLocalFields, StableHomotopyKTheory (on main; the third list is empty); nothing shared with them. The Bockstein–Künneth theorem of §8.7 is shared with AlgebraicTopology §5.9 of #5314 (D01, on the record).

Source independence: changed passages only; 4 passages compared (the three reworded sentences of §2.4 and the module docstring) with 1 source (FGV, Definitions 4.3–4.4 and Proposition 4.7): the rewording replaces identifiers by prose and adds no wording from the source, none shared; largest share FGV, 99 of 105 locators, as before; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the headline theorems are the main results of Feng–Galatius–Venkatesh, The Galois action on symplectic K-theory (2022), Theorems 7.8, 7.10 and 8.1, resting on Borel (1974), Mirzaii–van der Kallen (2002) and the Mazur–Wiles Bernoulli criterion cited from IntegralIwasawaTheory §12.7; from the README Summary and FGV §1.1.

## Not verifiable

- charney1987, Corollary 4.5 (§8.4): recorded as uncertified; untouched by this change.
- Quillen's letter to Milnor (1976), on which FGV §7.7 rests for the surjectivity of §7.10: not among the recorded sources and not read; untouched by this change.
- The part of the pull request's description after the cut of the quoted text: outside this check.

## Source issues

- **Error** in FGV at Theorem 6.6(i), equation (6.3), p. 36: the source says the image of the translating line X under its arithmetic Artin map (2.11) is the class of the sum over Φ of w_(στ)⁻¹σw_τ; it should be the inverse class, since for ℚ(√−23), identity type and σ restricting to Frobenius at 𝔭 over 2, the conjugate of ℂ/O is ℂ/𝔭⁻¹; affects a stated result.
- **Error** in FGV at §7.3, the formula after (7.19), p. 42: the source says the cocycle α(σ,x) is the class of σ⊗x; it should be minus that class once (6.3) carries its inverse, by the source's own relation (7.17); affects the proof.
- **Gap** in FGV at Theorem 8.1 and its proof, p. 48: the source allows p = max n_j and says p ≥ n_i makes ch_(n_i) p-integral; it should require p > max n_j, since ch_p of a line bundle is c₁^p/p!; affects a stated result.

## For the human reviewers

- none
