# Review of EllipticCurveModularity (pull request #4629 at ff00df2)
**Verdict:** accepted

**Summary.** An incremental re-review of the 79 lines changed since `7bbc75a`: Layer R29.4 is divided into §§R29.4.1–R29.4.4 with a *Needs:* paragraph each, §R29.3.3 cites the conductor as §R29.4.2, and the 37a1 Check moves from §R29.3.2 to §R29.4.3. Every cited supplier section exists and bears on its use, the stated needs have no cycle, the moved Check is true as recomputed, and the file elaborates. There is no finding. Three small corrections (one carried, on the description; two on lists of another roadmap's sections written without a sign) and five format notes remain, none blocking; nothing is left for the human reviewers to decide.

## C01 — The description's entry for this roadmap does not say that the supplier contracts and the docstring were corrected

The description's opening paragraph says "Text is moved, not rewritten, except the *Needs:* paragraphs and what the entries below name", and the entry "EllipticCurveModularity: R29.1 → 4, R29.3 → 5, R29.4 → 4. …" names the conductor citation of §R29.3.3, the moved 37a1 Check and the change of `Suggested.lean` to `WeierstrassCurve.IsNewformOf`. At this head the folder also differs from `main` in "Exact supplier contracts", in the source paragraph of "Quadratic base change factorization" and in the module docstring, so a reader of the entry takes those passages for main's.

A sentence at the end of the entry would do: "Some library references are also corrected: the supplier contracts and the docstring of `Suggested.lean` say "the pinned Mathlib and Tau Ceti" in place of two superseded commits; the contracts name `TauCeti.normCoeff_eq_sum_absNormFiber`, `Newforms/StrongMultiplicityOne/Basic.lean` and `EllipticCurve/LFunction/Basic.lean` (the last also in Layer R29.6); and the docstring says that Tau Ceti also has a lower-numbering Artin conductor for representations of a group acting on a local ring."

## C02 — The Dependencies of Layer R29.1 list two sections of AbelianSchemesAndArithmeticModuli with no sign, so the second can be lost as a supplier edge

In the Dependencies paragraph of Layer R29.1 (line 344), which this pull request rewrote around it, "AbelianSchemesAndArithmeticModuli A0.2 and A1.6" names the roadmap and then two ids with no `§§`. A reader of *Needs:* lines that is not sure whose `A1.6` is drops it as soon as this roadmap has a section of that number, and the edge to that section is then missing from the schedule with nothing to show it. Both sections exist in the supplier ("A0.2 Field and elliptic boundaries", "A1.6 Relative elliptic equivalence"), and this roadmap has no section so numbered today.

Writing "AbelianSchemesAndArithmeticModuli §§A0.2 and A1.6" settles it.

## C03 — Untouched text: README lines 211 and 1480 have the same unsigned lists

The *Needs:* paragraph of §R29.1.1 (line 211, "AbelianSchemesAndArithmeticModuli A0.2 and A1.6") and the Dependencies of Layer R29.5 (line 1480, "AbelianSchemesAndArithmeticModuli A4.1 and A6.5") are written as in C02; "A4.1 The integral Tate module" and "A6.5 Poincaré complete reducibility" exist in the supplier. The same repair applies: `§§A0.2 and A1.6`, `§§A4.1 and A6.5`.

## N01 — The attachment headlines keep the prefix `IsNewformOf.` in the roadmap's namespace

`IsNewformOf.coeff_int`, `IsNewformOf.localPolynomial_eq`, `IsNewformOf.coeff_eq` and `IsNewformOf.exists_entire_completed_LSeries` are `TauCetiRoadmap.EllipticCurveModularity.IsNewformOf.*`, while their hypothesis is a `WeierstrassCurve.IsNewformOf`, so `h.coeff_int` does not resolve; the README still writes `IsNewformOf E F` (line 465) for the predicate the *In Tau Ceti:* line of §R29.3.2 names in full. A clause at line 465 saying that this is Tau Ceti's `WeierstrassCurve.IsNewformOf` would do.

## N02 — Untouched text: three links into ModularForms point at headings that no longer exist

README lines 492, 583 and 1387: the anchors `#layer-5-strong-multiplicity-one-and-the-eigenform-characterization`, `#layer-8g-galois-stability-the-character-field-and-rationality` and `#layer-7-l-functions` match no ModularForms heading.

## N03 — Untouched text: "Scope and ownership" names a consumer that is not a roadmap

README line 1621, "EllipticCurves Layer 7 and RankZeroOneBSD": the roadmap on `main` is RankZeroOneBSDPartII.

## N04 — The Dependencies of Layer R29.4 still cite the whole of Layer R29.3, which now needs §R29.4.2

Line 882 says "Layer R29.3 attachment and rationality", while the sections of the layer need §§R29.3.2 and R29.3.4 only (lines 703 and 870) and the Dependencies of Layer R29.3 (line 649) need §R29.4.2. Read layer by layer the two need each other; section by section there is no loop. "§§R29.3.2 and R29.3.4" in line 882 would say what the sections say. The same paragraph lists ArithmeticGaloisRepresentations §§3.1–3.6, ModularCurvesPartII §§16.3–16.6 and FaltingsFinitenessAndIsogenyTheorems §R28.4.7, of which the sections' own *Needs:* name only §3.3, §16.3 and §§R28.4.5–R28.4.6.

## N05 — Two remarks stand inside the *Needs:* paragraph of the Dependencies of Layer R29.3

Line 649, "§R29.4.2 (which uses nothing of R29.3)", and line 654, "Attachment uniqueness and rationality use only the attached-form hypothesis", are remarks, and every sentence of a *Needs:* paragraph is read as a need. They would stand as a sentence of prose after the paragraph.

## Previous findings

The previous report had no finding (R); its small correction and format notes are accounted for here.

- C01 (previous) — not repaired: the entry now reads "R29.1 → 4, R29.3 → 5, R29.4 → 4. R29.3.3 needs only the conductor … which unfolds to the same predicate" and still names no library reference; carried as C01.
- N01 (previous) — not repaired: the four theorems keep the prefix; carried as N01.
- N02 (previous) — not repaired: the three anchors stand at lines 492, 583 and 1387; carried as N02.
- N03 (previous) — not repaired: "consumers include EllipticCurves Layer 7 and RankZeroOneBSD" (line 1621); carried as N03.
- N04 (previous) — repaired: "### R29.4.2 The conductor and its semistable comparison"; §R29.3.3 needs "§R29.4.2 for `N_E`", §R29.3.2 no longer needs R29.4, and the 37a1 Check is in §R29.4.3. The repair leaves N04 and N05 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Check of §R29.4.3 (moved): no level-11 newform is attached to 37a1 | points of `y²+y=x³−x` and of 11a3 `y²+y=x³−x²` over 𝔽₃ | 37a1: 2+2+2+1 = 7 points, `a₃ = 4−7 = −3`; 11a3: 2+2+0+1 = 5 points, `a₃ = −1`; conductors 37 ≠ 11 | true; one differing prime is rightly called insufficient, the level theorem decides | none |
| §R29.4.3, `M = N_E` (now with its own *Needs:*) | 11a1; `y²=x³−x`; ℓ equal to the first auxiliary prime | `v₁₁`: 1 on both sides; `N = 32 = 2⁵`, `dim S₂(Γ₀(32)) = 1`; ℓ = r₁ handled by r₂ ≠ r₁, needing §R29.4.1 for every r | holds; needs are §§R29.4.1–R29.4.2 as the route uses | none |
| §R29.4.2, Conductor specialization (sampled; id and *Needs:* added) | 11a1, 37a1, `y²=x³−x` | `Δ = −11⁵`, N = 11; `Δ = 37`, N = 37; `Δ = 64`, N = 32 against bad-prime product 2 | Checks true; the section needs nothing of R29.3, as line 649 says | none |
| Needs among §§R29.3.2–R29.4.4 (changed) | every stated edge inside the two layers | R29.3.3→R29.4.2; R29.3.4→R29.3.2; R29.4.1→R29.3.2, R29.3.4; R29.4.3→R29.4.1, R29.4.2; R29.4.4→R29.3.4, R29.4.1, R29.4.3; R29.4.2→none | acyclic: order R29.3.2, R29.3.4, R29.4.2, R29.3.3, R29.4.1, R29.4.3, R29.4.4 | none |
| §R29.4.4, bad factors (now with its own *Needs:*) | ℓ = 11 for 11a1, ℓ = 37 for 37a1, ℓ = 2 for `y²=x³−x` | `1−T` (split); `c₄ = 48` unit, `−c₆ = 216 ≡ 31 (mod 37)`, 31 a nonsquare, so `1+T`; additive, 1 | agree with NeronModelsAndSemistableAbelianVarieties §5.3i, which the new *Needs:* cites | none |

The rows of the previous review, of `7bbc75a`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| R29.3.2 | ModularForms Layer 5 | yes, "Layer 5: cross-level strong multiplicity one", §5.1 "Arbitrary levels and finitely many exceptional primes" | yes | equal `a_p` off a finite set gives N = M, equal characters and equal forms: the uniqueness across levels |
| R29.3.3 | EllipticCurveModularityTotallyReal §§4.2 and 4.4 | yes: "4.2 All coefficient primes and all finite places", "4.4 The endpoint" | yes | §4.4 gives `π_E` for K = ℚ and every E, trivial central character, rational eigenvalues and exact level; §4.2 the local statements |
| R29.3.3 | GL2AutomorphicRepresentationsAndTransfer §§R16.6.1–R16.6.2 | yes: "R16.6.1 Primitive newforms and holomorphic cuspidal classes", "R16.6.2 The complete level and Hecke dictionary" | yes | newform ↔ cuspidal class of conductor N, and the Hecke polynomial comparison at p ∤ N |
| R29.3.3 | AutomorphicGaloisRepresentations §3.10 | yes, "3.10 The unrestricted Hilbert constructor" | yes | `ρ_{π,λ}` for every π of type `(k,w)`, with agreement with the classical `M_f` |
| R29.3.3 | NeronModelsAndSemistableAbelianVarieties §5.3a | yes, "5.3a The elliptic conductor exponent" | yes | with §R29.4.2 of this roadmap for `N_E` |
| R29.4.1 | ArithmeticGaloisRepresentations §§5.3 and 6.1–6.3 | yes: "5.3 Recognition on a dense subset", "6.1 The Tate module", "6.2 Weil pairing and determinant", "6.3 The Tate curve and local Euler factors" | yes | read by heading and opening statement |
| R29.4.1 | FaltingsFinitenessAndIsogenyTheorems §§R28.4.5–R28.4.6 and R28.6.2 | yes: semisimplicity and Tate conjecture for endomorphisms, for homomorphisms; semisimplicity for an elliptic curve | yes | |
| R29.4.1 | AutomorphicGaloisRepresentations §§1.5 and 6.1 | yes: "1.5 Rank-two newform realisation", "6.1 Weight-two Tate-module decomposition" | yes | |
| R29.4.1 | ModularCurvesPartII §16.3 | yes, "16.3 Tate module and Shimura's dimension theorem" | yes | |
| R29.4.2 | NeronModelsAndSemistableAbelianVarieties §§5.3a and 5.3g | yes; 5.3g "Elliptic conductor values and bounds" | yes | exponent one exactly at multiplicative reduction is in 5.3g |
| R29.4.2 | ArithmeticGaloisRepresentations §§2.1 and 3.3 | yes: "2.1 Decomposition groups", "3.3 Weil–Deligne and global conductors" | yes | |
| R29.4.2 | EllipticCurves Layers 4 and 4.5a, EllipticCurves §8.4 | yes; §4.5a.7 "Semistability"; §8.4 "The Szpiro ratio and the conjecture statements" | yes, as a named milestone | §8.4 names the semistable algorithmic–Artin comparison in its paragraph on which conductor is meant; it gives it no statement of its own |
| R29.4.3 | AutomorphicGaloisRepresentations §6.4 | yes, "6.4 Classical conductors and bad Euler factors" | yes | |
| R29.4.3 | ArithmeticGaloisRepresentations §§6.1–6.3 | yes | yes | |
| R29.4.4 | AutomorphicGaloisRepresentations §6.4 | yes | yes | |
| R29.4.4 | NeronModelsAndSemistableAbelianVarieties §5.3i | yes, "5.3i Comparison with Mathlib's local polynomial" | yes | stated for a number field and `adicCompletionIntegers`, the carriers the transport of this section starts from |
| R29.4.4 | EllipticCurves Layer 4 | yes | yes | local reduction and minimal models |
| R29.4.4 | ModularForms Layer 4 | yes, "Layer 4: primitive associates" | yes, through the layer | ModularForms' table of earlier labels places bad-prime coefficients of newforms under Layer 4, realised in Tau Ceti; its §4.1 alone is the conductor |

- Changed passages: four headings gain the ids R29.4.1–R29.4.4; four new *Needs:* paragraphs; the *Needs:* of §§R29.3.2 and R29.3.3 and the Dependencies of Layer R29.3; the 37a1 Check moved; three source paragraphs reflowed with no word changed. No statement, source or Lean declaration is added or changed; `Suggested.lean` is unchanged since `7bbc75a`.
- Source locators opened (sample "Conductor specialization"): `serre1970` line 255 (n° 2.4, cases b) and c) at lines 266–278); `brumer-kramer` lines 550–558 (§6, the conductor exponent formula that line 569 calls (6.1)); `ddt` line 2151 (Proposition 2.12, on the page after the one whose foot prints 56): 3, all as cited. The sample "Check" is the moved 37a1 Check, recomputed in the table; the other sampled targets lie outside the changed passages.
- Cross-roadmap citations resolved: 14 rows above, all found at this head; AbelianSchemesAndArithmeticModuli A0.2, A1.6, A4.1, A6.5 found (C02, C03).
- Elaboration: `Suggested.lean` gives 12 `sorry` warnings and no error; no `set_option`, no sorry'd data.
- Dependency check: `depcheck: 112 roadmaps, 517 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Pull request text, read at this head: the title and the entry for this roadmap agree with the head (R29.1 → 4, R29.3 → 5, R29.4 → 4; the §R29.4.2 citation; the moved Check; one Lean definition removed) except as C01 says. Every file the pull request changes lies under one of its own roadmap folders or is its fingerprint-change record. `metadata.toml` has `core = true`.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped and none is defined only by an open revision; this pull request drops no id of this roadmap. No layer or item of the README at the merge base is removed or retitled.
- Filed text: none found.

Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AlgebraicModularFormsAndSerreWeights, EllipticCurveModularityTotallyReal; the change adds no object and nothing is owned twice.

Source independence: changed passages only: 5 changed passages (four *Needs:* paragraphs and the moved Check) hold section citations and one worked example in the roadmap's own words; compared with 3 sources (`serre1970`, `brumer-kramer`, `ddt`) at the locators of §R29.4.2, none shared. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline is the modularity theorem for elliptic curves over ℚ with its equivalent forms (newform of level N_E, J₀ quotient, parametrisation, functional equation), as in Serre 1987 §4.6 and Darmon–Diamond–Taylor 2007 §3.6; existence is the `K=ℚ` case of EllipticCurveModularityTotallyReal §4.4. Rests on the README and that supplier's text.

Scope: mainstream mathematics — number theory; the pull request revises a roadmap on main and adds no section, target or source. The attachment relation and the newform formulation are Serre, Duke Math. J. 54 no. 1 (1987), §4.6 (journal and year read from the article's first page); no cited author is the pull request's author; the pinned Tau Ceti already has the predicate.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds the pull request's fingerprint-change record gives to this roadmap's units: no fingerprint report was available for this head, and the kinds were not guessed.
- The counts in the description's opening paragraphs (thirty-nine layers divided, 2468 fingerprints in 86 roadmaps): they concern the whole pull request and were not recounted here.

## Source issues

- none

## For the human reviewers

- none
