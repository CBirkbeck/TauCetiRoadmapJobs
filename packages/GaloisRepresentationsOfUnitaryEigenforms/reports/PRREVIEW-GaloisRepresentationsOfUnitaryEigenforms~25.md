# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #4656 at a7a9df2)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `ffd6ddd`. The change repoints the two citations of the crystalline comparison-map predicate from PadicPeriodRings §4.3 to the sections that hold it after this pull request renumbers that roadmap; both were resolved against PadicPeriodRings and CrystallineRepresentationsAndKisinModules at this head, and the predicate's text there is word for word what the old §4.3 had, so no statement of this roadmap changes. Accepted, with no finding; one small correction (the description does not order this pull request against #3533, which edits the same lines) and one format note, neither blocking. One fact about the roadmap's goal source is left for the human reviewers; it is not touched by this change.

## C01 — The description does not say how this pull request is ordered against #3533, which changes the same two lines and still cites PadicPeriodRings §4.3

Whichever of the two merges second will conflict in this README, and if #3533 is rebased by keeping its own text the citation points at a section that no longer holds the predicate (§4.3 at this head is "Completion and the integral logarithmic period"). At the head of #3533 the Conventions sentence reads "PadicPeriodRings §4.3, pulled back along each local datum", and its entry under "Results taken from other roadmaps" reads "(Conventions, 1.3, 10.3, 10.4): PadicPeriodRings §4.3", where this head has "(Conventions, 1.3, 7.3 (iv), 10.3): PadicPeriodRings §7.3". The description's last paragraph names #4172, #4355, #4396, #4628 and #4629 as overlapping, but not #3533.

Adding #3533 to that sentence, with the order (for instance: "#3533 edits the same ShortGRH citations; whichever merges second is rebased and cites PadicPeriodRings §7.3"), would be enough.

## N01 — The same predicate is cited as "§§7.1–7.4" in the Conventions (line 107) and as "§7.3" under "Results taken from other roadmaps" (line 2134)

Both resolve, but the predicate, its potential form and its pull-back along a group over `G_K` are all defined in PadicPeriodRings §7.3 (the pull-back by reference to its §6.1); §§7.1, 7.2 and 7.4 are fixed fields, regularity and the fundamental exact sequence. The Conventions would read more exactly with "§7.3", as CrystallineRepresentationsAndKisinModules §3.1 cites it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions, line 107: "crystalline" is the comparison-map predicate of PadicPeriodRings, cited §§7.1–7.4 | `V = 0`; `V = ℚ_p(1)`; trivial `V = ℚ̄_p`; `V = η`, a finite-order character ramified on inertia | `0→0` iso; `D_cris = K₀·t⁻¹⊗e`, `α` iso as `t` is a unit; `D_cris = K₀⊗ℚ̄_p`, `α` associativity iso; `D_cris(η) = 0`, `α: 0 → B_cris` not iso | predicate is at §7.3 (README lines 665–701 of the supplier); range contains it | N01 |
| "Results taken from other roadmaps", line 2134: predicate at PadicPeriodRings §7.3, through CrystallineRepresentationsAndKisinModules §3.1, equivalence §7.2(g) | same four; `η` over a finite extension trivialising it | §7.3 defines `IsCrystalline` by `α_cris,V` iso and potential crystallinity over one finite extension: `η` not crystalline, potentially crystalline; §3.1 there imports "PadicPeriodRings §7.3's predicate"; §7.2(g) exists and states iso ⇔ `MaxAdmissible` | resolves, statement matches | none |
| Old §4.3 against new §7.3 (supplier text the citation rests on) | paragraphs "Crystallinity by the comparison map" and "Coefficient-field independence" at `ffd6ddd` and at the head | same definition, same hypotheses (no finite dimension, no continuity, no coefficient field); only the internal pointer "§4.2" became "§6.1" | no change of the imported object | none |
| 10.3 (sampled; uses the imported predicate) | its cross-roadmap citations | CrystallineRepresentationsAndKisinModules §7.2 (b), (c), (d), (g), §7.3, §7.4 present at head; PadicHodgeTheory §5.3 "Potentially semistable periods and Fontaine's recipe"; ArithmeticGaloisRepresentations §§2.1, 2.4 present | all resolve; text untouched | none |
| 1.3 "good" / "of finite type" above `ℓ` (affected through the predicate) | `r|_{D_A} = η` as above, along a local datum | not good (not crystalline), of finite type (potentially crystalline); agrees with 10.3 (b) "image of inertia finite / `N = 0`" pattern | consistent with the cited predicate | none |

- Source locators checked against the text: 0; the changed passages carry none, and the sampled sections other than 10.3 lie outside the change and what it affects.
- Library declarations opened: 0; `Suggested.lean` is unchanged and declares nothing (its docstring names each headline as not statable).
- Cross-roadmap citations resolved at this head: 11 (PadicPeriodRings §§6.1, 7.1–7.4, 7.3; CrystallineRepresentationsAndKisinModules §§3.1, 7.2(b)(c)(d)(g), 7.3, 7.4; PadicHodgeTheory §5.3; ArithmeticGaloisRepresentations §§2.1, 2.4, 5.1).
- Record against the merge base: 10 layers at `ffd6ddd`, 10 at the head, no heading removed or retitled, no Lean declaration changed.
- Automatic checks: all passed. Dependency check output: `depcheck: 52 roadmaps, 237 edges, 0 problem(s)` (no UPWARD or CYCLE line).
- Elaboration of `Suggested.lean`: no output, exit 0 (no declaration, hence no `sorry` warning; the `#check @name` comparison has nothing to compare).
- Changes outside the folder: all under `TauCetiRoadmap/` in the folders named as the pull request's own; the ShortGRH family index is unchanged.
- Downstream use: not rerun (a review of the change; no statement, headline or supplier interface changes).

Overlap check: read CongruencesOfTwistedThetaLifts, ShortGRH (the family index), BaseChangeAndGaloisRepresentationsForUnitaryGroups; nothing shared (the first cites this roadmap's §§1.3, 10.2–10.4, 10.7 as a consumer; the third owns the standard-theory `r_{ℓ,ι}(π)` that Layer 10 here cites; the crystalline predicate is owned by PadicPeriodRings §7.3 and only imported here).

Source independence: 2 passages compared (changed passages only) with 0 sources, none shared: both are citations of another roadmap, with no source wording; largest share of locators and the comparison of contents not recomputed, since the change adds, removes or reorders no layer.

Research link: The roadmap constructs `ℓ`-adic Galois representations of eigenforms on definite unitary groups and compares them (Layer 10) with the standard theory of Clozel–Harris–Taylor (2008), Shin (2011), Chenevier–Harris (2013) and Barnet-Lamb–Gee–Geraghty–Taylor (2014); rests on the README's summary and reference list, not on a source read here.

## Not verifiable

- none (the changed passages cite no source text).

## Source issues

- none

## For the human reviewers

- Scope: the README's goal source `[ShortProof]` is a public Lean repository (its References, first entry) for a proof of the Riemann hypothesis for Dirichlet `L`-functions, not a refereed publication; this was already so on `main` and the change does not touch it.
