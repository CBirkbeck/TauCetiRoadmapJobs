# Review of EllipticCurves (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review of zero changed lines since `ff00df2`: `README.md` and `Suggested.lean` are unchanged, so this round read the pull request's title and description against the head. Every sentence of the description that bears on this folder agrees with it: the section counts, the three dropped Lean headlines that the pinned Tau Ceti proves, the two supplier citations, Layer 5 left undivided, and the tree-wide counts. No finding and no small correction; three format notes on untouched text are carried over, none blocking. The questions for the human reviewers are carried over.

## N01 — Untouched text: `README.md`, the heading of §1.3 (line 381)

The heading still ends "and the degree form", while the quadratic form is §1.12. "The standard isogenies, the hom-group, and the degree" would read more truly. An offer; the id stays.

## N02 — Untouched text: `README.md`, §1.12 (line 695)

The trace of `y² = x³ − x` over `𝔽₃` is written `a₃ = 0`, but Layer 3 reserves `a₃` for a Weierstrass coefficient and writes the trace `a_q`. Writing `a_3` would remove the clash.

## N03 — Untouched text: `README.md`, Exact supplier contracts

§7.1's *Needs:* line cites ProfiniteCohomology Layers 2, 3, 4 and 10, but the contracts have `### From` subsections only for Mathlib, Tau Ceti and AlgebraicCurves. A `From TauCetiRoadmap.ProfiniteCohomology` subsection would complete the list.

## Previous findings

The previous review read `ff00df2` and had no finding (no R item). Its other remarks:

- N01, N02, N03: not repaired, untouched text. Written again above.

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: "EllipticCurves: 3 → 6, 4.5a → 7, 4.5b → 6, 8 → 7" | the `####` headings of each layer at the head | 3.1–3.6 (6); 4.5a.1–4.5a.7 (7); 4.5b.1–4.5b.6 (6); 8.1–8.7 (7); 26 headings added, 0 removed, 12 layers kept | agrees | none |
| Description: "`Suggested.lean` drops the three headlines that the pinned Tau Ceti proves … and keeps Cassels' theorem" | the three declarations opened at the pin; the classical Nagell–Lutz form on `y² = x³ + 1` | `TauCeti.tateUniformization_bijective`, `tateUniformization_mul`, `WeierstrassCurve.lutz_nagell_sharp`, `TauCeti.Isogeny.LFunction_eq`: proved, no `sorry`. `(A,B) = (0,1)`: `(2,3)`: `9 ∣ 27`; `(0,1)`: `1 ∣ 27`; `(−1,0)`: `y = 0` | agrees; file has 1 declaration | none |
| Description: complex uniformisation cited to ModularCurvesPartII §1.2; period and BSD factor to EllipticCurvePeriodsAndModularParametrizations §§2.5, 3.6 | the cited headings on `main` and at this head | `### 1.2 Pointed elliptic uniformization`; `### 2.5 The global period`; `### 3.6 The BSD quotient over K and the analytic order of Ш`; cited in §7.2, Scope, From Mathlib | agrees | none |
| Description: "EllipticCurves Layer 5" among the undivided layers of more than 8,000 characters | sizes of this README's layers without numbered sections | Layer 5: 12,145 characters, no numbered section. Layers 0, 0.5, 2, 6: 7,716, 3,166, 7,043, 7,877, all under 8,000 | agrees; no other layer of this folder is owed a mention | none |
| Description: "2469 sections in 86 roadmaps … 2421 editorial and 48 strengthened"; "91 READMEs and 15 `Suggested.lean` files" | the record file summed; the diff against the merge base counted | editorial: 85 roadmap entries summing to 2421; strengthened: 48 entries; 2469; 86 distinct roadmaps; 91 READMEs, 15 Lean files, plus the record file | agrees | none |
| Description: "PadicDifferentialEquationsAndRigidCohomology … §RD.7.11 needs EllipticCurves §3.3" | §3.3 at this head | `#### 3.3 The ordinary/supersingular dichotomy`; that roadmap cites it for supersingular iff `p ∣ a` | resolves | none |
| §7.2 Check, period of `y² = x³ − x` (in the section the kept headline belongs to) | the lemniscate integral | `∫₁^∞ dx/√(x³ − x) = ϖ = 2.62206`; two components, `Ω = 2ϖ = 5.24412` | holds | none |
| `bsdQuotient_eq_of_isogeny` (§7.2) | elaborated at this head against §7.2 | `E₁ E₂ : WeierstrassCurve ℚ`, both `IsElliptic`, both `Finite sha`, `φ : TauCeti.Isogeny E₁.toAffine E₂.toAffine`; conclusion `E₁.bsdQuotient = E₂.bsdQuotient` | agrees with §7.2 | none |

The rows for the untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.2 (prose) | ModularCurvesPartII §1.2 | yes, on `main` and at this head | yes | unchanged since `ff00df2` |
| §7.2 (prose) | EllipticCurvePeriodsAndModularParametrizations §§2.5, 3.6 | yes | yes | unchanged since `ff00df2` |

No section of this folder changed, so no *Needs:* citation is new.

- Source locators: the change adds none and removes none; the seeded sample ("No schemes", "Out of scope", "Complex uniformisation", "Already in Tau Ceti", "Pinned sources") falls in no changed passage.
- Library declarations opened at the pin: 5 (`tateUniformization_bijective` in `TateCurve/Surjectivity.lean`, `tateUniformization_mul` in `TateCurve/Homomorphism.lean`, `lutz_nagell_sharp` in `DivisionPolynomial/ShortNagellLutz.lean`, `Isogeny.LFunction_eq` and `Isogeny.localEulerFactor_eq_of_localField` in `LFunction/Isogeny.lean`).
- Cross-roadmap citations resolved: 4 (ModularCurvesPartII §§1.1, 1.2; EllipticCurvePeriodsAndModularParametrizations §§2.5, 3.6), plus the inbound citation of §3.3.
- Dependency check: `depcheck: 157 roadmaps, 1028 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/EllipticCurves/Suggested.lean`: one `sorry` warning (line 38), no error.
- Automatic checks: all passed at this head. `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Overlaps: one other open pull request (#6810) changes this folder and merges cleanly with this one; none drops an id this README cites, and this pull request drops none.
- Filed text: none found.

Overlap check: read EllipticCurvePeriodsAndModularParametrizations, HyperellipticCurves and EffectiveDiophantineMethods as in the previous review; nothing shared with a changed passage (there is none). Complex uniformisation is ModularCurvesPartII §1.2's and the general-`K` period and BSD factor are EllipticCurvePeriodsAndModularParametrizations §§2.5 and 3.6's; §3.6 (iii)'s mass identity is the deferred D01.

Source independence: changed passages only. The folder did not change; 0 passages were there to compare with 0 sources, none shared. The largest share of the README's locators is AEC's, about 50 of about 85, and its text could not be read. No layer is added, removed or reordered, so contents were not compared.

Research link: Layer 3 is Hasse's bound (Hasse 1936) through the degree form; Layer 7 is Cassels' isogeny invariance of the BSD quotient (Cassels 1965; Milne, ADT I.7.3); Layer 8 states Szpiro and abc with the Frey-curve implications. SelmerIwasawaCohomology and EulerSystemsAndKolyvaginSystems consume Layer 7. Rests on the README's overview and references.

Scope: mainstream mathematics — Silverman, AEC (Springer GTM 106, 2009) and ATAEC (Springer GTM 151, 1994); Cassels, J. reine angew. Math. 217 (1965); Milne, ADT (Academic Press 1986, read from the second edition's imprint page); BHKSSW, LMS J. Comput. Math. 19 (2016). The others as the README's references give them; none is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made at this head, which conflicts with the branch it merges into (in three other folders' READMEs, none in this folder), so the kinds the pull request's record file gives for this folder's sections were not checked.
- AEC and ATAEC (Silverman) are not among the readable sources. The change adds no locator to them.
- "Pinned sources" (Provenance) and "No schemes": the external repositories and Mathlib pull requests they name were not opened. Both passages are untouched.
- The description's entries for the other roadmap folders were not read against those folders: each has a review of its own.

## Source issues

- none

## For the human reviewers

- Not tested: AEC holds most of the README's locators (about 50 of about 85) and could not be read, so the wording and contents comparisons were not made against its text.
- Scope: the headings of Layers 1 to 7 carry AEC chapter numbers, for example "(AEC V.1)" on Layer 3. None of the 26 headings this pull request adds names a source.
- Licence: the provenance section takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision and no stated licence. This change leaves it untouched.
