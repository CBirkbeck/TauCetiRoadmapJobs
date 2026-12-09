# Review of HeckeIdealsAndTaylorWilesRelations (pull request #4880 at e0cd262)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HeckeIdealsAndTaylorWilesRelations/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `a7c9b7b`. The change re-points four citations of NoncommutativeAndEquivariantIwasawa §F.6 (the route of 3.13a (c), the two `*Needs:*` lines of Layer 3 and the supplier contract) to §F.6.3; I read §F.6.3 and §F.6.4 at this head, the passage of 3.13a that carries the citation, PadicHodgeTheory §§3.5–3.6 at this head, the dependency direction and the elaboration. §F.6.3 exists at this head and states Berger's theorem, so the citations resolve and no stated result is affected. Accepted with two small corrections, neither blocking; nothing is left for a human to decide.

## C01 — The supplier contract says "the comparison after Berger's theorem" of a section that now holds the theorem, while the composite with the Weil–Deligne functor is in §F.6.4

A reader who follows the contract line for NoncommutativeAndEquivariantIwasawa (line 859) to §F.6.3 finds the embedded differential lattice and the theorem that a de Rham representation is potentially semistable, which is what the route of 3.13a (c) attributes to it (line 191). They do not find a comparison "after" that theorem: at this head the de Rham Weil–Deligne realization, the composite of §F.6.3's theorem with the period-to-Weil–Deligne functor, is defined in §F.6.4 (its last sentence before the locators). The route passes from "abelian Weil–Deligne representation with `N = 0`" to "hence potentially crystalline" (lines 187–189), and the monodromy of that realization is the one of §F.6.4. Before the change the citation of §F.6 covered both.

The contract line would read "§F.6.3: Berger's theorem that a de Rham representation is potentially semistable, used with PadicHodgeTheory §§3.5, 3.6 in the route of 3.13a (c)"; and, if the step from `N = 0` to potential crystallinity is meant to read `N` on that realization, the four citations would be of §§F.6.3–F.6.4.

## C02 — The description does not say that §F.6 is divided into §§F.6.1–F.6.4 and that consumers' citations are re-pointed

The description speaks of "NoncommutativeAndEquivariantIwasawa §F.6" as one section and names no change to this roadmap. At this head §F.6 has four numbered subsections that `main` lacks, and this folder's four citations of §F.6 become §F.6.3. A sentence would do: "§F.6 is divided into §§F.6.1–F.6.4 (the id F.6 stays), and the citations of it in the consuming roadmaps, among them HeckeIdealsAndTaylorWilesRelations 3.13a, name the subsection they use."

## Previous findings

- none: the previous review of this folder read another pull request and had no finding. Its small corrections concern passages (origin and method labels) that are not in this head or on `main`.

## Verified sound

| Statement | Instances tried | This roadmap's side | Other side (source, supplier, library) | Result | Change |
|---|---|---|---|---|---|
| 3.13a (c) route, citation of §F.6.3 (line 191) | de Rham `V` over finite `K/ℚ_l`; `p = 2` | "after Berger's theorem": de Rham implies potentially semistable | §F.6.3 at head: proves `deRham_iff_potentiallySemistable` over every complete discretely valued `K` with perfect residue field, `p = 2` included; finite `K/ℚ_l` is a case | agree | none |
| 3.13a (c) route, `N = 0` step (lines 187–189) | `V = ℚ_p(r)`: `N_p = 0`, crystalline | abelian Weil–Deligne representation with `N = 0`, hence potentially crystalline | §F.6.4: de Rham composite uses `N_p` on `D_pst`; PadicHodgeTheory §3.5: crystalline iff semistable with `N = 0` | true; composite sits in §F.6.4 | C01 |
| 3.13a weights of `ψ_{v,i}` (lines 181–184) | `n = 2`, `a = (1, 0)`; `a = −w₀λ` | `i − 1 + a_{τ,n+1−i}`: `0` at `i = 1`, `2` at `i = 2`; `a_{n+1−i} = −λ_i` | strictly increasing since `a_{n+1−i}` is non-decreasing in `i` | consistent | none |
| `*Needs:*` lines of Layer 3 (lines 239, 279) | the two lines | cite §F.6.3 beside PadicHodgeTheory §§3.5, 3.6 | §F.6.3 heading at head; §§3.5, 3.6 headings unchanged from the merge base | resolve | none |
| Supplier contract (line 859) | — | "§F.6.3: the comparison after Berger's theorem" | §F.6.3 states the theorem; the composite with the Weil–Deligne functor is in §F.6.4 | wording imprecise | C01 |
| Headlines in `Suggested.lean` | file unchanged | 63 lines, no declaration; `sorry` and `set_option` absent | elaboration: no output, exit 0 | consistent | none |

- Cross-roadmap citations of the changed passages resolved at this head: NoncommutativeAndEquivariantIwasawa §§F.6, F.6.3, F.6.4; PadicHodgeTheory §§3.5, 3.6. All present; §§F.6.1–F.6.4 exist at this head only (on `main` §F.6 is undivided), and the pull request is their source.
- Seeded sample: 3.13a is the one target the change falls in; its changed passage carries no source locator, only supplier citations, checked above. 4.2a, 9.9 and 10.1 are untouched and unaffected. The README flags no locator as unverified.
- Record kept: no layer, item or heading removed, renumbered or retitled; four lines rewritten.
- Dependency check: `depcheck: 36 roadmaps, 168 edges, 0 problem(s)`; no UPWARD or CYCLE line. NoncommutativeAndEquivariantIwasawa and PadicHodgeTheory are on `main`.
- Automatic checks: all passed. No file changed outside the folders the pull request declares.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output. The file declares nothing, so there was no `#check` comparison and no one-tactic probe to run.
- The pull request's head has moved since (two commits); they change neither this folder nor NoncommutativeAndEquivariantIwasawa.

Overlap check: read UniformWildKernelBounds, BaseChangeAndGaloisRepresentationsForUnitaryGroups, ReducibilityIdealsAndUltrafilterPatching; nothing shared (the change adds no object; UniformWildKernelBounds cites the same §F.6.3 for the same theorem). The other open pull requests that change this roadmap either merge cleanly with this one or conflict only in other folders.

Source independence: 4 passages compared, changed passages only, with 0 sources (they are supplier citations and carry no source wording), none shared; largest share [FormalProof], a Lean repository, not compared; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 3–4 build big ordinary Hecke algebras and Taylor–Wiles patching data at a reducible residual determinant, 9.9 uses adjoint Selmer vanishing after Newton–Thorne (2023), and 3.13a uses Chenevier's determinants (2014); rests on the README's summary and its sources [NT23], [Che14].

## Not verifiable

- Which Weil–Deligne realization AutomorphicGaloisRepresentationsPartII §AG2.6 uses in its compatibility at `l` was not traced; C01 offers the wider citation for that reason and does not require it.

## Source issues

- none

## For the human reviewers

- none
