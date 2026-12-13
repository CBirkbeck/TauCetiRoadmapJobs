# Review of EllipticCurveModularityTotallyReal (pull request #5277 at e12f7ae)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 129 lines changed since `f57e67f`, which turn the roadmap's two remaining supplier requirements into citations. Changes are needed: two findings. The five-adic `𝔽₅`-model case of §2.2, on which the mod-five seed §2.5 and through it the endpoint rest, is cited from GL2ModularityLifting §5.19, which at this head excludes exactly that case and says so; and §2.4 now takes the passage from parallel weight one to parallel weight two modulo 3 on itself without naming any input for it, citing a source that gives no proof. There are one small correction (the description) and two format notes carried from the previous review; one question about the published literature is left to the humans who approve.

## R01 (P2) — §§2.2 and 2.5 use a five-adic `𝔽₅`-model alternative of GL2ModularityLifting §5.19 that §5.19 does not state and expressly denies

The mod-five seed has no supplier as the text stands, so §3.2 and the endpoint §4.4 are unsupported: an implementer who opens §5.19 for the case ℓ = 5 of §2.2 finds the generic elliptic curve excluded.

§2.2 says (line 613) "the five-adic case here is alternative (b) of GL2ModularityLifting §5.19, FLHS15's `𝔽₅`-model argument", and the contract (lines 1456–1463) restates §5.19 as holding at p = 5 when "either the image of `ρ̄(G_{F(ζ₅)})` in `PGL₂(𝔽̄₅)` is not isomorphic to `PSL₂(𝔽₅)` or `ρ̄` has an `𝔽₅`-model". GL2ModularityLifting §5.19 at this head has one five-adic hypothesis and no alternative: the projective image of `ρ̄` is isomorphic neither to `PSL₂(𝔽₅)` nor to `PGL₂(𝔽₅)`. Its third paragraph says that an `𝔽₅`-model with determinant ω "does not replace it", and its second Check puts the Tate module of an elliptic curve with `ρ̄(G_F) = GL₂(𝔽₅)` outside the statement. That hypothesis is stronger than both alternatives of §2.2: for `E[5]` of image `GL₂(𝔽₅)` (order 480) the projective image is `PGL₂(𝔽₅) ≅ S₅` (order 120) and that of `G_{F(ζ₅)}` is `PSL₂(𝔽₅)` (order 60), so §5.19 does not apply, while §2.5 applies §2.2 "through its `𝔽₅`-model alternative" (line 768) and its last Check names this very case as the one the alternative is for. With §5.19 as it is, §2.5 would cover only curves whose mod-five projective image is a proper irreducible subgroup of `S₅` not containing `A₅` (order at most 24), which §3.1(4) does not arrange. The supplier's hypothesis agrees with the source of its ordinary lifts: BLGG13II, Theorem A and Theorem 3.1.2, exclude both projective images (BLGG13II lines 27–31 and 149–153, as read in the arXiv version).

The smallest repair is one of three, and the choice is the author's. (1) If the five-adic case is to stand, state it as a target with its own route: either in GL2ModularityLifting §5.19 (that folder is part of this pull request), or in §2.2 itself, naming what replaces the lifts of GL2ModularityLifting §5.21 when the projective image is `PSL₂(𝔽₅)` or `PGL₂(𝔽₅)`; FLHS15 §2 argues about Taylor–Wiles places only (FLHS15 lines 241–265). (2) Otherwise restate §2.2 at ℓ = 5 with the hypothesis of §5.19, restrict §2.5 accordingly, and give §3.2 a seed that does not need the excluded case (for example the seed at 3 of §2.4 for `A_t`, with condition (4) of §3.1 changed to a condition modulo 3). (3) In either case correct the contract paragraph (lines 1451–1464) and the sentences at lines 612–614, 643–654, 768, 783–786, 897–898, 903–904 and 1162–1163 so that each says what §5.19 states.

## R02 (P2) — §2.4 passes from the parallel-weight-one witness to parallel weight two modulo 3 with no input named, and the source cited for the step contains no proof

§2.4 is now the only place where residual modularity of the dual of `E[3]` in a cohomological weight is obtained, and §2.2 needs it (GL2ModularityLifting §5.19 asks for a residual witness with all `k_τ ≥ 2`). The route says (lines 739–741) "the proof of that theorem passes from this form to one of parallel weight two with the same residual representation", where "that theorem" is FLHS15, Theorem 6. FLHS15 give no proof of Theorem 6: the two sentences after it (FLHS15 lines 406–408) refer to Dieulefait–Freitas, Lemma 4.2, and to Wiles, Chapter 5. The *Needs:* line (745–747) lists the finite-image lift and the weight-one witness (GL2AutomorphicRepresentationsAndTransfer R17.5.13–R17.5.14), the Galois representations of cohomological forms (AutomorphicGaloisRepresentations §3.10) and the Tate module; none of them changes the weight, and R17.5.14 says that weight-two lifts "are separate inputs". The text this change removes described what the step costs over a general totally real field (a soluble totally real extension ramified above 3, Hida theory there, and the return to the base) and said that the return was still to be proved; the new text asserts the step in one clause.

State the weight change as the named step of §2.4 that it is, with its inputs: either the congruence with a weight-one Hilbert Eisenstein series that is 1 modulo a prime above 3, with a statement that such a series exists over K and the product of forms it needs, or the base-change route with the sections that give the ordinary family and the descent; each input a cited section or a target here, listed in *Needs:*. Cite the source that proves the step at its own locator (the lemma of Dieulefait–Freitas that FLHS15 name, once read), keeping FLHS15, Theorem 6 for the statement.

## C01 — The description does not say that the five-adic seed is outside GL2ModularityLifting §5.19

"EllipticCurveModularityTotallyReal's `gap:totally-real-weight-two-lifting`, declared on GL2ModularityLifting, becomes a citation of GL2ModularityLifting §5.19" is true of the token, but the removed contract asked for an `𝔽₅`-model alternative at ℓ = 5 and §5.19 at this head excludes it (R01). In the part of the description that could be read, nothing says so. After R01 is repaired, a sentence such as "§5.19 excludes the projective images `PSL₂(𝔽₅)` and `PGL₂(𝔽₅)` at p = 5; the mod-five seed of EllipticCurveModularityTotallyReal §2.5 is …" with what the repair chose would make the description complete. The counts of the title and description (37 declarations = 25 + 4 + 1 + 7; 35 units in 16 suppliers; 24 READMEs and four Lean files) agree with the head.

## N01 — Untouched text: README, Conventions, second bullet (lines 71–73): "transported by duality" stands on the wrong side

`TauCeti.det_tateModuleGaloisRepresentation` gives the determinant of the Tate module as the cyclotomic character directly; it is `det H¹(E) = ε_ℓ⁻¹` that follows from it by duality. Moving the clause to the `H¹` statement would say this.

## N02 — Untouched text: README, source locators that give line numbers of a text extraction

About 40 lines of the README cite sources as, for example, "LeHung26 line 231" (§2.2) beside the section and page. A reader holding the paper cannot resolve a line of an extraction; the section, theorem and printed page already given are enough.

## Questions for the author

- Does the published version of BLGG13II, Theorem A, keep the exclusion of the projective image `PGL₂(𝔽₅)`, or does it weaken it to a condition such as `[F(ζ₅):F] = 4`, which an `𝔽₅`-model of cyclotomic determinant satisfies? Only the arXiv version 1 was read here; if the published theorem is weaker, repair (1) of R01 is a change to §§5.19 and 5.21 of GL2ModularityLifting and nothing else.

## Previous findings

The previous review, of `f57e67f`, had no finding (no R item). Its other remarks:

- C01 (two supplier requirements inherited from `main`) — partly repaired: no requirement remains ("*Needs:* GL2ModularityLifting §5.19"; "R17.5.13 and R17.5.14"), but §5.19 does not state the five-adic case used (R01) and the weight change is unowned (R02).
- N01 — not repaired: "which is Tau Ceti's `TauCeti.det_tateModuleGaloisRepresentation` transported by duality". Untouched text; repeated above as N01.
- N02 — not repaired: "LeHung26 line 231". Untouched text; repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.2 at ℓ = 5, second alternative, against GL2ModularityLifting §5.19 | E/L with mod-5 image `GL₂(𝔽₅)`; `r̄` = dual of `E[5]` | orders 480, projective 120 (`S₅`); on `G_{L(ζ₅)}`: `SL₂(𝔽₅)`, projective 60 (`A₅`). §2.2: second alternative holds. §5.19: excluded (its Check 2) | differ | R01 |
| §2.2 at ℓ ≠ 5: normalisation of the application of §5.19 to `r^∨` | `r = H¹(E)`, `det r = ε⁻¹`, weights `{0,1}` with `ε` of weight −1 | `r^∨ ≅ r ⊗ ε`, `det r^∨ = (det r)⁻¹ = ε` (ψ = 1); with `HT(ε) = 1` weights `{0,1}`; `η = 0, k = 2, w = 1`, type parameter `w − 1 = 0`: type `(2,0)` | agree | none |
| §2.2, first alternative, against §5.19 | `ρ̄` over `𝔽₂₅` with projective image `PGL₂(𝔽₅)` and image of `G_{F(ζ₅)}` also `S₅` (determinant not cyclotomic modulo squares) | §2.2(a): image of `G_{F(ζ₅)}` is `S₅ ≠ A₅`, allowed. §5.19: projective image `PGL₂(𝔽₅)`, excluded | differ | R01 (3) |
| §2.4, residual witness in parallel weight two | K = ℚ: weight-one `E_{1,χ₋₃} = 1 + 6Σ…`, constant term from `L(0,χ₋₃) = 1/3`; general K: constant term `2^{−d}L(0,χ)` | over ℚ the series is 1 mod 3 and weight 1 + 1 = 2; over K the 3-adic valuation of `L(0,χ)` is not fixed by any cited section | input missing | R02 |
| §2.5 with §2.3 | `SL₂(𝔽₃)` on `𝔽̄₃²` | order 24; line stabilisers of order 6 (rational line) or dividing 4; 6, 4 < 24: absolutely irreducible, so §2.4 applies to E′ | holds; the step at 5 falls under R01 | none |
| Description counts | title and second bullet; table of new units; diffstat | 25 + 4 + 1 + 7 = 37; 16 rows, 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35; 28 files = 24 READMEs + 4 Lean | consistent | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `f57e67f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 | GL2ModularityLifting §5.19 | yes, at this head | for ℓ ≠ 5 yes (after dualising); at ℓ = 5 no: one hypothesis, excluding `PSL₂(𝔽₅)` and `PGL₂(𝔽₅)`; no `𝔽₅`-model alternative | R01 |
| §2.2 | NeronModelsAndSemistableAbelianVarieties §§3.10, 5.1, 5.3, 6.10 | yes (headings present on `main`) | yes: semistable reduction after extension, Néron–Ogg–Shafarevich, comparison at ℓ, compatible system | unchanged by this pull request |
| §2.2 | AbelianSchemesAndArithmeticModuli §§A6.2, A6.22 | yes | yes | unchanged |
| §2.2 | AutomorphicGaloisRepresentations §3.10 | yes | yes: `ρ_{π,λ}` for every π of type `(k,w)` | unchanged |
| §2.4 | GL2AutomorphicRepresentationsAndTransfer R17.5.13 | yes | yes: totally odd finite-image lift, p > 2, solvable image | none |
| §2.4 | GL2AutomorphicRepresentationsAndTransfer R17.5.14 | yes | yes for the weight-one witness; it states that weight-two lifts are separate inputs | R02 |
| §2.4 | AutomorphicGaloisRepresentations §3.10 | yes | yes for the representation of a cohomological form; not for a change of weight | R02 |
| §2.4 | ArithmeticGaloisRepresentations §§4.1, 6.1–6.2 | yes | yes: oddness, Tate module, Weil pairing and determinant | unchanged |

- Source locators checked against the text: 7 (FLHS15 Theorem 2, §2, Theorem 3 and its proof at 5, Theorem 6 and Corollary 5.1; BD14 Théorème 3.2.2; LeHung26 Proposition 3.1; BLGG13II Theorems A, 3.1.1, 3.1.2). The sampled targets 2.2, 2.4 and 2.5 fall in the changed passages; the others are untouched.
- Library declarations opened at the pin: 0 new (no changed passage names one).
- Cross-roadmap citations resolved: 8 (table above); the tools list none found nowhere, no cited id dropped by an open pull request and no id of this roadmap dropped.
- Dependency check output: `depcheck: 36 roadmaps, 165 edges, 0 problem(s)`; no UPWARD or CYCLE line. GL2ModularityLifting, GL2AutomorphicRepresentationsAndTransfer and AutomorphicGaloisRepresentations are earlier in the merge order.
- Automatic checks: all passed for this folder; no requirement on a supplier remains in the README. `Suggested.lean` is unchanged and elaborates with two `declaration uses sorry` warnings (lines 58 and 80) and nothing else. Record against `main`: 0 headings, 0 layers, 0 Lean declarations removed or added.
- Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII and EllipticCurveModularityPartIIGL2TypeAbelianVarieties as in the previous review; nothing shared beyond what that review recorded. The weight-two lifting theorem has one owner, GL2ModularityLifting §5.19; the weight change of §2.4 has none (R02). The open pull request that conflicts with this one does so in other folders only; the id added twice (SmoothRepresentationsOfLocalGroups §SR.5.4) is not cited by this roadmap.

Source independence: changed passages only; 4 passages (§2.2 route, §2.4 route, the two contract paragraphs) compared with 3 sources (FLHS15, BD14, BLGG13II), none shared; largest share LeHung26, 17 of 43 linked locators; contents not compared, since no layer is added, removed or reordered.

Research link: The endpoint extends Freitas–Le Hung–Siksek 2015 (real quadratic fields) to all totally real fields through the prime switch of Le Hung 2026 and OpenAI 2026, with the lifting theorem of Breuil–Diamond 2014; over ℚ it recovers Breuil–Conrad–Diamond–Taylor 2001. Rests on the README and on LeHung26, OpenAI26 as read.

## Not verifiable

- The end of the description, after the point in its Notes for review where the copy read is cut; C01 is about the part read.
- Dieulefait–Freitas, Lemma 4.2, which FLHS15 name for the proof of their Theorem 6: not among the texts recorded for this roadmap and not read.
- The published version of BLGG13II; the arXiv version 1 was read.

Automatic checks set aside as false positives: when the checks are run for this folder alone, the changes in the pull request's other roadmap folders are reported as changes outside the folder; they are the pull request's own folders, each with its own review.

## Source issues

- none

## For the human reviewers

- Scope: the most cited source, LeHung26 (17 of 43 linked locators), is a discussion draft of 7 October 2026 whose Theorem 1.1 is conditional on OpenAI26, also an unrefereed 2026 preprint. FLHS15 and BD14 are refereed.
- Licence: OpenAI26 is read from a file in a public code repository; no licence is stated in the copy read.
- Published theorem in question: GL2ModularityLifting §5.19 says FLHS15 §2 (Theorem 2 at p = 5, published) treats Taylor–Wiles places only and does not supply the ordinary lifts; this roadmap's §2.5 and LeHung26 §3.4 rely on that theorem at 5.
