# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #4856 at 3c041af)

**Verdict:** accepted

**Summary.** An incremental re-review: this folder has not changed since `90c0e11`, so the round reads the pull request's title and description against this head. Every sentence they make about this roadmap holds (the new §2.16 and its source, the consumer AbelianSurfacesModularity §3.1, the conflict with #5277 in two lines, the overlap of §2.16 with #5277's PadicFamilies §5.15), and the counts they give were recomputed and agree. Accepted: there is no finding, no small correction and no format note. The deferred point about the owner of the 2-adic Hilbert Hida families stands and does not count here; nothing is left for a human to decide.

## Previous findings

- R01 — not repaired: deferred (D01)
- R02 — repaired: line 425 still reads "Let `r_f : G_F → GL₂(ℂ)` be a continuous representation, unramified at every finite place `v ∤ 𝔫`, whose characteristic polynomial at a geometric Frobenius element at `v` is the Hecke polynomial".
- C01 — repaired: line 425 still says "the base change `π′` of `π` is cuspidal and ordinary", and the *Needs:* line cites GL2AutomorphicRepresentationsAndTransfer R17.4.5 and R17.4.11.

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.16 Check 3 (Hecke polynomial at geometric Frobenius) | eigenvalues `1, ζ₃` | `(X−1)(X−ζ₃) = X² − (1+ζ₃)X + ζ₃`; `1+ζ₃ = −ζ₃²`, so `X² + ζ₃²X + ζ₃`; dual has `1, ζ₃⁻¹ = ζ₃²` | true as written | none |
| §2.16 Check 1 | `Sym³` of weights `{0,0}`, `{0,1}` | `{0,0,0,0}`; `{0,1,2,3}`, four distinct | true | none |
| Title and opening: "164" declarations closed | gap slugs per README, merge base `72435ad` against head | 164 slugs removed in the 51 changed READMEs, 0 added; `132 + 32 = 164`, `107 + 25 = 132` | agrees | none |
| Description: "106 new units in 27 supplier roadmaps" | the New units list | 27 rows, 106 ids counted row by row; this roadmap's row is §2.16, the one heading the folder adds | agrees | none |
| Description: "51 README files and twelve Lean files" | file list of the change against `main` | 51 `README.md`, 12 `Suggested.lean`, no other file, all in the 51 roadmap folders | agrees | none |
| Description: #5277 "appends to the same two lines" | three-way merge of the README with #5277's head `e68a414` | two conflict hunks: the consumers line on §6.15 (line 925) and the PadicFamilies contract line (line 1014); each side appends one sentence | agrees | none |
| Description: §2.16 against #5277's PadicFamilies §5.15 | `main` and #5277's head | `main` has §0.18 (over `ℚ`) and no §5.15; #5277's head has "5.15 Hida families at `p = 2` and for characters ramified above `p`" | agrees (D01) | none |

The rows of the previous review for untouched statements stand as in the previous review, of `90c0e11`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.16 | PadicFamilies §0.18 | yes, `main` (heading "Dyadic ordinary control on the full tower") | over `ℚ` yes; over `F` it is §2.16's own target | D01 |
| §2.16 | GL2AutomorphicRepresentationsAndTransfer R17.4.5 | yes, this head ("Supplied cuspidality criterion at rank two") | yes, as in the previous review | none |
| §2.16 | GL2AutomorphicRepresentationsAndTransfer R17.4.11 | yes, this head ("Base change with prescribed local splitting") | yes, as in the previous review | none |
| §2.16 | AutomorphicGaloisRepresentations §§3.11–3.14 | yes, `main` (four headings 3.11–3.14) | yes, as in the previous review | none |
| line 925 | AbelianSurfacesModularity §3.1 | yes, this head | its *Needs:* line cites §2.16; its supplier contract consumes §2.16 | none |

- Source locators checked: none this round; the seeded sample falls in untouched text that the review of `90c0e11` and its predecessors read, and no passage changed.
- Cross-roadmap citations resolved: 5 (the table above). The citation scan of the README lists none as unresolved.
- Library declarations opened: none (`Suggested.lean` is unchanged).
- The folder against the merge base: 21 lines added, 4 changed, one heading added (§2.16, after §2.15, the last unit of Layer 2), no layer or heading removed or retitled, no Lean declaration changed. Since `90c0e11`: 0 lines.
- The pull request's text: the title and the whole live description (65,016 characters, head `3c041af`) were read. On this roadmap they say: §2.16 is a new unit, it replaces AbelianSurfacesModularity's contract on the dyadic weight-one change and rests on BCGP25's proof of Lemma 8.3.1; #5277 edits the same two list lines and adds PadicFamilies §5.15; §2.16 states the dyadic Hilbert control in parallel weight two for weight-one forms of level prime to 2 because `main` has it over `ℚ` only. Each holds at this head. The description opens with no summary block.
- Automatic checks: all passed at this head (their one note, the bare `import Mathlib`, is a point of form and no remark). Dependency check: `depcheck: 34 roadmaps, 145 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: four `declaration uses sorry` warnings (lines 39, 50, 75, 105) and nothing else.
- Overlap check: read ClassicalSerreModularity (main), GL2ModularityLifting (main) and PadicFamilies (main, and #5277's head); one object shared: 2-adic Hilbert Hida families, no owner on `main`, §2.16 here and #5277's PadicFamilies §5.15 (D01, deferred). Two adders of one id concern other folders of this pull request (SmoothRepresentationsOfLocalGroups §SR.5.4 and others), not this one.
- Source independence: changed passages only; no passage changed, so none was compared; no layer added, removed or reordered, so the arrangement was not compared. The previous review compared 6 passages of §2.16 with BCGP25 and found none shared.
- Research link: the README's headlines are Skinner–Wiles' conditional Theorem B, de Smit–Rubin–Schoof's criterion and Washington's theorem (README Summary). §2.16 is the dyadic Hida step in Boxer–Calegari–Gee–Pilloni (2025), proof of Lemma 8.3.1, used for their Theorem 8.3.2; rests on the README and BCGP25 p. 185.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
