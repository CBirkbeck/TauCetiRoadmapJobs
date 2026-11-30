# Review of CrystallineRepresentationsAndKisinModules (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `9b3fcb6`, with the pull request's title and description read against this head. Every sentence of the title and description that concerns this roadmap agrees with the head: the five suppliers and their sections, the further sections of PadicPeriodRings, the docstring's three comparisons, the citations of Layer 7 by the other roadmaps, and "no numbered statement removed". Accepted, with one small correction and one format note carried over from the previous review (untouched text), neither blocking. One point is left for the human reviewers: Fontaine's three papers were not opened.

## C01 — The paragraph "In standard terms" of 4.1 cites PadicHodgeRegulators §1.1 for stability under corestriction, which that section does not state

In 4.1 the paragraph still ends (lines 917–918) "(d) describes the image of `H¹_f(K, T)` modulo `p^m` and its stability under corestriction (PadicHodgeRegulators §1.1)". On main, §1.1 of that roadmap is "The Bloch–Kato local conditions H¹_e, H¹_f, H¹_g"; corestriction is its §1.7, "Twists, restriction and corestriction for the Bloch–Kato maps". Citing "§§1.1, 1.7" there makes the pointer resolve.

## N01 — The row of the notation table for `ι` (line 96) gives the inclusion of `B_cris` in `B_max`, while `ι` is also a finite index set (3.3 (a), 3.5 (a), 4.1 (b)) and the isomorphism `ℂ ≃ ℚ̄_ℓ` of 6.4; "(Layer 7 only)" in that row would remove the clash.

## Previous findings

The previous review had no finding (R); its small correction and format note are accounted for here.

- C01 (r9) — not repaired: lines 917–918 still cite PadicHodgeRegulators §1.1 for corestriction. C01 above.
- N01 (r9) — not repaired: line 96 unchanged. N01 above.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Description or supplier side (computed) | Result |
|---|---|---|---|---|
| Description: "gains five suppliers … which only the *Needs:* lines of its Layer 7 name", with sections | the six *Needs:* lines of 7.1–7.6; every *Needs:* line of Layers 1–6; the README at the merge base | Layer 7 names PadicHodgeTheory §§0.1, 0.3, 0.5, 3.3, 3.5, 5.3; FiniteFlat… §§R07.4.1, R07.P7.1, R07.P7.2; SelmerIwasawaCohomology §4.9; PadicHodgeRegulators §§1.1, 1.5; ArithmeticGaloisRepresentations §1.5. Layers 1–6: none of the five | the same lists; base had 3 supplier bullets (PadicPeriodRings §§1.1, 1.2, ProfiniteCohomology) | agrees |
| Description: Layer 7 "also needs more sections of PadicPeriodRings (§§1.5, 3, 4.1–4.3)" | Needs lines of 7.1, 7.2, 7.4 | 7.1: §§1.5, 3, 4.1, 4.3; 7.2: §§1.1, 4.2, 4.3; 7.4: §§4.1, 4.2 | §§1.5, 3, 4.1–4.3 new; §§1.1, 1.2 suppliers at base | agrees |
| Description: docstring names 7.2 (b), 7.4 (c), 7.5 (a) as not statable; pins lack `B_cris`, `D_pst`, `H¹_f` | last bullet of the module docstring | names 7.2 (b), 7.4 (c), 7.5 (a); lacks `A_cris`, `B_cris`, `D_cris`, `D_pst`, `H¹_f` | same; diff of the file: 6 added docstring lines, 0 declarations | agrees |
| Description's example: cocycles that become coboundaries over `B_max` are those with class in `H¹_f` (7.5 (a), (b)) | `V = ℚ_p`, `V = ℚ_p(1)`, `K = ℚ_p`, rank formula of (b) | `dim V − dim H⁰ + dim H¹_f`: `1 − 1 + 1 = 1` and `1 − 0 + 1 = 2` | unramified homomorphisms: 1; coboundaries 1 plus `H¹_f` of dimension 1: 2 | agrees |
| Description: "No route section depends on a comparison section" | *Needs:* lines before Layer 7 searched for 7.1–7.6 | 0 lines of Layers 1–6 name a section of Layer 7 | — | agrees |
| Description: "No numbered statement of the route is removed" | the 33 deleted lines against the merge base | Summary (12 lines), five "stands in for" remarks, two contract bullets and three ownership bullets, each rewritten; 0 headings removed | — | agrees |
| Description: Layer 7 cited by AbelianSchemes… 10.11 (§§7.2–7.4), Congruences… (§7.2), PadicComparison… (§§7.1, 7.2), Idelic… 5.1 and Layer 11, SelmerBounds… (§§7.2–7.5), GaloisRepresentations… 10.3 (§§7.2–7.4) | each README at this head | found at lines 2588; 1978, 2302; §7.1 (c), (d) and §7.2; 1012, 1932, 2091; 1505–1721; 1818 (within 10.3) | 7.1–7.6 exist at lines 1571–1867 here | resolves |

The rows for the untouched statements stand as in the previous review, of `9b3fcb6`.

- Source locators: none; the folder did not change, so the seeded sample falls in no changed passage.
- Library declarations opened at the pin: none new (those of the previous review stand).
- Cross-roadmap citations resolved: 7 (the six consumers' citations of Layer 7 above; PadicHodgeRegulators §§1.1, 1.7 on main for C01).
- Automatic checks: all passed on this head. Direction check output: `depcheck: 42 roadmaps, 352 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message; the file has no declaration, so there is no signature to compare with `#check @` and nothing for the one-tactic probe.
- Record: against the merge base 0 headings removed, Layer 7 added; Layers 1–6 keep their ids and titles.
- Outside the folder: the pull request changes 26 files, the READMEs of 22 roadmap folders (the title's "22 roadmaps") and four `Suggested.lean` files among them ("four `Suggested.lean` files change"); no `metadata.toml`, no file directly in the family's folder, none elsewhere.
- Title and description: no sentence about this roadmap is contradicted by the head and no change to it is left unstated (a revision adding Layer 7, summary rewritten, paragraphs "In standard terms" added, suppliers listed). The copy read is cut inside "How it was checked".

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology, CongruenceModulesOfThetaLifts, SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicHodgeTheory as in the previous review; the folder did not change. Shared objects: Colmez's `A_max`, `B_max` — owner PadicHodgeTheory §0.5, cited by 7.1; Fontaine's `A_cris`, `B_cris`, `D_cris`, `B_dR` — owner PadicPeriodRings §§1.5, 3, 4.1–4.3, cited; `Z_f(T)` and its comparison with `H¹_f` — owner this roadmap (3.1, 4.1, 7.5).

Source independence: changed passages only. 0 passages compared (the folder has no changed passage). Largest share of the README's attributions: Fontaine's three 1994 papers, 13 of 44 Origin lines, not opened. No layer added, removed or reordered since the previous review, so the arrangement was not compared again.

Research link: Layer 7 identifies the route's objects with Fontaine's crystalline representations and `D_pst` recipe (Astérisque 223, 1994), Colmez's `B_max` (1998; the equivalence is Caruso 2019, Thm 4.3.6), the Bloch–Kato `H¹_f` (1990) and the Breuil–Kisin embedding (Kisin 2006). Rests on the README's References and on Caruso's text.

## Not verifiable

- Colmez (1998), Fontaine (1994, three papers), Berger (2004), Liu (2007): not opened; no text changed.
- The part of the pull request's description after the cut in the copy read (inside "How it was checked").
- The description's sentence on the umbrella's counts and its merge order with another pull request: about tooling outside this folder, not checked.

## Source issues

- none

## For the human reviewers

- Not tested: Fontaine's three Astérisque 223 papers carry the largest share of the README's attributions (13 of 44 Origin lines) and were not opened.
