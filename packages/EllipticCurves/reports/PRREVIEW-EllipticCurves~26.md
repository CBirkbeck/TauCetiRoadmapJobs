# Review of EllipticCurves (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of one changed line since `70f8b4d`: `metadata.toml` gains `core = true`, which the merge of `main` brought in and which is right for a number-theory roadmap; `README.md` and `Suggested.lean` are unchanged. The previous review had no finding, the cross-roadmap citations still resolve after the merge, and the description still describes this folder's change. No finding and no small correction; three format notes on untouched text are carried over, none blocking. The questions for the human reviewers are carried over.

## N01 — Untouched text: `README.md`, the heading of §1.3 (line 381)

The heading still ends "and the degree form", while the quadratic form is §1.12. "The standard isogenies, the hom-group, and the degree" would read more truly. An offer; the id stays.

## N02 — Untouched text: `README.md`, §1.12 (line 695)

The trace of `y² = x³ − x` over `𝔽₃` is written `a₃ = 0`, but Layer 3 reserves `a₃` for a Weierstrass coefficient and writes the trace `a_q`. Writing `a_3` would remove the clash.

## N03 — Untouched text: `README.md`, Exact supplier contracts

§7.1's *Needs:* line cites ProfiniteCohomology Layers 2, 3, 4 and 10, but the contracts have `### From` subsections only for Mathlib, Tau Ceti and AlgebraicCurves. A `From TauCetiRoadmap.ProfiniteCohomology` subsection would complete the list.

## Previous findings

The previous review read `70f8b4d` and had no finding (no R item). Its other remarks:

- N01, N02, N03: not repaired, untouched text. Written again above.

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `metadata.toml`, `core = true` (the changed line) | the topic and what the roadmap builds, against the core areas | `topic = "math.NT"`; the layers build isogenies, Hasse, Mordell–Weil, Selmer groups: number theory, a core area; the file equals `main`'s | correct; not the pull request's own line | none |
| §1.12 Check, trace of `y² = x³ − x` over `𝔽₃` (cited by N02) | `x = 0, 1, 2` | `x³ − x = 0, 0, 6 ≡ 0`: one `y` each, 3 affine points, 4 with `O`; trace `3 + 1 − 4 = 0`; `0² ≤ 4·3` | holds | none |
| `bsdQuotient_eq_of_isogeny` (§7.2, `Suggested.lean` line 38) | elaborated type at this head against §7.2 | binders: `E₁ E₂ : WeierstrassCurve ℚ`, both `IsElliptic`, both `Finite sha`, `φ : TauCeti.Isogeny E₁.toAffine E₂.toAffine`; conclusion `E₁.bsdQuotient = E₂.bsdQuotient`; pins unchanged (`f98bd9c`, `9a422c5`) | agrees with §7.2 | none |
| Description, "EllipticCurves: 3 → 6, 4.5a → 7, 4.5b → 6, 8 → 7" and "EllipticCurves Layer 5" left undivided | `####` headings at the head | 6, 7, 6, 7 numbered sections; Layer 5 has none; `Suggested.lean` has 1 declaration | agrees | none |

The rows for the untouched statements stand as in the previous review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.2 | ModularCurvesPartII §1.2 | yes, at this head (`### 1.2 Pointed elliptic uniformization`) | yes, as in the previous review | the merge added only Layer 18 to that README; §§1.1 and 1.2 keep their ids |
| From Mathlib | ModularCurvesPartII §§1.1, 1.2 | yes | yes | unchanged text |
| §7.2 | EllipticCurvePeriodsAndModularParametrizations §§2.5, 3.6 | yes (`### 2.5 The global period`, `### 3.6 The BSD quotient over K …`) | yes | that README is unchanged since `70f8b4d` |

No section of this folder changed, so no *Needs:* citation is new; the rows re-resolve the citations whose supplier text moved with the merge of `main`.

- Source locators: the change adds none and removes none; the seeded sample ("No schemes", "Out of scope", "Complex uniformisation", "Already in Tau Ceti", "Pinned sources") falls in no changed passage.
- Library declarations: none newly cited; the pins are those of the previous review.
- Dependency check: `depcheck: 104 roadmaps, 481 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/EllipticCurves/Suggested.lean`: one `sorry` warning (line 38), no error.
- Automatic checks: all passed at this head.
- Overlaps: no other open pull request changes this folder now; none drops an id this README cites, and this pull request drops none.
- Filed text: none found.

Overlap check: read EllipticCurvePeriodsAndModularParametrizations, HyperellipticCurves and EffectiveDiophantineMethods as in the previous review; nothing shared with the changed line. Complex uniformisation is ModularCurvesPartII §1.2's and the general-`K` period and BSD factor are EllipticCurvePeriodsAndModularParametrizations §§2.5 and 3.6's; §3.6 (iii)'s mass identity is the deferred D01.

Source independence: changed passages only. The change is one line of `metadata.toml`; 0 passages were there to compare with 0 sources, none shared. The largest share of the README's locators is AEC's, about 50 of about 85, and its text could not be read. No layer is added, removed or reordered, so contents were not compared.

Research link: Layer 3 is Hasse's bound (Hasse 1936) through the degree form; Layer 7 is Cassels' isogeny invariance of the BSD quotient (Cassels 1965; Milne, ADT I.7.3); Layer 8 states Szpiro and abc with the Frey-curve implications. SelmerIwasawaCohomology and EulerSystemsAndKolyvaginSystems consume Layer 7. Rests on the README's overview and references.

Scope: mainstream mathematics — Silverman, AEC (Springer GTM 106, 2009) and ATAEC (Springer GTM 151, 1994); Cassels, J. reine angew. Math. 217 (1965); Milne, ADT (Academic Press 1986, read from the second edition's imprint page); BHKSSW, LMS J. Comput. Math. 19 (2016). The others as the README's references give them; none is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made at this head, so the kinds the pull request's record file gives for this folder's sections were not checked.
- AEC and ATAEC (Silverman) are not among the readable sources. The change adds no locator to them.
- "Pinned sources" (Provenance) and "No schemes": the external repositories and Mathlib pull requests they name were not opened. Both passages are untouched.
- The description's tree-wide counts (READMEs, `Suggested.lean` files, fingerprint kinds) were not recomputed for this folder's review.

## Source issues

- none

## For the human reviewers

- Not tested: AEC holds most of the README's locators (about 50 of about 85) and could not be read, so the wording and contents comparisons were not made against its text.
- Scope: the headings of Layers 1 to 7 carry AEC chapter numbers, for example "(AEC V.1)" on Layer 3. None of the 26 headings this pull request adds names a source.
- Licence: the provenance section takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision and no stated licence. This change leaves it untouched.
