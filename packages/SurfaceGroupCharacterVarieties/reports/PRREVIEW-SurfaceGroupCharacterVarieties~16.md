# Review of SurfaceGroupCharacterVarieties (pull request #4867 at 0274a6a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `a0d9a08`. The folder is the same as at the head the previous review read; I checked again the replacement of the declared gap on complete reducibility by a citation of ArithmeticGaloisRepresentations §1.17 (which this pull request adds) against that section as it is at this head, against the Bate–Martin–Röhrle locator and against the route the contract keeps, and the mathematics is correct. Accepted, with two small corrections and no format notes, both carried over unrepaired from the previous review and neither blocking: gap:borel-tits stays on §6.4's `*Needs:*` line although only a route to the supplier's §1.17 uses it, and the scope list omits §1.17. Nothing is left for a human to decide.

## C01 — gap:borel-tits now serves only a route to ArithmeticGaloisRepresentations §1.17, yet §6.4 still lists it as a need

An implementer of §6.4 who cites §1.17, as the proof sketch now does, is shown waiting on a Borel–Tits contract with ReductiveGroups, and ReductiveGroups is told of a need this roadmap no longer has. After the change gap:borel-tits appears in the remark closing §6.4's proof sketch (line 1372), on §6.4's `*Needs:*` line (line 1404), in Layer 6's Dependencies (line 1513), in the contract itself (lines 2304–2306) and in the route sentence of the §1.17 contract (lines 2340–2342). Each concerns a proof of the supplier's statement, not a step of §6.4. ArithmeticGaloisRepresentations §1.17 does not take that route: it says its statement rests on Bate–Martin–Röhrle §2.4 and is not derived there, and its `*Needs:*` line names only §1.11 and ReductiveGroups Layers 5–6 (`TauCetiRoadmap/ArithmeticGaloisRepresentations/README.md`, lines 1067–1073).

The smallest change would drop gap:borel-tits from §6.4's `*Needs:*` line and from Layer 6's Dependencies, keeping the two route sentences as a remark on how §1.17 can be proved. Alternatively, if the contract stays, it could say that it serves that route to ArithmeticGaloisRepresentations §1.17 and that §6.4 does not depend on it.

## C02 — The scope list of what this roadmap leaves to ArithmeticGaloisRepresentations does not name §1.17

A reader who looks up in Scope and ownership where the converse direction of §6.4 comes from finds only §1.11 and §1.7. The bullet at lines 1962–1967 names §1.11's two paragraphs and §1.7, while the change has added §1.17 as a supplier section (lines 1372, 1404, 1512 and 2338). One clause would do, for instance: "that a `G`-completely reducible closed subgroup has reductive identity component: ArithmeticGaloisRepresentations §1.17, **Reductive identity components**".

## Previous findings

The previous AI review of this folder, at an earlier head of this pull request, had no finding. Its two small corrections are C01 and C02 above; the folder has not changed since, so neither is repaired: line 1404 still reads "ArithmeticGaloisRepresentations §1.17; gap:borel-tits", and the scope bullet at lines 1962–1967 still names only §1.11 and §1.7.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §6.4 converse via §1.17: `G`-cr closed `Z` has reductive `Z⁰` (lines 1371–1372) | `Z = SL₂`; `N(T) ⊂ SL₂`; `Q₈ ⊂ SL₂(ℂ)`; `B ⊂ SL₂` | First three `G`-cr with `Z⁰ = SL₂, T, 1`, `R_u = 1`. `B` not `G`-cr (no Levi of `B` contains it), `R_u(B) = U ≠ 1`. | holds | none |
| Contract statement against ArithmeticGaloisRepresentations §1.17 at this head (lines 2338–2340) | hypotheses side by side | Contract: `G` connected reductive, `k` algebraically closed, `H` closed `G`-cr. Supplier lines 1067–1070: the same, any characteristic. §6.4 uses characteristic 0. | supplier at least as general | none |
| Contract route: Borel–Tits, a Levi `L ⊇ H`, `L ∩ R_u(P) = 1` | `G = GL₂`, `U` upper unitriangular; `U = 1` | `N_G(U)` = upper triangular = `P`, `R_u(P) = U`, `L` diagonal, `L ∩ U = 1`. `U = 1`: `P = L = G`. | holds | none |
| Converse direction is not claimed in characteristic `p` | upper unitriangular subgroup of `GL₂(𝔽_p)` in `GL₂` | `H⁰ = 1` reductive; `H` fixes one line, lies in a Borel, in no torus: not `G`-cr. §6.4 works over characteristic 0 only. | consistent with supplier's Check | none |
| Locator BateMartinRohrle2005 §2.4, p. 6, "attributed there to Serre" | text at its locator | BateMartinRohrle2005 lines 261–264: §2.4 states that a `G`-cr `H` has reductive `H⁰`, citing [37, Property 4] (Serre). | matches | none |
| Heading and bold label of the cited §1.17 | this head; `main` | Heading 1.17 with label **Reductive identity components** at this head (line 1065–1067); not on `main`, added by this pull request. | resolves | none |
| §6.4 `*Needs:*` (line 1404) and Layer 6 Dependencies (lines 1511–1513) | each item against the proof sketch | §1.17 in both. gap:borel-tits in both, used only by a route to §1.17, which §1.17 itself does not take. | one item stale | C01 |
| Scope and ownership, bullet on ArithmeticGaloisRepresentations (lines 1962–1967) | sections named against sections cited | Named: §1.11 (two paragraphs), §1.7. Cited after the change: §1.17 as well. | omission | C02 |
| §6.7 headline `isReductiveRep_tfae`, whose (c) ⇔ (d) rests on §6.4 | `ρ: ℤ → SL₂(ℝ)`, `ρ(1) = [[1,1],[0,1]]`; `ρ(1) = [[0,−1],[1,0]]` | First: closure `≅ 𝔾_a`, unipotent, not `G`-cr, orbit closure contains `1`: all fail. Second: order 4, finite, orbit closed: all hold. | consistent | none |

- Source locators checked against the text: 1 in the changed passages (BateMartinRohrle2005 §2.4 with the Serre attribution; the printed page 6 as the previous review read it). The seeded sample (§§1.1, 2.1, 2.4, 2.5, 3.5, 4.1, 4.3, 5.1, 5.2, 6.1, 6.5, 7.1–7.4) falls outside the changed and affected text; none of those passages cites §6.4's converse or the altered contract.
- Cross-roadmap citations resolved: ArithmeticGaloisRepresentations §1.17 at this head (statement, `*Needs:*`, Checks, and its consumer note naming §6.4 of this roadmap); §§1.7 and 1.11 are unchanged citations.
- Record: 7 layers at the merge base and at this head; no heading or item removed or retitled. `Suggested.lean` is unchanged since the merge base.
- Automatic checks: all passed; the one note, on the bare `import Mathlib`, is about form. The dependency check, rerun, gives `depcheck: 36 roadmaps, 167 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 warnings, all ``declaration uses `sorry` ``, and no error.
- Other open pull requests that change this roadmap: the trace-identity revision and the pin bump merge cleanly with this one; the layer-division revision conflicts only in three other folders. No file outside the folders named as this pull request's own is changed.
- The pull request's text against this head: the description lists §§1.15–1.17 among the new units of ArithmeticGaloisRepresentations, §1.17 among the statements resting on a cited source, and "README files only (31); no Lean file changes"; nothing in it is contradicted for this folder, and ArithmeticGaloisRepresentations was already a supplier. The design plan on the board still lists the slug `gcr-reductive-identity-component`, which the README no longer declares; the two remaining gaps (`borel-tits`, `adjoint-kernel`) are stated in the README with their suppliers as before.

Overlap check: read MappingClassGroupsAndCanonicalRepresentations, TeichmullerGeometry and LieGroupsPartII on `main`; nothing shared with the change. The owner of "a `G`-completely reducible closed subgroup has reductive identity component" is ArithmeticGaloisRepresentations §1.17, cited here.

Source independence: changed passages only; 3 passages compared (the closing sentence of §6.4's proof sketch, the statement and the route of the §1.17 contract) with 1 source (BateMartinRohrle2005 §2.4), none shared beyond a statement of a dozen words that the mathematics forces; largest share BCGGO2024 and Sikora2012, 14 of 83 source mentions each as counted in the previous review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 characterises reductive surface-group representations (closed orbits, `G`-complete reducibility, reductive Zariski closure), the basis of the character varieties in Bradlow–Collier–García-Prada–Gothen–Oliveira 2021; it rests on Richardson 1988, Bate–Martin–Röhrle 2005 and Sikora 2009. Layers 1–3 and 7 give the mapping class action studied by Landesman–Litt 2022. Rests on the README and its sources.

## Not verifiable

- RichardsonSlodowy1990 (waived) and Richardson1988 (uncertified) are cited in §§6.5–6.7 by locator alone; the change touches neither citation.

## Source issues

- none

## For the human reviewers

- none
