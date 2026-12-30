# Review of ModularIwasawaMainConjecturesPartII (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 66 lines changed since `5ec944d`: all of them are in the generated `PROGRESS.md` and `STATUS.md`, brought in by a merge of `main`; `README.md` and `Suggested.lean` are unchanged, so no statement, section or source changed. The pull request's title and description still describe this folder's change correctly, and the description's new fingerprint counts agree with the record file. The dependency check, the section check and the elaboration are clean. Accepted with no finding; three format notes carried from the previous review, none blocking, and nothing is left for a human to decide.

## N01 — Untouched text: §7.2 and the Layer 7 Dependencies still cite the whole layer AG2.0 for what the contract places in §AG2.0.4

The *Needs:* of §7.2 (`README.md` line 583) and the Layer 7 Dependencies (line 700) say "AutomorphicGaloisRepresentationsPartII AG2.0", while the supplier contract (line 943) says §AG2.0.4 is the part used. "AutomorphicGaloisRepresentationsPartII §AG2.0.4" in both places would agree with the contract. This text is not the pull request's; it is for a separate change.

## N02 — In the contract paragraph, "the weight and dual dictionary of §§7.1–7.2" reads as AutomorphicGaloisRepresentations §§7.1–7.2

On line 943, which this pull request rewrites, the bare §§7.1–7.2 are this roadmap's sections, but directly after "AutomorphicGaloisRepresentations §3.15" they read as that supplier's. "§§7.1–7.2 above" would remove the ambiguity.

## N03 — Untouched text: the reference JLK gives the preprint's title with the journal's volume

The References entry JLK (line 984) gives "On the equivariant and the non-equivariant main conjecture for imaginary quadratic fields" as the title in J. reine angew. Math. 653 (2011). That is the title of arXiv:0804.2828v2; the journal's record (DOI 10.1515/crelle.2011.020) has "On the equivariant main conjecture for imaginary quadratic fields". Giving the published title with the journal, and the preprint's with the arXiv link, would let a reader find both. For a separate change.

## Previous findings

The previous AI review of this folder (at `5ec944d`) had no finding (no R-item) and no small correction. Its three format notes:

- N01 — not repaired: lines 583 and 700 still read "AutomorphicGaloisRepresentationsPartII AG2.0"; written again above as N01.
- N02 — not repaired: line 943 still reads "the weight and dual dictionary of §§7.1–7.2"; written again above as N02.
- N03 — not repaired: the JLK entry (line 984) still pairs the preprint's title with the journal's volume; written again above as N03.

## Verified sound

The diff since `5ec944d` changes no statement of the README. The row below is for the statement the changed text (the new entry of `PROGRESS.md` and the Layer 0 part of `STATUS.md`) cites: §0.1.

| Statement | Instances tried | Computed on one side | Computed on the other / wrong model | Result; change |
|---|---|---|---|---|
| §0.1: `G ≅ Δ × ℤ_p²` with `Δ` finite; `R_O ≅ O[Δ][[S,T]]`; `R_O` a domain exactly when `Δ` is trivial | `K = ℚ(i)`, `f = (1)`, `p = 2` (ramified) and `p = 5` (split); class number 1, units `μ_4` | `p = 2`: `ℤ_2[i]^× = μ_4 × ℤ_2²`, modulo `μ_4`: `G = ℤ_2²`, `Δ = 1`, `R = ℤ_2[[S,T]]`, a domain. `p = 5`: `(μ_4 × ℤ_5)²/μ_4`, `Δ ≅ ℤ/4`, `ℤ_5[ℤ/4] ≅ ℤ_5⁴`, not a domain | "domain exactly when `p ∤ #Δ`" would call the `p = 5` algebra a domain: false, `4` is prime to `5` and `Δ ≠ 1`. `ℤ_p`-rank `r₂ + 1 = 2` in both cases | Agree, also with the generated status text ("`Δ × ℤ_p²`", "domain exactly when `Δ` is trivial"); none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.7a (the pull request's sentence; unchanged since `5ec944d`) | KatoEulerSystems §§7.3 and 7.9 | yes, on main and at this head (headings "7.3 Elliptic points in the cyclotomic tower", "7.9 Finiteness of Selmer groups over abelian fields") | yes | the merge of `main` changed two lines of KatoEulerSystems, a citation of AutomorphicLFunctionsAndLocalFactors outside §§7.3 and 7.9; its six citations of §8.7a here stand |
| supplier contract (the pull request's sentence; unchanged since `5ec944d`) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on main and at this head (heading "AG2.0.4 The `l`-adic character `r_{l,ι}(χ)` of an algebraic Hecke character, its Hodge–Tate numbers and its weight") | yes | covers `K` imaginary quadratic |

- The change since `5ec944d`: 43 insertions and 23 deletions in the generated `PROGRESS.md` and `STATUS.md` only, from the merge of `main`; `README.md`, `Suggested.lean` and `metadata.toml` are identical. Against the merge base `47be388` the folder differs in `README.md` alone, 10 insertions and 2 deletions (the §8.7a passage and the contract sentence naming §AG2.0.4). No heading, layer or Lean declaration is removed, added or retitled.
- The pull request's text against this head: the entry "ModularIwasawaMainConjecturesPartII: §8.7a says that it proves the CM instances of KatoEulerSystems §§7.3 and 7.9 (**strengthened**)" is what the diff shows; the §AG2.0.4 change falls under "Citations elsewhere of a single section's title or object name that section". Recounted: 91 READMEs and 15 `Suggested.lean` files changed against `main`, plus the one classification file, as the description says; the record file has 48 strengthened section entries (37 for ids that named an item, 11 others) and 85 editorial roadmap entries covering 2422 sections, 2470 in 86 roadmaps, as the description says. Nothing outside the pull request's own folders and its record file is changed.
- Source locators checked against the text: none new; no passage of the README changed, and no target of the seeded sample lies in a changed passage.
- Library declarations opened: none; `Suggested.lean` is unchanged and declares nothing (its docstring names the headlines that are not statable).
- Cross-roadmap citations resolved: 3 (the rows above), on main and at this head.
- Dependency check: `depcheck: 161 roadmaps, 1135 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output, exit 0. No declaration, so no signature comparison and no one-tactic probe applies. The other automatic checks all passed (the bare `import Mathlib` is a note about form, never a remark). `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Overlaps: one other open pull request (#6810) touches this folder and merges cleanly with this one; none drops an id cited here, and this one drops none. Filed text: none found.

Overlap check: read KatoEulerSystems, InertAnticyclotomicCMMainConjecture, NonordinaryCMSpecialValues. With KatoEulerSystems the CM cases of its §§7.3 and 7.9 are shared by design: it states them conditionally on the CM inputs, and this roadmap owns the unconditional CM statements (§§7.8, 7.9, 8.7a). NonordinaryCMSpecialValues owns the elliptic zeta element and Kato's reciprocity law for CM characters and is cited here as their supplier (§§2.4, 2.6). InertAnticyclotomicCMMainConjecture is a consumer (of §§2.2, 4.7, 4.8(ii) here) and owns the inert signed theory; no object has two owners.

Source independence: changed passages only; no passage of the README or the Lean file changed since `5ec944d` (0 passages, 0 sources); largest share Kato; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 8 is the CM case of Kato's main conjecture as used by Burungale–Tian (2025), resting on Kato (2004) §15, Johnson-Leung–Kings (2008) and Rubin (1991); Layer 5 serves Castella–Grossi–Lee–Skinner (2020). Rests on the README's summary and references, with Kato §§14–15 read.

Scope: mainstream mathematics — number theory; headline targets in Burungale–Tian, Annals of Mathematics 203 (2026); Kato, Astérisque 295 (SMF, 2004); Rubin, Inventiones Mathematicae 103 (1991); Johnson-Leung–Kings, J. reine angew. Math. (2011). Venues verified from the Numdam and GDZ front pages and the journals' DOI records. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The kind (`strengthened`) that the pull request's fingerprint-change record gives §8.7a, against a computed fingerprint report: no report for this head was available, so the kinds are not judged here. The description's counts were compared with the record file only, not with recomputed fingerprints.

## Source issues

- none

## For the human reviewers

- none
