# Review of SurfaceGroupCharacterVarieties (pull request #4867 at ad68709)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `a0d9a08`. The change replaces the declared gap on complete reducibility by a citation of ArithmeticGaloisRepresentations §1.17, which this pull request adds; I checked it against that section, the Bate–Martin–Röhrle locator and the route the contract keeps, and the mathematics is correct. Accepted, with two small corrections and no format notes: gap:borel-tits now serves only a proof route for the supplier's §1.17 yet stays on §6.4's `*Needs:*` line, and the scope list omits §1.17. Nothing is left for a human to decide.

## C01 — gap:borel-tits now serves only a route to ArithmeticGaloisRepresentations §1.17, yet §6.4 still lists it as a need

An implementer of §6.4 who cites §1.17, as the proof sketch now does, is shown waiting on a Borel–Tits contract with ReductiveGroups, and ReductiveGroups is told of a need this roadmap no longer has. After the change gap:borel-tits appears only in the remark closing §6.4's proof sketch (line 1372), §6.4's `*Needs:*` line (line 1404), Layer 6's Dependencies (line 1513), the contract itself (lines 2304–2306) and the route sentence of the §1.17 contract (lines 2340–2342). Each of these concerns the proof of the supplier's statement, not a step of §6.4. ArithmeticGaloisRepresentations §1.17 does not take that route either: it rests on Bate–Martin–Röhrle §2.4, and its `*Needs:*` line names only §1.11 and ReductiveGroups Layers 5–6 (`TauCetiRoadmap/ArithmeticGaloisRepresentations/README.md`, line 1066). The route itself is sound, and it is the argument in Sikora2012's proof of Proposition 8.

The smallest change would drop gap:borel-tits from §6.4's `*Needs:*` line and from Layer 6's Dependencies, keeping the two route sentences as a remark on how §1.17 can be proved. Alternatively, if the contract stays, it could say that it serves that route of ArithmeticGaloisRepresentations §1.17 and that §6.4 does not depend on it.

## C02 — The scope list of what this roadmap leaves to ArithmeticGaloisRepresentations does not name §1.17

A reader who looks up in Scope and ownership where the converse direction of §6.4 comes from finds only §1.11 and §1.7. The bullet at lines 1962–1967 names §1.11's two paragraphs and §1.7, and the change has added §1.17 as a supplier section (lines 1372, 1404, 1512 and 2338). One clause would do, for instance: "that a `G`-completely reducible closed subgroup has reductive identity component: ArithmeticGaloisRepresentations §1.17, **Reductive identity components**".

## Previous findings

The previous AI review of this folder concerned another pull request, the one adding the `SL₂` trace identities. It had no finding. Its one small correction and one format note addressed that pull request's description, so nothing in them applies to this change, and nothing is carried over.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §6.4 converse via §1.17: `G`-cr closed `Z` has reductive `Z⁰` (lines 1371–1372) | `Z = SL₂`; `N(T)`; binary dihedral of order 8; `B ⊂ SL₂` | First three: `G`-cr, with `Z⁰ = SL₂, T, 1` and `R_u = 1`. `B`: not `G`-cr (its parabolic `B` has torus Levis), and `R_u(B) = U ≠ 1`. | holds | none |
| Contract statement against ArithmeticGaloisRepresentations §1.17 at this head (lines 2338–2340) | hypotheses side by side | Contract: `G` connected reductive, `k` algebraically closed, `H` closed and `G`-cr. Supplier: the same, in any characteristic. §6.4 needs characteristic 0 only. | supplier at least as general | none |
| Contract route: Borel–Tits, a Levi `L ⊇ H`, `L ∩ R_u(P) = 1` | `G = GL₂`, `U = [[1,x],[0,1]]`; `U = 1` | `N_G(U)` = upper triangular = `P`, `R_u(P) = U`, `L` = diagonal, and `L ∩ U = 1`. `U = 1` gives `P = L = G`. | holds | none |
| Locator BateMartinRohrle2005 §2.4, p. 6, "attributed there to Serre" | text at its locator | BateMartinRohrle2005 lines 263–264: closed `G`-cr `H` has reductive `H⁰`, by [37, Property 4], Serre (line 1517). Printed page 6. | matches | none |
| Heading and bold label of the cited §1.17 | this head; four other open heads that revise ArithmeticGaloisRepresentations | **Reductive identity components** sits under heading 1.17 at this head. It is not on `main`, and none of the four other heads has a §1.17. | resolves | none |
| §6.4 `*Needs:*` (line 1404) and Layer 6 Dependencies (lines 1511–1513) | each item against the proof sketch | §1.17 is in both. gap:borel-tits is also in both, but only the route to §1.17 uses it, and §1.17 does not. | one item stale | C01 |
| Scope and ownership, bullet on ArithmeticGaloisRepresentations (lines 1962–1967) | sections named against sections cited | Named: §1.11 (two paragraphs) and §1.7. Cited after the change: §1.17 as well. | omission | C02 |
| §6.7 headline `isReductiveRep_tfae`, (a), (b), (e′), (f); (c) ⇔ (d) rests on §6.4 | `ρ: ℤ → SL₂(ℝ)`, `ρ(1) = [[1,1],[0,1]]`; `ρ(1) = [[0,−1],[1,0]]` | First: `Ad ∘ ρ` nontrivial unipotent, and `1` lies in the orbit closure, so all four fail. Second: `Ad ∘ ρ` has order 2 and the orbit is closed, so all four hold. | consistent | none |

- Source locators checked against the text: 13. BateMartinRohrle2005: §2.4 p. 6 with the Serre attribution, Lemma 2.6, Remark 2.9, Lemma 2.12(i), Proposition 2.13 and Theorem 3.46. Sikora2012: Proposition 8 (including the Borel–Tits step of its proof), Corollaries 9 and 17, Theorem 30. BCGGO2024: §8.1 and Definition 8.1. The seeded sample falls outside the changed and affected text, apart from §6.7, whose locators are among these.
- Cross-roadmap citations resolved: ArithmeticGaloisRepresentations §§1.7, 1.11 (both bold labels) and 1.17 at this head, and its consumer note naming §6.4. ReductiveGroups on `main` has no Borel–Tits statement (Layers 7 and 7a–7f read), so gap:borel-tits does not ask for what is already provided.
- Ownership: no roadmap on `main` other than ArithmeticGaloisRepresentations states that a `G`-completely reducible subgroup has reductive identity component. I searched every README on `main` for complete reducibility together with reductive identity components.
- Record: 7 layers at the merge base and at this head; no heading removed or retitled, and no item removed. `Suggested.lean` is unchanged since the merge base.
- Automatic checks: all passed; the one note, on the bare `import Mathlib`, is about form. The dependency check, rerun, gives `depcheck: 46 roadmaps, 172 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 warnings, all ``declaration uses `sorry` ``, and no error.
- Other open pull requests that change this roadmap: the trace-identity revision and the pin bump merge cleanly with this one, and the layer-division revision conflicts only in two other folders. None touches §6.4 or the ArithmeticGaloisRepresentations contract. No file outside the 31 folders named as this pull request's own is changed.
- The pull request's text against this head: the title; the 24 closed gaps, among them this one; §1.17 among the new units and among the statements resting on a cited source; and "Every cited roadmap is on `main`". Nothing in it is contradicted for this folder, and no supplier is added or dropped: ArithmeticGaloisRepresentations was a supplier already. The design plan on the board still lists `gcr-reductive-identity-component`, which the README no longer declares.

Overlap check: read MappingClassGroupsAndCanonicalRepresentations, TeichmullerGeometry and LieGroupsPartII on `main`, and SurfaceBundlesAndMappingClassGroupsOfSpheres at its open head. None of them owns `G`-complete reducibility, reductive identity components or the Borel–Tits theorem. Nothing shared with the change. The owner of "a `G`-cr closed subgroup has reductive `H⁰`" is ArithmeticGaloisRepresentations §1.17, cited here.

Source independence: changed passages only. I compared 3 passages (the closing sentence of §6.4's proof sketch and the statement and route of the §1.17 contract) with 2 sources (BateMartinRohrle2005 §2.4 and Sikora2012 Proposition 8 with its proof). None is shared beyond the statement of a dozen words that the mathematics forces. The largest shares are BCGGO2024 and Sikora2012, 14 of 83 source mentions each. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 is the characterization of reductive surface-group representations (closed orbits, `G`-complete reducibility, reductive Zariski closure) that underlies the character varieties of BCGGO 2021's Cayley correspondence and higher Teichmüller spaces. It rests on Richardson 1988, Bate–Martin–Röhrle 2005 and Sikora 2012. Layers 1–3 and 7 give the mapping class group action that Landesman–Litt 2022 study. Rests on the README and the sources read.

## Not verifiable

- RichardsonSlodowy1990 (waived) and Richardson1988 (uncertified) are cited in §§6.5–6.7 by locator alone; the change touches neither citation.

## Source issues

- none

## For the human reviewers

- none
