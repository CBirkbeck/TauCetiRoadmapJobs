# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3533 at 73cfb5f)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `0773b4c`, with a first reading of the pull request's title and description against this head. Accepted with no findings: the two small corrections of the previous review are repaired, the repairs introduce nothing new, and every sentence of the description that concerns this folder agrees with the head. There is one small correction, on the description (it does not say that three layers and sixteen sections of this roadmap are retitled), and no format note; the scope of the family's main source is left to the human reviewers, as before.

## C01 — The description gives the roadmap's new title but not the new titles of its Layers 3, 4 and 5 and of sixteen sections

A reader who looks for "Layer 3: Cocycles with local conditions" or "4.4 The count of trivialised cocycles", as `main` has them, is not told that they now stand under other headings; for the other roadmaps the description says it ("Layer 3 is retitled …, and the sections 3.1, 4.3, 4.4, 4.7, 6.1 and 6.2 are retitled under their numbers", of SelmerBoundsForAnticyclotomicTwists). In the bullet for this roadmap under "Selmer groups of cohomology classes in five roadmaps" only this is said: "The title is now "Roadmap: idelic reciprocity, Selmer groups at split primes and cyclotomic class groups"; the folder name does not change." At this head Layers 3, 4 and 5 read "Selmer groups with local conditions", "Selmer groups at split primes" and "Local duality for the Bloch–Kato condition modulo `ℓ^m`", and the headings of 3.1–3.3, 4.1, 4.4–4.6, 5.1, 5.2, 10.1, 10.4, 10.6, 10.7 and 11.1–11.3 differ from those of `main`; every number is kept.

A sentence added to that bullet would do: "Layers 3, 4 and 5 are retitled ("Selmer groups with local conditions", "Selmer groups at split primes", "Local duality for the Bloch–Kato condition modulo `ℓ^m`"), and the sections 3.1–3.3, 4.1, 4.4–4.6, 5.1, 5.2, 10.1, 10.4, 10.6, 10.7 and 11.1–11.3 are retitled under their numbers."

## Previous findings

- The previous review, of `0773b4c`, had no finding (no R01).
- Its C01 — repaired: the method paragraph of 4.5 reads "in (b1), (b2) the level `q` is large" and "(d) puts (b1), (b2) and (c) together" (lines 1034, 1039), that of 4.6 "By its form of 4.5 (b1), (b2)" (line 1174).
- Its C02 — repaired: 5.1 (f) now ends "a check of the definition, as an `O`-module of length `0` is `0`" (line 1293).
- Its question (the order against the two other open pull requests that change this README) is answered by the description: the pull request on PadicPeriodRings merges first and this one is brought up to date on it; with the one that divides layers into sections neither order is required.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.1 (f), with its new clause: dual defect `0` iff `H¹_f(K, L)^{⊥𝒬} = H¹_f(K, L)` | quotient `0`; quotient `O/p`, `O = ℤ_p`; quotient `O/p ⊕ O/p²` | lengths `0`, `1`, `3`; equality of the two groups holds, fails, fails; 5.1 (3) defines `δ_𝒬(L)` as `len_O` of that quotient | holds by definition, and now says so | none |
| Method paragraph of 4.5, pointers "(b1), (b2)" | statements of 4.5 at lines 1125–1132 | (b1): level `q` and split places exist; (b2): image of `w ↦ (w(φ_i))` is the annihilator of the image of `x ↦ (x(γ_i))`; paragraph describes both | pointers resolve | none |
| Method paragraph of 4.5, "(d) puts (b1), (b2) and (c) together" | `K = ℚ(ζ_15)⁺`, `M = 𝔽_2`, `S = ∅`, as in the previous review | 4.5 (d) on classes: `1·2·2⁴ = 16·2`; statements (b1), (b2), (c), (d) and 11.1 (e) untouched by the diff, only the letters in the paragraph changed | agrees | none |
| Method paragraph of 4.6, "its form of 4.5 (b1), (b2)" | `M[ℓ]` of order `ℓ` | linear forms on `M[ℓ]` from relations: the cocycle form of (b2) at the places (b1) supplies; proof route of 4.6 cites (b2) at lines 1170, 1196, 1197 | consistent | none |
| Description: "4.5 (b) is now (b1) … and (b2)" | every "4.5 (b" in the family's READMEs | this README: (b1)/(b2) only (lines 1034, 1039, 1170, 1174, 1196, 1197, 2410); other roadmaps cite §4.5, (ii), (iii), (d), never (b) | true at head | none |
| Description: constants of 4.6 and 10.7 "those of before" | merge base against head | `X ≤ 2^{4(N+t+3)^{27}}·h_E` in both; `ℓ^{k+r_∞−3}` in 4.6 at head as in the previous table | true at head | none |
| Description, table row "2.4, 5.2: ProfiniteCohomology" | sections naming ProfiniteCohomology, base and head | base: 11.1, 11.2, 11.3 only; head: also 2.4, 5.2 and the sections rewritten for Selmer groups (3.1–3.3, 4.4–4.6, 10.7) | true at head | none |
| Description: suppliers | roadmap names followed by `§` or `Layer`, base against head | one new supplier name, SelmerIwasawaCohomology (§§2.3, 2.7, 2.21, 2.22, 2.22a), named by the description; none dropped | true at head | none |
| Description: retitles (C01) | headings, base against head | 20 headings differ: the title, 3 layers, 16 sections; description names the title only | incomplete | C01 |

The rows of the previous review for the statements this change leaves untouched stand as in that review, of `0773b4c`.

- Changed passages read in full: 3 (the method paragraphs of 4.5 and 4.6, the last clause of 5.1 (f)), with the statements they point to (4.5 (b1), (b2), (c), (d); 5.1 (3)). The seeded sample falls in the changed text at 4.6 only; that passage cites no source, so no locator was checked this round.
- The description was read in full on the pull request (52,258 characters), with its title. Checked against the head for this folder: the table row, the bullet under "Selmer groups of cohomology classes in five roadmaps", the paragraph on counts of classes, the paragraph on the prime `2`, the list of what stays on cocycles (Layer 11; 11.2 (c) cites CrystallineRepresentationsAndKisinModules §4.1 (f), line found in 11.2), "What does not change" (the letters of 4.5; the counts that closed 4.3 on `main` stand in the method paragraph of 4.4; GaloisRepresentationsOfUnitaryEigenforms §10.7 (f), (g) on the *Needs* lines of 10.1, 10.5, 10.7), and the stated order against the two other open pull requests. `Suggested.lean` declares nothing at base or head, as the description says.
- Cross-roadmap citations in the changed lines: none. The family index names this roadmap by its new title.
- Record: 11 layers at the merge base and at this head, no id missing, no section renumbered (unchanged since `0773b4c`).
- Dependency check: `depcheck: 47 roadmaps, 205 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the family's folder (0 files).
- Automatic checks: every check passes for this folder; the one line that fails when the checks are run against the base lists the pull request's other folders of the family, which are its own.
- Elaboration: `lake env lean` on `Suggested.lean`: no output, exit 0. The file declares nothing, so there is no signature to compare and no one-tactic probe to run.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, CongruencesOfTwistedThetaLifts, GaloisRepresentationsOfUnitaryEigenforms, ClassFieldTheory (as in the previous review; the change touches no owned object); the odd Selmer groups and components are owned by GaloisRepresentationsOfUnitaryEigenforms §9.2, the formula of Greenberg and Wiles by ArithmeticGaloisDuality, the dual defect is stated here in 5.1 (3) and repeated by name in SelmerBoundsForAnticyclotomicTwists §3.1. No id this roadmap cites is dropped by an open pull request, and it drops none that another cites.

Source independence: changed passages only; 3 passages compared with 0 sources (they are letters of this roadmap's own statements and one clause on the length of a module, with no source at their place), none shared; largest share [ShortProof], a Lean repository; contents not compared, the change adding, removing or reordering no layer.

Research link: the headline targets restate, in the form the route of [ShortProof] toward the Riemann hypothesis for Dirichlet L-functions uses, the formula of Greenberg and Wiles, local Tate duality (Milne 2006), the Bloch–Kato conditions, Kolyvagin's Euler system of Gauss sums (Rubin 1991, 2000) and Serre's ℓ-adic characters (1968); README Summary, Origin lines and References.

## Not verifiable

- Serre, *Galois Cohomology* (1997), II §5.2 Thm 2 and §5.7, and Harris, Kudla and Sweet (1996), §1: no legal open copy; not read, as in the previous review. The change touches no sentence that cites them.

Automatic checks set aside as false positives: the listing of elaborated signatures takes two words of the module docstring of `Suggested.lean` ("of", "2.3") for declarations; the file declares none.

## Source issues

- none

## For the human reviewers

- Decision applied (cocycles replaced by classes and Selmer groups under the same section numbers): Layers 3–5 and 10 state classes; cocycles stand only in method lines, proof routes and Layer 11; 4.5 (b) is now (b1), (b2); the roadmap and Layers 3–5 are retitled.
- Decision applied (component at 2): 10.1 (2) defines the component as the first cohomology of the Selmer complex strict at the real place; only that group and the sequence of SelmerIwasawaCohomology §2.22 are used.
- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the changed passages rest on published theory through roadmaps on `main`.
- Not tested: Serre (1997) and Harris–Kudla–Sweet (1996) could not be read.
