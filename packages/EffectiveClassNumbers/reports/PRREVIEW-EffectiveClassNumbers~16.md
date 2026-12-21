# Review of EffectiveClassNumbers (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `79dc593`. Both remarks of the previous report are repaired: the heading of the supplier contract for AutomorphicLFunctionsAndLocalFactors now lists the sections the paragraphs under it consume, and the route of the simple-zero statement in §3.1 cites its two sections once. Accepted: no finding; one small correction (the new heading still omits AL.3.3.3, which §3.1 needs) and no format note; the fingerprint report could not be made, and nothing is left for a human to decide.

## C01 — The supplier-contract heading for AutomorphicLFunctionsAndLocalFactors omits AL.3.3.3, which the growth adapter of §3.1 needs

A reader who takes the heading as the list of what this roadmap consumes from that supplier misses the archimedean input of the finite self-pair growth adapter. The heading (line 1163) lists §§AL.3.2.3, AL.3.6.1–AL.3.6.3, AL.3.9.4, AL.4.2.1, AL.5.3.2 and AL.5.4.2, while the `*Needs:*` line of the adapter (line 672) reads "AL.3.6.1, AL.3.6.2, AL.3.9.4 and AL.3.3.3 (archimedean realization)"; AL.3.3.3 occurs nowhere else in the README, and neither the heading nor the three paragraphs under it mention it. The list in the heading is the one the previous report proposed, so the omission was that report's.

The smallest change is to add the id to the heading ("§§AL.3.2.3, AL.3.3.3, AL.3.6.1–AL.3.6.3, …"), with, if wished, one clause in the first paragraph under it saying that AL.3.3.3 supplies the archimedean realization used by the adapter. The dependency itself is carried by the `*Needs:*` line, so no statement and no edge depends on the heading.

## Previous findings

- C01 — repaired: the heading reads "From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.6.1–AL.3.6.3, AL.3.9.4, AL.4.2.1, AL.5.3.2 and AL.5.4.2"; AL.4.2.3 and AL.5.1.1 are gone. One consumed id is still missing (C01 above).
- N01 — repaired: "by §§AL.3.6.1 and AL.3.6.3 the Rankin–Selberg function is holomorphic on Re w ≥ 2 except for a simple pole at w = 2 and has no zeros there, and ζ(w − 1) …"; the repeated parenthesis is removed.
- N02 — not repaired: untouched text; the EllipticCurves contract heading (line 1125) still lists "Layers 1, 4, 5 and 6" while §2.6 cites Layer 3. Not raised again; outside this pull request's change.

## Verified sound

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1, continuation and the simple zero (line 680) | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes, `#### AL.3.6.1 Continuation and the Rankin–Selberg pole criterion` | yes: Λ(s,π×π∨) has simple poles exactly at 0 and 1 for unitary cuspidal π over a number field | text of the section unchanged since `79dc593` |
| §3.1, same | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes, `#### AL.3.6.3 Rankin–Selberg nonvanishing on the boundary` | yes: L^S has no zeros on Re ≥ 1; poles simple, only at 1+it with π₂ ≅ π₁∨⊗\|det\|^(−it) | unchanged since `79dc593` |
| §3.1, same | AnalyticNumberTheoryPartI §§0.23a and 0.33 | yes, `**§0.23a Higher derivatives of the Gamma remainder.**`, `### 0.33 Zero-free zeta strip and logarithmic bounds` | yes | clause unchanged by the diff |
| §3.1, the Liouville product and its local factors, and the local pair-factor comparison (both untouched by the diff) | EllipticCurveModularity Layer R29.4 | yes, on main (this pull request does not change that folder): `## Layer R29.4: Tate modules, exact conductor and every Euler factor` | yes: A_ℓ(F) = a_ℓ(E) at every prime, ±1 at multiplicative and 0 at additive places, level M = N_E; the comparison keeps the full Weil–Deligne representation, monodromy included | multiplicative p: (1 ∓ X)⁻¹(1 ± X)⁻¹ = (1 − X²)⁻¹, additive: 1, as §3.1 states; the layer has no numbered sections, so the layer is the finest citation |
| §3.1, the local pair-factor comparison (untouched by the diff) | GL2AutomorphicRepresentationsAndTransfer §R16.0.1 | yes, at this pull request's head: `### R16.0.1 The finite-place local Langlands interface`; against main the pull request changes only the form of its supplier citations and adds one prerequisite sentence, no statement | yes, through its API sentence that standard and pair factors equal the Weil–Deligne factors, monodromy included | the section names the GL₂×GL₃ pair comparison explicitly and GL₂×GL₂ only through that API sentence; §3.1 uses its rank-two case |
| Supplier contract heading (line 1163) | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.6.1, AL.3.6.2, AL.3.6.3, AL.3.9.4, AL.4.2.1, AL.5.3.2, AL.5.4.2 | yes, eight `####` headings with these ids | yes: each is consumed by a paragraph under the heading and by a `*Needs:*` line or Dependencies paragraph | AL.3.3.3, consumed at line 672, is not listed: C01 |

**Adversarial table.**

| Statement | Instances tried | Values computed on the two sides | Result; change |
|---|---|---|---|
| §3.1 simple zero, as the changed sentence cites it: "simple pole at w = 2 and no zeros" from AL.3.6.1 and AL.3.6.3 | self-pair π×π∨ on GL₂/ℚ, u = w − 1; pole condition π ≅ π⊗\|det\|^(−it) | central characters give ω = ω·\|·\|^(−2it), so t = 0: one pole on Re u = 1, at u = 1, i.e. w = 2; no zeros on Re u ≥ 1 | agrees; none |
| Ψ_f′(1) = 2·L(Sym² f,2)/∏R_p(1) (same sentence) | Laurent expansion of ζ(2s−1) at s = 1; R_p(1) at multiplicative p = 37 | ζ(2s−1) = 1/(2(s−1)) + γ + …, so slope 2·L(Sym² f,2)/∏R_p(1); R_37(1) = 1 − 1/37 = 36/37 ≠ 0 | agrees; none |
| C01: ids of the heading against ids consumed | AL ids in the README; ids in the heading | README uses 10 ids (AL.3.2.3, 3.3.3, 3.6.1–3.6.3, 3.9.3, 3.9.4, 4.2.1, 5.3.2, 5.4.2); heading has 8; AL.3.9.3 is named in the paragraph as outside the pole case; AL.3.3.3 is in neither | one id missing; C01 |

The rows of the previous review for untouched statements stand as in that review, of `79dc593`.

- Source locators: none re-read; neither changed line carries one, no seeded target lies in a changed passage, and the README flags none as unverified.
- Library declarations opened at the pin: 1 (`riemannZeta_ne_zero_of_one_le_re`, `Mathlib/NumberTheory/LSeries/Nonvanishing.lean`; hypothesis 1 ≤ Re s only).
- Cross-roadmap citations resolved at this head: 10 section ids of AutomorphicLFunctionsAndLocalFactors and 2 of AnalyticNumberTheoryPartI. The pull request's changes to AutomorphicLFunctionsAndLocalFactors since `79dc593` (27 insertions, 15 deletions) touch Dependencies paragraphs and `*Needs:*` lines of other sections, none of the ten cited here.
- Record: no layer, item or Lean declaration removed, renumbered or restated; the six layers at the merge base stand. `metadata.toml` has `core = true`.
- Automatic checks: all pass. Dependency check: `depcheck: 66 roadmaps, 238 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. The supplier-gap check passed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EffectiveClassNumbers/Suggested.lean` gives only "declaration uses `sorry`" warnings (10, one per theorem-level `sorry`); the file is unchanged since `79dc593`, no `set_option`, no `lemma`.
- The pull request's text: title and description unchanged in what they say of this folder; they name no section, headline or declaration of it. The first bullet ("the specific results each roadmap uses") now holds for the heading of line 1163 up to the one id of C01; nothing is removed, no supplier added or dropped.
- Filed text: none found.

Overlap check: read ImaginaryQuadraticClassNumber, AnalyticNumberTheoryPartI, QuadraticCharactersAndReduction (the vocabulary lists; the list by results is empty); nothing shared. The open pull request that divides large layers into sections conflicts with this one only in files of other folders, and the description's merge-order paragraph states the order.

Source independence: 0 passages compared (changed passages only): the two changed lines alter cross-roadmap section ids, not a source's wording. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the headlines are the Goldfeld–Gross–Zagier effective lower bound for class numbers of imaginary quadratic fields in Oesterlé's explicit form (Goldfeld 1977, Gross–Zagier 1986, Oesterlé 1985) and the class-number-three list (Montgomery–Weinberger 1974), using Buhler–Gross–Zagier 1985; rests on the README's Summary and References.

Scope: mainstream mathematics — the revision adds no section, target or source. Headlines: Oesterlé, Astérisque 121–122 (1985); Goldfeld, Astérisque 41–42 (1977); Buhler–Gross–Zagier, Math. Comp. 44 (1985); Montgomery–Weinberger, Acta Arith. 24 (1974), venues read in the texts; Gross–Zagier, Invent. Math. 84 (1986), by citation only.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, because the head conflicts with the branch it merges into, so there is no merge to check; the kinds given in the pull request's record file under `goals/fingerprint-changes/` were not checked.
- The description's bullets on the other folders and its merge-order paragraph concern the rest of the pull request; not checked here.
- O88 (waived) and GZ86 (uncertified) are cited by locator only; the change touches neither.

## Source issues

- none

## For the human reviewers

- none
