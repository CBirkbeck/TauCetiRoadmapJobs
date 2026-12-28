# Review of ZerosOfLFunctions (pull request #7831 at be11d26)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `cf6e843`, so this round reads the pull request's title and description against the head and reruns the checks. Accepted, with no findings: the sentence on this folder ("§8.7 cites 8.3 for the truncation error, 6.4 for the width and the imprimitive characters, and 4.5") is what the `*Needs:*` line of §8.7 says, and the counts of the fingerprint record agree with the record file. There are two small corrections (one in untouched text, one on the description's bullet for another folder of the pull request) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `## Exact supplier contracts`, `### From Tau Ceti` (line 2810), names `TauCeti.Contour.analyticAt_logDeriv_of_analyticAt`, which is not in the pinned Tau Ceti

A reader who looks for this declaration finds nothing: the name occurs in no file of the pinned Tau Ceti or Mathlib. The line is the same on `main`, and no passage the pull request changes cites it. A separate pull request could remove the name or give the declaration that was meant.

## C02 — The description's bullet for `Rank24LatticeConstructions/README.md` does not say that §3.1 gains a record line

The bullet reads "§3.1 needs §2.1, whose order criterion its argument uses, and not §2.2." The head also adds to §3.1 the line `*In Tau Ceti:* RootfulNiemeierType.isUnimodular_lattice` and rewrites the route sentence (the criterion is now stated with `|H_r|`), so a reader of the description does not learn that the section is now recorded as realised. The declaration is in the pinned Tau Ceti (`LinearAlgebra/IntegralLattice/Rank24/Niemeier.lean`). The bullet would be right with one clause more: "…and not §2.2; it now names the Tau Ceti theorem that realises it, `RootfulNiemeierType.isUnimodular_lattice`."

## N01 — Untouched text: the targets of §6.4 are still cited as `6.4b`, `6.4d` and `6.4e` in §§6.2–6.4a and the tables (lines 542, 1270, 1295, 1312, 1486, 1541, 2572, 3071, and the heading of 6.4a at 1484), and no heading carries these labels

§8.7 writes "(4b) of 6.4"; the same wording in those places would keep a reader from looking for a `### 6.4b` beside the real `### 6.4a`.

## Previous findings

- The previous report (of `cf6e843`, accepted) has no finding. Its C01 and N01, both in untouched text, are not repaired and stand as C01 and N01 here; neither blocks.

## Verified sound

| Statement | Instances tried | Values computed (README / mine) | Result |
| --- | --- | --- | --- |
| 8.7, cited by the description for "8.3 for the truncation error": error of 8.3 at `T = exp(√log x)` | `x = 10²⁰`: `log x = 46.05`, `T = 887.6` | README `O(x log² x exp(−√log x))`. Mine: `x log x log(xT)/T = 2.74e20 ≤ 2·x log² x/T = 4.78e20`; `2 ≤ T ≤ x` holds | agrees |
| 8.7, cited for "6.4 for the imprimitive characters": target (4b) of 6.4 | character mod 4 read mod 12, deleted factor `1 + 3^{−s}` | zeros `iπ(2k+1)/log 3`, least height `2.8596`, real part `0`; `‖logDeriv‖` at `s = 2`: `(log 3)/10 = 0.1099 ≤ log 12 = 2.4849` | zeros agree on `Re s > 0`; bound holds |
| 8.7 `*Needs:*` line against the description's bullet | 8.3, 8.5, 8.6, 6.3, 6.4, 4.5 against the headings | all six are headings (`### 8.3`, `8.5`, `8.6`, `6.3`, `6.4`, `4.5`); the line names `heckeLFunction_zeroFreeRegion` "for the width, and its target on imprimitive characters" | the bullet is true |
| Description: "thirteen sections are editorial; 9A.5 is strengthened" | the record file's entries | 14 entries: 13 `editorial`, 1 `strengthened` (`ReductiveGroups.9A.5`); this folder's one entry is `ZerosOfLFunctions.8.7`, `editorial` | agrees |

The rows of the previous review for untouched statements stand as in the previous review, of `cf6e843`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 8.7 | L-functions Layer 2 | yes, on main ("partial zeta functions") | yes | the partial zeta of a ray class |
| 8.7 | L-functions Layer 5 `partialZeta_eq_sum_heckeLFunctionC`, `PrimitiveRayClassCharacter.of` | yes: target of Layer 5 on main; `PrimitiveRayClassCharacter` at the pin | yes | orthogonality over `Cl_𝔪` |
| 8.7 | Global Number Fields Layers 2, 3E, 9 | yes, completed on main; `rayClassIdealMainTerm_eq`, `integralIdealsPrimeTo` at the pin | yes | `Global/RayClass/MainTerm.lean` |
| 8.7 | Arithmetic Dirichlet Series §§2.3, 4.2–4.3, 5.2, 6.1–6.2, 10.2 | yes, completed on main | yes | unchanged since the previous review |

- Change since `cf6e843`: none in the folder; `README.md` and `Suggested.lean` are byte for byte as reviewed. The one file changed elsewhere, `TauCetiRoadmap/PadicHodgeTheory/README.md`, is the pull request's own folder with a review of its own.
- The pull request's text: title and each sentence of the description read against the head. The bullets for the seven folders agree with the diff against `main`, except the omission of C02. The sentence on #4629 was checked at that pull request's head: its supplier contracts carry a sentence on §0.13a naming §§4.4 and 4.7, at the same place. The description as posted equals the copy reviewed.
- Record: 10 layers at the merge base, 10 at the head, no heading removed or retitled; no Lean declaration removed, added or restated. No file outside the pull request's own folders and its fingerprint record changes.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 170 roadmaps, 1021 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 3f881611a266`.
- Elaboration: `lake env lean` of `Suggested.lean` gives 23 `sorry` warnings and nothing else.
- Fingerprints: one unit of this folder, `ZerosOfLFunctions.8.7`, recorded and read as `editorial`; the statement, Checks and Lean signature of §8.7 are as on `main`, so the kind is right.
- Library declarations opened at the pins: `RootfulNiemeierType.isUnimodular_lattice`, `rayClassIdealMainTerm_eq`, `integralIdealsPrimeTo`, `PrimitiveRayClassCharacter` (4); `metadata.toml` has `topic = "math.NT"`, `core = true`.
- Filed text: none found.

Overlap check: read RiemannHypothesisStatementsAndConsequences, LFunctions, ExplicitZetaBounds and AnalyticNumberTheoryPartI as listed against the changed passages; nothing shared. No id this README cites is dropped by an open pull request and this pull request drops none; the other open revision of this roadmap conflicts with this pull request only in other folders, and the description's merge-order paragraph states the rule for them.

Source independence: changed passages only; no passage changed since `cf6e843`, so 0 passages compared; largest share of the README's locators Davenport, 18 of about 78 source mentions; no layer added, removed or reordered, so contents not compared.

Research link: Layers 6–8 are the zero-free region of Lagarias–Montgomery–Odlyzko (1979, Lemma 2.3) and the effective prime ideal and ray-class counts on which effective Chebotarev rests. Layers 4 and 7 connect to the explicit zero counts of Trudgian (2015), Bennett–Martin–O'Bryant–Rechnitzer (2021) and Hasanalizade–Shen–Wong (2022). This rests on the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. The roadmap's headlines are carried by Lagarias–Montgomery–Odlyzko, Invent. Math. 54 (1979); Kadiri, Int. J. Number Theory 8 (2012); Hasanalizade–Shen–Wong, Math. Comp. 91 (2022) (all three venues checked through Crossref); and Davenport, GTM 74, Springer. No cited author or owner matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample (0.1, 1.6, 2.5, 4.5, 4.6, 5.6a, 6.1, 6.3, 7.2, 7.3, 8.2, 8.3, 8.5, 8.6, 9.1): none of it lies in a passage changed since `cf6e843`, so no source locator was checked against its text in this round. Of the sample, 8.3, 8.5, 8.6, 6.3 and 4.5 are cited by the `*Needs:*` line of §8.7 and were checked as headings and, for 8.3, by the computation above.
- Which nine sections the goals held, and so the description's "nine" and "eight", could not be recounted from the repository at this head; the seven folders' changes are as the bullets say.

## Source issues

- none

## For the human reviewers

- none
