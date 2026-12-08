# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #4656 at 97abea8)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `0898baf`. The two changed lines repoint the citation of the crystalline comparison-map predicate from PadicPeriodRings §4.3 to §7.3, in the Conventions and in "Results taken from other roadmaps"; §7.3 at this head carries, word for word in its mathematics, the definition that §4.3 of `main` carried (the predicate, its potential form, its pull-back along a group over `G_K`, and coefficient-field independence), so no statement of this roadmap changes. The untouched passages that use the predicate (1.3, 10.3, 10.4) and every citation of a supplier this pull request edits were resolved at this head. Accepted, with no finding, no small correction and no format note; one fact about the goal source is left for the human reviewers, as before.

## Previous findings

- The previous report (of `30a5c54`) had no finding, no small correction and no format note; nothing to repair. The text of this folder differs from the head it read only by what the merge of `main` brought in; against the merge base the change is the same two repointed citations.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: "crystalline" is the comparison-map predicate of PadicPeriodRings §7.3, pulled back as in CrystallineRepresentationsAndKisinModules §3.1; "potentially crystalline" over one finite extension | `V = 0`; `V = ℚ_p(1)`; trivial `V = ℚ̄_p`; finite-order `η` ramified on inertia | `0 → 0` iso; `D_cris = K₀·t⁻¹⊗e`, `α` iso (`t` a unit of `B_cris`); `D_cris = K₀⊗ℚ̄_p`, `α` associativity iso; `D_cris(η) = 0`, `α: 0 → B_cris` not iso, iso over the splitting field | §7.3 defines exactly this, without finite dimension, continuity or coefficient field; identical to §4.3 at `0898baf` | none |
| "Results taken from other roadmaps": the same predicate at PadicPeriodRings §7.3, imported through CrystallineRepresentationsAndKisinModules §3.1, equivalence with `B_max` criteria at its §3.1 (a) | same four | same values; §3.1 there imports "PadicPeriodRings §7.3's predicate", and (a) states iso of the §7.3 map iff `MaxAdmissible`; for `η`: `Fix(B_max⊗η) = 0` does not span, both sides false | consistent; both citations in this README name one section | none |
| 1.3 (sampled; untouched, uses the predicate): good / finite type above `ℓ` = crystalline / potentially crystalline along every local datum | unramified character; `η` above | unramified: `α` iso, good; `η`: not good, of finite type (iso over a finite extension) | agrees with §7.3's potential form ("one finite extension of `K`, or its inverse-image subgroup in `Γ`") | none |
| 10.3 (b) (sampled; untouched): `ℚ̄_ℓⁿ` crystalline iff a finite model `V_C` is | `V_C` = trivial line, `C = ℚ_ℓ` | `V_C`: `α` iso; `ℚ̄_ℓ = V_C⊗ℚ̄_ℓ`: associativity iso; matches §7.3's scalar-extension theorem for `ℚ_p ⊆ E ⊆ E′`, neither finite | consistent | none |

- Source locators checked against the text: 0. The changed passages carry none; the other sampled targets (2.2, 3.3, 4.3, 4.5, 5.2, 5.5, 5.10, 6.4, 7.2, 9.2, 9.3, 10.7) lie in untouched text the change does not affect and were not re-read.
- Library declarations opened: 0; `Suggested.lean` is unchanged, declares nothing and its docstring names each headline as not statable with the missing carrier.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §7.3 ("Comparison-isomorphism predicates, implications and coefficient independence"); CrystallineRepresentationsAndKisinModules §3.1 and §3.1 (a); and, for the suppliers this pull request edits that this README cites, the headings PadicHodgeTheory §§3.3–3.5, 4.4, 5.3 and ArithmeticGaloisRepresentations §§2.1, 2.4, 5.1 (present, subjects unchanged; the pull request changes no heading in PadicHodgeTheory, ArithmeticGaloisRepresentations, SelmerIwasawaCohomology or the four ShortGRH siblings it edits).
- No other citation of PadicPeriodRings, direct or by back-reference ("its §x", "§x there"), occurs in this folder: the two changed lines are the only ones.
- Record against the merge base: no layer, heading, item or Lean declaration added, removed or retitled.
- Automatic checks: all passed. Dependency check: `depcheck: 47 roadmaps, 183 edges, 0 problem(s)` (no UPWARD or CYCLE line).
- Elaboration of `Suggested.lean`: no output, exit 0 (no declaration, so no `sorry` warning and nothing for the `#check @name` comparison or the one-tactic probe).
- Changes outside the folder: none beyond the folders named as the pull request's own; the ShortGRH family index files are unchanged. Pull request's text: nothing it says of this folder is contradicted by the head; its correspondence table gives "§4.3, comparison-isomorphism predicates and implications → §7.3", which is the repointing made here.

Overlap check: read CongruencesOfTwistedThetaLifts, ShortGRH (the family index), BaseChangeAndGaloisRepresentationsForUnitaryGroups; nothing shared (the first consumes this roadmap; the third owns the standard-theory representations that Layer 10 compares with; the crystalline predicate is owned by PadicPeriodRings §7.3 and only imported here). The two other open pull requests that conflict with this one do so in other folders, not in this one.

Source independence: 2 passages compared (changed passages only) with 0 sources, none shared: both are citations of another roadmap and carry no source wording; largest share of locators and the comparison of contents not recomputed, since the change adds, removes or reorders no layer.

Research link: The roadmap constructs `ℓ`-adic Galois representations of eigenforms on definite unitary groups and compares them (Layer 10) with the standard theory of Clozel–Harris–Taylor (2008), Chenevier–Harris (2013) and Barnet-Lamb–Gee–Geraghty–Taylor (2014); rests on the README's summary and reference list, not on a source read here.

## Not verifiable

- none (the changed passages cite no source text).

## Source issues

- none

## For the human reviewers

- Decision applied: the new section numbers of PadicPeriodRings stand; this folder's two citations were checked to point, under the new numbering, at the section (§7.3) that states the predicate, and nothing else in the folder changes.
- Scope: the README's goal source `[ShortProof]` is a public Lean repository (References, first entry) for a proof of the Riemann hypothesis for Dirichlet `L`-functions, not a refereed publication; this is so on `main` and the change does not touch it.
