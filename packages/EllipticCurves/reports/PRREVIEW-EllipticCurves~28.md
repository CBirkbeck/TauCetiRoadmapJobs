# Review of EllipticCurves (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** An incremental re-review of 77 changed lines since `5ec944d`: all of them are in `PROGRESS.md` and `STATUS.md`, brought in by a merge of `main`; `README.md` and `Suggested.lean` are unchanged, so this round read the pull request's title and description against the head and ran the checks again. The description's sentences on this folder and its tree-wide counts (now 2470 sections, 2422 editorial and 48 strengthened) agree with the head. No finding and no small correction; three format notes on untouched text are carried over, none blocking. The questions for the human reviewers are carried over.

## N01 — Untouched text: `README.md`, the heading of §1.3 (line 381)

The heading still ends "and the degree form", while the quadratic form is §1.12. "The standard isogenies, the hom-group, and the degree" would read more truly. An offer; the id stays.

## N02 — Untouched text: `README.md`, §1.12 (line 695)

The trace of `y² = x³ − x` over `𝔽₃` is written `a₃ = 0`, but Layer 3 reserves `a₃` for a Weierstrass coefficient and writes the trace `a_q`. Writing `a_3` would remove the clash.

## N03 — Untouched text: `README.md`, Exact supplier contracts

§7.1's *Needs:* line cites ProfiniteCohomology Layers 2, 3, 4 and 10, but the contracts have `### From` subsections only for Mathlib, Tau Ceti and AlgebraicCurves. A `From TauCetiRoadmap.ProfiniteCohomology` subsection would complete the list.

## Previous findings

The previous review read `5ec944d` and had no finding (no R item). Its other remarks:

- N01, N02, N03: not repaired, untouched text. Written again above.

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: "2470 sections in 86 roadmaps … 2422 editorial and 48 strengthened"; "91 READMEs and 15 `Suggested.lean` files" | the record file summed at this head; the diff against the merge base `47be388` counted | editorial: 85 roadmap entries summing to 2422 (EllipticCurves: 50); strengthened: 48 section entries; 2470; 86 distinct roadmaps; 91 READMEs, 15 Lean files, plus the record file | agrees | none |
| Description: "EllipticCurves: 3 → 6, 4.5a → 7, 4.5b → 6, 8 → 7" | the folder's change against the merge base | 26 headings added (3.1–3.6, 4.5a.1–4.5a.7, 4.5b.1–4.5b.6, 8.1–8.7), 0 removed; 12 layers kept, none retitled | agrees | none |
| Description: "`Suggested.lean` drops the three headlines that the pinned Tau Ceti proves … and keeps Cassels' theorem" | the declarations at the pin of this head (the pin moved with the merge) | `tateUniformization_bijective` (`TateCurve/Surjectivity.lean`), `tateUniformization_mul` (`TateCurve/Homomorphism.lean`), `lutz_nagell_sharp` (`DivisionPolynomial/ShortNagellLutz.lean`), `LFunction_eq` (`LFunction/Isogeny.lean`): all present; file has 1 declaration | agrees | none |
| Description: complex uniformisation cited to ModularCurvesPartII §1.2; period and BSD factor to EllipticCurvePeriodsAndModularParametrizations §§2.5, 3.6 | the cited headings at this head, after the merge | `### 1.2 Pointed elliptic uniformization`; `### 2.5 The global period`; `### 3.6 The BSD quotient over K and the analytic order of Ш` | resolve | none |
| Description: "PadicDifferentialEquationsAndRigidCohomology … §RD.7.11 needs EllipticCurves §3.3" | §3.3 at this head | `#### 3.3 The ordinary/supersingular dichotomy` | resolves | none |
| `bsdQuotient_eq_of_isogeny` (§7.2) | elaborated at this head | `E₁ E₂ : WeierstrassCurve ℚ`, both `IsElliptic`, both `Finite sha`, `φ : TauCeti.Isogeny E₁.toAffine E₂.toAffine`; conclusion `E₁.bsdQuotient = E₂.bsdQuotient`; isogeny `E → E` (identity): both sides equal trivially, so the statement is consistent on the degenerate case | agrees with §7.2 | none |

The rows for the untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.2 (prose) | ModularCurvesPartII §1.2 | yes, at this head | yes | unchanged since `5ec944d` |
| §7.2 (prose) | EllipticCurvePeriodsAndModularParametrizations §§2.5, 3.6 | yes | yes | unchanged since `5ec944d` |

No section of this folder changed, so no *Needs:* citation is new.

- Changed passages: `PROGRESS.md` (34 lines added) and `STATUS.md` (43 lines changed), both identical to `main`'s; the folder's difference from `main` is `README.md` and `Suggested.lean` alone, as at `5ec944d`.
- Source locators: the change adds none and removes none; the seeded sample ("No schemes", "Out of scope", "Complex uniformisation", "Already in Tau Ceti", "Pinned sources") falls in no changed passage.
- Library declarations opened at the pin: 4 (named in the table).
- Cross-roadmap citations resolved: 3 outbound (ModularCurvesPartII §1.2; EllipticCurvePeriodsAndModularParametrizations §§2.5, 3.6), plus the inbound citation of §3.3.
- Dependency check: `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/EllipticCurves/Suggested.lean`: one `sorry` warning (line 38), no error. Automatic checks: all passed at this head. `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Overlaps: one other open pull request (#6810) changes this folder and merges cleanly with this one; none drops an id this README cites, and this pull request drops none. Outside the folders the pull request owns, it changes only its record file.
- Filed text: none found.

Overlap check: read EllipticCurvePeriodsAndModularParametrizations, HyperellipticCurves and EffectiveDiophantineMethods as in the previous review; nothing shared with a changed passage (the README did not change). Complex uniformisation is ModularCurvesPartII §1.2's and the general-`K` period and BSD factor are EllipticCurvePeriodsAndModularParametrizations §§2.5 and 3.6's; §3.6 (iii)'s mass identity is the deferred D01.

Source independence: changed passages only. `README.md` and `Suggested.lean` did not change; 0 passages were there to compare with 0 sources, none shared. The largest share of the README's locators is AEC's, about 50 of about 85, and its text could not be read. No layer is added, removed or reordered, so contents were not compared.

Research link: Layer 3 is Hasse's bound (Hasse 1936) through the degree form; Layer 7 is Cassels' isogeny invariance of the BSD quotient (Cassels 1965; Milne, ADT I.7.3); Layer 8 states Szpiro and abc with the Frey-curve implications. SelmerIwasawaCohomology and EulerSystemsAndKolyvaginSystems consume Layer 7. Rests on the README's overview and references.

Scope: mainstream mathematics — Silverman, AEC (Springer GTM 106, 2009) and ATAEC (Springer GTM 151, 1994); Cassels, J. reine angew. Math. 217 (1965); Milne, ADT (Academic Press 1986, read from the second edition's imprint page); BHKSSW, LMS J. Comput. Math. 19 (2016). The others as the README's references give them; none is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made at this head, so the kinds the pull request's record file gives for this folder's sections (50, all editorial) were not checked.
- AEC and ATAEC (Silverman) are not among the readable sources. The change adds no locator to them.
- "Pinned sources" (Provenance) and "No schemes": the external repositories and Mathlib pull requests they name were not opened. Both passages are untouched.
- The description's entries for the other roadmap folders were not read against those folders: each has a review of its own.

## Source issues

- none

## For the human reviewers

- Not tested: AEC holds most of the README's locators (about 50 of about 85) and could not be read, so the wording and contents comparisons were not made against its text.
- Scope: the headings of Layers 1 to 7 carry AEC chapter numbers, for example "(AEC V.1)" on Layer 3. None of the 26 headings this pull request adds names a source.
- Licence: the provenance section takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision and no stated licence. This change leaves it untouched.
