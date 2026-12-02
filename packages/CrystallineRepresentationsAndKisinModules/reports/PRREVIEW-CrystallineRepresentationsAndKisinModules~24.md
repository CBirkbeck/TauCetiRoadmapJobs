# Review of CrystallineRepresentationsAndKisinModules (pull request #3415 at 3f99e9e)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 53 changed lines since `bcac449`. Every changed line was read against the merge base and against the sections it names (5.1 (c), 5.6, 5.8, 5.9, the scope section, the docstring of `Suggested.lean`), with the family index, the sibling that cites 5.6, and the pull request's description. The change renames "Kisin module" `N(L)` to "value-field module" and alters no statement, hypothesis, section number, citation or Lean declaration; the rewritten sentence of 5.6 agrees with the definition of `N(L)` in the same section. Accepted, with no finding and no small correction; one format note on untouched text is carried over, one question is asked about the family index, and the folder rename is left to the human reviewers, as the description says.

## N01 — Untouched text: README notation table, the row for `ι` (line 100)

The row gives `ι` only as the inclusion of `B_cris` in `B_max`, while `ι` is also a finite index set (`ℂ_p^ι`, line 359) and an isomorphism `ℂ ≃ ℚ̄_ℓ` in 6.4. "(Layer 7)" in that row would remove the clash. For a separate pull request.

## Questions for the author

- The family index (`TauCetiRoadmap/ShortGRH/README.md`, lines 134–135) still says that the chain identity concerns the chain "applied to the Poincaré series of a ramified source form", the wording the description says it corrected in the Summary of CompositeThetaLiftsAndShortForms. Is the index sentence meant to keep the loose form? Not checked here: it concerns ThetaLiftChainsAndTheSeesawIdentity 2.19, 3.20 and 4.2, which the reviews of those folders read.

## Previous findings

The previous review, of `14d8d67`, had no finding. Its format note (the row for `ι`) is not repaired: untouched text, carried as N01. The 391 lines by which the folder differs from `14d8d67` are, apart from the renaming, `main`'s own text brought in by the merge; against the merge base the folder differs by the 53 lines reviewed here.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| 5.6, new sentence: `N(L)` is the `S`-module of elements of `M(L)` whose form values lie in `𝒦_0` | `L = 0`; `s ∈ S`, `x ∈ N(L)` | bullet "The modules": `N(L) = M(L)^𝒦`, `λ(x) ∈ 𝒦_0` for every form; `L = 0` gives `N = 0` | 5.1 (c): `𝒦_0` contains `ι_0(S)` (take `b = 1`); `λ(sx) = ι_0(s)λ(x) ∈ 𝒦_0`; 5.8 (i) rank `0` | sentence equals the definition; `S`-stable |
| 5.6: "[ShortProof] calls it the Kisin module (`…JumpLattice.kisinModule`)" | the section's closing line; README at the merge base | closing line lists `…valueFieldPoints`, `…kisinModule` | merge base: "The name *Kisin module* is the route's" | same attribution, reworded; name not opened in the source |
| 5.6: literature's Kisin module, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 | that README on `main` | cites §R07.4.2 | heading "R07.4.2 Kisin modules of finite `E`-height and their torsion versions" (line 5178) | resolves; unchanged from the base |
| 5.8 (i), heading renamed: rank of `N(L)` | `rk L = 0, 1` | `N(L)` free over `S` of rank `rk_{ℤ_p} L` | `0` for `L = 0`; statement text identical to the merge base | unchanged |
| 5.9 (b), heading renamed: membership in `N(L)` by crystalline forms | `x = 0`; `δ = 0` in 5.8 (e) | `x = 0`: both sides hold | `δ = 0`: `0 ∣ E^m r` forces `r = 0`, hypothesis of 5.8 (e) holds | unchanged; consistent |
| Overview: "value-field modules `N(L)` of Layer 5 are not identified with Breuil–Kisin modules" | 7.6 (lines 1991–1992), scope (lines 2096–2098) | no section compares `N(L)` | both say the same | consistent |
| Layer record | 7 layers at the merge base | 0 missing, 0 added | Layer 5, 5.6, 5.8, 5.9 keep ids and statements; only "Kisin" → "value-field" in titles | record kept |
| Description: fifteen headings, four index places, five Lean files with docstrings only | family diff against `bcac449` | 15 section headings + 2 titles; index lines 134–135, 277, 362, 365; 5 files, 0 declaration lines | description: 15, four, five | agrees |

- Source locators checked against the text: none; the changed lines add no locator. Of the seeded sample, 5.6, 5.8 and 5.9 fall in the change by their headings; their [ShortProof] lines are unchanged and were not opened (see below).
- Library declarations opened at the pin: none needed; `Suggested.lean` declares nothing, so there is no `#check @` comparison and no one-tactic probe.
- Cross-roadmap citations resolved: FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 on `main`; SelmerBoundsForAnticyclotomicTwists (lines 767–770, 900, 1834) cites §§5.6–5.9 by number and by the new name; the former headings are quoted nowhere on `main` or at an open head except in `main`'s own copy of this folder and index.
- Automatic checks: all passed on this head. Direction check: `depcheck: 35 roadmaps, 266 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message.
- Outside the folder: changes only in the family's folders named as the pull request's own and in the family index.
- Pull request text: title and description read against the head; the claims about this folder recomputed as in the table.

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting (open), SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicComparisonForFunctorCohomology (`main`); the change adds no object. `N(L)` is owned here (5.6) and cited by SelmerBoundsForAnticyclotomicTwists; Breuil–Kisin modules are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 and not claimed here; "value-field module" occurs in no other roadmap.

Source independence: changed passages only; 6 changed passages (overview, 5.1 Origin, 5.6 paragraph and bullet, 5.7 Origin, scope) compared with 1 source (Caruso2019, which has no such passage), none shared; [ShortProof] not readable through the sources service; largest share [ShortProof], 41 locator lines; no layer added, removed or reordered, so contents not compared.

Research link: Layer 7 identifies the route's objects with Fontaine's crystalline representations and `D_pst` (1994), Colmez's `B_max` (1998; Caruso 2019), the Bloch–Kato `H¹_f` (1990) and the Breuil–Kisin embedding (Kisin 2006); 5.8 is set beside Kisin (2006) and Bhatt–Morrow–Scholze (2018). Rests on the README's Origin lines and References.

## Not verifiable

- [ShortProof], `Lib/PadicHodge/Kisin/Modules.lean`: the sources service places its host in no licence class, so the declaration name `kisinModule` in the new sentence of 5.6 was checked only against the section's closing line and the README at the merge base.
- The description's count for the generated target list (102 areas, 149 roadmaps, 2,705 items) and its first sentence on the earlier pull request: not recomputed.
- Kisin (2006), Bhatt–Morrow–Scholze (2018), Berger (2004) and Wach (1996), named in Origin lines whose statements the change does not touch: not in the sources cache, not opened.

## Source issues

- none

## For the human reviewers

- The description leaves the folder rename to the reviewers: the title no longer names Kisin modules, the folder `CrystallineRepresentationsAndKisinModules` and its namespace still do; renaming changes every citation of the roadmap.
- Licence: [ShortProof] (a public GitHub repository, README References) is in no licence class of the sources service; its text was not read in this review.
