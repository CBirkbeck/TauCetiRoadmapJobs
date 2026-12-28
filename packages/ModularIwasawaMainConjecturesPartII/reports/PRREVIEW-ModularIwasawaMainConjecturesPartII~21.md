# Review of ModularIwasawaMainConjecturesPartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ff00df2` (0 lines), and this round read the pull request's title and description against the head. They describe this folder's change correctly: the one entry for this roadmap (§8.7a, **strengthened**) and the sentence on citations of a single section cover the two passages the pull request changes here. The dependency check, the section check and the elaboration are clean. Accepted with no finding; three format notes carried from the previous review, none blocking, and nothing is left for a human to decide.

## N01 — Untouched text: §7.2 and the Layer 7 Dependencies still cite the whole layer AG2.0 for what the contract places in §AG2.0.4

The *Needs:* of §7.2 (`README.md` line 583) and the Layer 7 Dependencies (line 700) say "AutomorphicGaloisRepresentationsPartII AG2.0", while the supplier contract (line 943) says §AG2.0.4 is the part used. "AutomorphicGaloisRepresentationsPartII §AG2.0.4" in both places would agree with the contract. This text is not the pull request's; it is for a separate change.

## N02 — In the contract paragraph, "the weight and dual dictionary of §§7.1–7.2" reads as AutomorphicGaloisRepresentations §§7.1–7.2

On line 943, which this pull request rewrites, the bare §§7.1–7.2 are this roadmap's sections, but directly after "AutomorphicGaloisRepresentations §3.15" they read as that supplier's. "§§7.1–7.2 above" would remove the ambiguity.

## N03 — Untouched text: the reference JLK gives the preprint's title with the journal's volume

The References entry JLK (line 984) gives "On the equivariant and the non-equivariant main conjecture for imaginary quadratic fields" as the title in J. reine angew. Math. 653 (2011). That is the title of arXiv:0804.2828v2; the journal's record (DOI 10.1515/crelle.2011.020) has "On the equivariant main conjecture for imaginary quadratic fields". Giving the published title with the journal, and the preprint's with the arXiv link, would let a reader find both. For a separate change.

## Previous findings

The previous AI review of this folder (at `ff00df2`) had no finding (no R-item) and no small correction. Its three format notes:

- N01 — not repaired: lines 583 and 700 still read "AutomorphicGaloisRepresentationsPartII AG2.0"; written again above as N01.
- N02 — not repaired: line 943 still reads "the weight and dual dictionary of §§7.1–7.2"; written again above as N02.
- N03 — not repaired: the JLK entry (line 984) still pairs the preprint's title with the journal's volume; written again above as N03.

## Verified sound

The folder did not change since `ff00df2`, so no statement changed; the row below is for the statement that the description's entry for this roadmap names, the sentence the pull request adds to §8.7a.

| Statement | Instances tried | Computed on one side | Computed on the other / wrong model | Result; change |
|---|---|---|---|---|
| §8.7a (the pull request's sentence): for a CM curve `E/ℚ`, `Sel_(p^∞)(E/ℚ)` is finite at every `p` when `L(E,1) ≠ 0`; these are the CM instances of KatoEulerSystems §§7.3 and 7.9 | `E: y² = x³ − x` (CM by `ℤ[i]`), `p = 2` and odd `p`; negative control `y² = x³ − 25x` | `L(E,1) = Ω/8 ≈ 5.2441/8 ≈ 0.6555 ≠ 0`; `E(ℚ) = (ℤ/2)²`, rank 0, so `E(ℚ) ⊗ ℚ_p/ℤ_p = 0` and `Sel_(p^∞)` is `Ш[p^∞]`, finite, also at `p = 2` | `y² = x³ − 25x`: 5 is congruent, point `(−4, 6)`, rank 1, `L(E,1) = 0`; `Sel_(p^∞) ⊇ ℚ_p/ℤ_p` is infinite, so the hypothesis is needed; `Sel_p` in place of `Sel_(p^∞)` would be finite always and test nothing | Agree; none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.7a (the pull request's sentence; unchanged since `ff00df2`) | KatoEulerSystems §§7.3 and 7.9 | yes, on main and at this head (headings "7.3 Elliptic points in the cyclotomic tower", "7.9 Finiteness of Selmer groups over abelian fields") | yes | §7.3: finite generation of `E(ℚ_∞)`, with the CM case referred to this roadmap's §8.7a; §7.9: finiteness of `Sel(K,T)^(χ)` when `L(f,χ,k/2) ≠ 0`, the CM inputs stated as hypotheses there |
| supplier contract (the pull request's sentence; unchanged since `ff00df2`) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on main (heading "AG2.0.4 The `l`-adic character `r_{l,ι}(χ)` of an algebraic Hecke character, its Hodge–Tate numbers and its weight") | yes | covers `K` imaginary quadratic |

- The change since `ff00df2`: none in the folder (0 lines). Against the merge base `b25317f` the folder differs in `README.md` alone, 10 insertions and 2 deletions: the §8.7a passage and the contract sentence naming §AG2.0.4. No heading, layer or Lean declaration is removed, added or retitled; `main` has since changed only the generated `PROGRESS.md` and `STATUS.md` of this folder.
- The pull request's text against this head: the title holds for the pull request as a whole (no layer of this folder is divided, and the description does not say one is); the entry "ModularIwasawaMainConjecturesPartII: §8.7a says that it proves the CM instances of KatoEulerSystems §§7.3 and 7.9 (**strengthened**)" is what the diff shows; the §AG2.0.4 change falls under "Citations elsewhere of a single section's title or object name that section"; "91 READMEs and 15 `Suggested.lean` files" recounted from the diff against the merge base: 91 and 15, with the one classification file. No supplier is added or dropped for this roadmap, no section removed or renumbered.
- Source locators checked against the text: none new; no passage changed, and no target of the seeded sample lies in a changed passage.
- Library declarations opened: none; `Suggested.lean` is unchanged and declares nothing (its docstring names the headlines that are not statable).
- Cross-roadmap citations resolved: 3 (the rows above). KatoEulerSystems on main cites this roadmap's §8.7a for the CM cases (6 places), as §8.7a says.
- Dependency check: `depcheck: 168 roadmaps, 1163 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output, exit 0. No declaration, so no signature comparison and no one-tactic probe applies. The other automatic checks all passed (the bare `import Mathlib` is a note about form, never a remark). `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Overlaps: one other open pull request (#6810) touches this folder and merges cleanly with this one; none drops an id cited here, and this one drops none. Filed text: none found.

Overlap check: read KatoEulerSystems, InertAnticyclotomicCMMainConjecture, NonordinaryCMSpecialValues. With KatoEulerSystems the CM cases of its §§7.3 and 7.9 are shared by design: it states them conditionally on the CM inputs, and this roadmap owns the unconditional CM statements (§§7.8, 7.9, 8.7a). NonordinaryCMSpecialValues owns the elliptic zeta element and Kato's reciprocity law for CM characters and is cited here as their supplier (§§2.4, 2.6). InertAnticyclotomicCMMainConjecture is a consumer (of §§2.2, 4.7, 4.8(ii) here) and owns the inert signed theory; no object has two owners.

Source independence: changed passages only; no passage changed since `ff00df2` (0 passages, 0 sources); largest share Kato; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 8 is the CM case of Kato's main conjecture as used by Burungale–Tian (2025), resting on Kato (2004) §15, Johnson-Leung–Kings (2008) and Rubin (1991); Layer 5 serves Castella–Grossi–Lee–Skinner (2020). Rests on the README's summary and references, with Kato §§14–15 read.

Scope: mainstream mathematics — number theory; headline targets in Burungale–Tian, Annals of Mathematics 203 (2026); Kato, Astérisque 295 (SMF, 2004); Rubin, Inventiones Mathematicae 103 (1991); Johnson-Leung–Kings, J. reine angew. Math. (2011). Venues verified from the Numdam and GDZ front pages and the journals' DOI records. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The kind (`strengthened`) that the pull request's fingerprint-change record gives §8.7a, against a computed fingerprint report: the report could not be made for this head, because the head conflicts with the branch it merges into (in other folders, not this one), so there is no merge to check; the kinds are not judged here.
- The description's counts of fingerprint changes (2469 sections, 2421 editorial): the record file lists the editorial changes by roadmap, and without the fingerprint report the per-section count was not recomputed. The 48 strengthened entries were counted and are 48.

## Source issues

- none

## For the human reviewers

- none
