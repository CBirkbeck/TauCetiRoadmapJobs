# Review of EffectiveClassNumbers (pull request #7284 at 79dc593)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `7bd4391`. Both changed lines of `README.md` were read against AutomorphicLFunctionsAndLocalFactors at this head, with the title and description: the proof route of the simple-zero statement in §3.1 now cites §§AL.3.6.1 and AL.3.6.3, which state what it uses. Accepted: no finding; one small correction (the new heading of the supplier contract names two sections the roadmap does not use and omits six it does) and two format notes, none blocking; nothing for a human to decide.

## C01 — The new heading of the supplier contract names AL.4.2.3 and AL.5.1.1, which this roadmap uses nowhere, and omits six sections the paragraphs under it consume

A reader who takes the heading as the list of what is consumed looks for exterior-power factors and finite Euler corrections that the roadmap never calls on, and misses the functional equation, the pair factor, the convention transport and the central sign that it does. The heading (line 1163) reads "From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors, §§AL.3.6.1, AL.3.6.3, AL.4.2.3 and AL.5.1.1". Neither AL.4.2.3 (exterior-power factors after an established transfer) nor AL.5.1.1 (finite Euler corrections at critical points) occurs anywhere else in the README. The three paragraphs under the heading consume AL.3.2.3, AL.3.6.1, AL.3.6.2, AL.3.6.3, AL.3.9.4 (and AL.3.9.3 only outside the pole case), AL.4.2.1, AL.5.3.2 and AL.5.4.2, the same set as the Dependencies of Layers 2 and 3 (lines 643 and 785) and the scope bullet (line 1071). The description's first bullet ("the specific results each roadmap uses") therefore does not hold for this heading.

The smallest change is the heading alone: "From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors, §§AL.3.2.3, AL.3.6.1–AL.3.6.3, AL.3.9.4, AL.4.2.1, AL.5.3.2 and AL.5.4.2". No statement and no `*Needs:*` line depends on the heading, so nothing else changes.

## N01 — The changed sentence of §3.1 now cites the two sections twice

After the change the route reads "by §§AL.3.6.1 and AL.3.6.3 the Rankin–Selberg function is holomorphic … and has no zeros there (AL.3.6.1, AL.3.6.3)" (line 680). The parenthesis repeated nothing while the opener was "by AL.3"; it can now go.

## N02 — Untouched text: `README.md`, the supplier contract for EllipticCurves (line 1125), does not list Layer 3

The heading reads "Layers 1, 4, 5 and 6", while the tail bound of §2.6 (line 504) cites "Hasse, EllipticCurves Layer 3" and the Dependencies of Layer 2 name "Layers 1 and 3–6". One clause for the Hasse bound would close it, in a separate pull request.

## Previous findings

The previous report read this folder at the head of another pull request and had no finding. Its three format notes concern lines 502, 504 and 1125, which this pull request does not touch; its N02 still holds at this head and is N02 above, and its N01 and N03 refer to citations ("EllipticCurves §3.4", "§R29.3.5") that exist only at that other head.

## Verified sound

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1, continuation and the simple zero (line 680) | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes, `#### AL.3.6.1 Continuation and the Rankin–Selberg pole criterion` | yes: Λ(s,π×π∨) has simple poles exactly at 0 and 1, for unitary cuspidal π over a number field | u = w − 1 puts the pole at w = 2 |
| §3.1, same | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes, `#### AL.3.6.3 Rankin–Selberg nonvanishing on the boundary` | yes: L^S has no zeros on Re ≥ 1, poles simple, only at 1+it with π ≅ π⊗\|det\|^(−it) | partial function; the bad finite factors are handled by §3.1's local corrections |
| §3.1, same | AnalyticNumberTheoryPartI §§0.23a and 0.33 | yes, `**§0.23a Higher derivatives of the Gamma remainder.**`, `### 0.33 Zero-free zeta strip and logarithmic bounds` | yes: Gamma remainder bounds on sectors; bounds for 1/ζ near Re = 1 | clause unchanged by the diff |
| §3.1, the Liouville product and its local factors (line 655) and the local pair-factor comparison (line 670); both paragraphs untouched by the diff | EllipticCurveModularity Layer R29.4 | yes, on main: `## Layer R29.4: Tate modules, exact conductor and every Euler factor` | yes: A_ℓ(F) = a_ℓ(E) at every prime, ±1 at multiplicative and 0 at additive places, level M = N_E; the comparison keeps the full Weil–Deligne representation, monodromy included | multiplicative p: (1 ∓ X)⁻¹(1 ± X)⁻¹ = (1 − X²)⁻¹, additive: 1, as line 655 states; the layer is not divided into numbered sections, so the layer is the finest citation |
| §3.1, the local pair-factor comparison (line 670); untouched by the diff | GL2AutomorphicRepresentationsAndTransfer §R16.0.1 | yes, at this pull request's head: `### R16.0.1 The finite-place local Langlands interface`; the pull request changes one line of its prerequisites and no statement | yes, through its API sentence that standard and pair factors equal the Weil–Deligne factors, for every finite F/ℚ_p, monodromy included | the section names the GL₂×GL₃ pair comparison explicitly and GL₂×GL₂ only through that API sentence; the supplier contract (line 1161) says it uses the rank-two case of that sentence |
| Supplier contract heading (line 1163) | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.3 | yes | yes, as above | — |
| Supplier contract heading (line 1163) | AutomorphicLFunctionsAndLocalFactors §AL.4.2.3 | yes, `#### AL.4.2.3 Exterior-power factors after an established transfer` | nothing is used from it | C01 |
| Supplier contract heading (line 1163) | AutomorphicLFunctionsAndLocalFactors §AL.5.1.1 | yes, `#### AL.5.1.1 Finite Euler corrections at critical points` | nothing is used from it; §3.1 derives its corrections R_p itself | C01 |

**Adversarial table.**

| Statement | Instances tried | Values computed on the two sides | Result; change |
|---|---|---|---|
| §3.1 simple zero: Ψ_f′(1) = 2·L(Sym² f,2)/∏R_p(1) | Laurent expansion of ζ(2s−1) at s = 1 in L(Sym² f,2s) = ζ(2s−1)Ψ_f(s)∏R_p(s) | ζ(2s−1) = 1/(2(s−1)) + γ + …, so Ψ_f(s) = 2(s−1)·L(Sym² f,2)/∏R_p(1) + O((s−1)²) | agrees; none |
| R_p(1) ≠ 0 in that quotient | multiplicative p = 37; good p | 1 − 37^(1−2) = 36/37; 1 | nonzero; none |
| "simple pole at w = 2 and no zeros" from AL.3.6.1 and AL.3.6.3 | self-pair π×π∨ on GL₂/ℚ; poles of L^S at 1+it need π ≅ π⊗\|det\|^(−it) | central characters: ω = ω·\|·\|^(−2it) forces t = 0; so one pole on Re u = 1, at u = 1, i.e. w = 2 | agrees with the changed sentence; none |
| Division by ζ(w−1) on Re w ≥ 2 | boundary point w = 2+it, t ≠ 0 | ζ(1+it) ≠ 0 (Mathlib `riemannZeta_ne_zero_of_one_le_re`, hypothesis 1 ≤ Re only); simple pole of ζ(w−1) at w = 2 cancels that of the pair function | L(Sym² f,·) holomorphic and nonzero on Re w ≥ 2; none |
| C01: heading ids against ids consumed | ids in heading; ids in the three paragraphs under it; occurrences elsewhere | heading 4 ids; paragraphs 9 ids; common 2; AL.4.2.3 and AL.5.1.1 occur once each in the file, in the heading | heading wrong; C01 |

- Source locators: none re-read; neither changed line carries one, no seeded target lies in a changed passage, and the README flags none as unverified.
- Library declarations opened at the pin: 1 (`riemannZeta_ne_zero_of_one_le_re`, `Mathlib/NumberTheory/LSeries/Nonvanishing.lean`).
- Cross-roadmap citations resolved at this head: 6 section ids of AutomorphicLFunctionsAndLocalFactors in the changed lines, 2 of AnalyticNumberTheoryPartI, and the 6 further AL ids of the contract paragraphs (AL.3.2.3, AL.3.6.2, AL.3.9.4, AL.4.2.1, AL.5.3.2, AL.5.4.2), all headings there. The pull request's own change to AutomorphicLFunctionsAndLocalFactors (14 insertions, 6 deletions) alters none of the sections cited here.
- Record: no layer, item or Lean declaration removed, renumbered or restated; the six layers at the merge base stand. `metadata.toml` has `core = true`.
- Automatic checks: all pass. Dependency check: `depcheck: 52 roadmaps, 181 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. A probe copy with a nonexistent id on the `*Needs:*` line of line 680 is reported UNRESOLVED, so the ids on that line are read as the supplier's; the same probe on the heading reports nothing, so the heading carries no dependency edge.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EffectiveClassNumbers/Suggested.lean` gives only "declaration uses `sorry`" warnings. The file is unchanged; 17 declarations, no lost binder.
- The pull request's text: the title and the four bullets name no section, headline or declaration of this folder; nothing is removed, no supplier added or dropped. The first bullet's claim fails for the heading of line 1163 (C01); no other sentence is contradicted by this folder.

Overlap check: read ImaginaryQuadraticClassNumber, AnalyticNumberTheoryPartI, QuadraticCharactersAndReduction (the vocabulary lists; the list by results is empty); nothing shared. Another open pull request (the division of large layers into sections) conflicts with this one only in files of other folders.

Source independence: 0 passages compared (changed passages only): the two changed lines alter cross-roadmap section ids, not a source's wording. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the headlines are the Goldfeld–Gross–Zagier effective lower bound for class numbers of imaginary quadratic fields in Oesterlé's explicit form (Goldfeld 1977, Gross–Zagier 1986, Oesterlé 1985) and the class-number-three list (Montgomery–Weinberger 1974), using Buhler–Gross–Zagier 1985; rests on the README's Summary and References.

Scope: mainstream mathematics — the revision adds no section, target or source. Headlines: Oesterlé, Astérisque 121–122 (1985); Goldfeld, Astérisque 41–42 (1977); Buhler–Gross–Zagier, Math. Comp. 44 (1985); Montgomery–Weinberger, Acta Arith. 24 (1974), venues read in the texts; Gross–Zagier, Invent. Math. 84 (1986), by citation only.

## Not verifiable

- The description's bullets on the other folders (AnalyticNumberTheoryPartII §5.3g, ModularSymbolsPadicLFunctions, AutomorphicGaloisRepresentations) and its sentence on the local section checker concern the rest of the pull request; not checked here.
- O88 (waived) and GZ86 (uncertified) are cited by locator only; the change touches neither.

## Source issues

- none

## For the human reviewers

- none
