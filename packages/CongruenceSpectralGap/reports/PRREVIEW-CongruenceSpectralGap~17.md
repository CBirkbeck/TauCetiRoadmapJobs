# Review of CongruenceSpectralGap (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `a1a2867`. The repair of §0.4 is sound: the route now derives the equality of the operator-domain and form-domain Rayleigh infima over mean-zero vectors by spectral truncation from UnboundedOperators UO-D06 and UO-A01–UO-A03, which state what it uses, and the declared contract on UnboundedOperators is gone. No finding; two small corrections, both to the pull request's text (a conflict sentence that the merge of `main` made stale, and the title's count), and two format notes carried over, none blocking. For the humans: the most-cited source (lrs95) is paywalled and was not compared, and an untouched reference links a third party's copy of rs96.

## C01 — The description still says six pull requests conflict with this README in the *Needs:* line of §2.0; one has merged and five now merge cleanly

The description's bullet "CongruenceSpectralGap is also edited by #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 … so each of those heads conflicts with this one there" describes the head before `main` was merged in. #4172 merged on 2026-12-11 and its wording of the §7.0b citation ("Unitary induction classification, finite-place prefix only") is now in this head (README.md line 348). Trial merges of this head with #4186, #4189, #4349, #4355 and #4396 merge `TauCetiRoadmap/CongruenceSpectralGap/README.md` without conflict; only #4628 and #4629 still conflict in it. A reader planning the merge order is told of six conflicts that no longer exist.

The text that would be right: "CongruenceSpectralGap is also edited by #4628 and #4629, which name AutomorphicLFunctionsAndLocalFactors before AL.1 in the *Needs:* lines of §§2.0 and 2.1, lines this pull request rewrites, so each of those heads conflicts with this one there; #4186, #4189, #4349, #4355 and #4396 carry the §7.0b wording that `main` now has and merge cleanly."

## C02 — The title counts 105 closed declarations, the description 111

The title reads "Close 105 declared supplier gaps …"; the description's first paragraph says the pull request "closes 111 of these declarations", and its own breakdown is 95 citations + 16 statements of the consumer = 111, the sixteen including `gap:form-rayleigh-core` of this roadmap. Between the merge base and the pull request's head 114 folder-and-label pairs leave the tree, which fits the description's count and not the title's. The title would read "Close 111 declared supplier gaps …".

## N01 — README.md still cites sources by extraction line numbers in 29 lines

The repair removed the two "line N" locators from the UnboundedOperators contract paragraph (line 876). The other 29 lines are unchanged: the Conventions (line 25), §§0.2–0.4, 0.7, 1.2, 2.0, 4.2a–4.2b and 5.3–5.5, the supplier-contract subsections and the References (lines 945–950) cite teschl, bms02, gj78, katz-gkm, laumon-swan and rs96 by "line N". A reader holding the published text cannot use these; the theorem, equation and page locators beside them are enough.

## N02 — §0.5 is realised at the pin and could name its declarations

The pinned Tau Ceti has `Set.clippedBottom` with `Set.clippedBottom_eq_sInf_insert`, `Set.clippedBottom_le_of_mem`, `Set.le_clippedBottom` and `Set.clippedBottom_empty` (in `TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.lean`). An `*In Tau Ceti:*` line after the statement of §0.5 would tie the README to them; the statement and Checks stay as they are. Unchanged since the previous review.

## Previous findings

- none: the previous report (of `a1a2867`) had no finding (R). Its other remarks:
- C01 — repaired: the contract paragraph now reads "Section 0.4 above uses UO-D06's square-root identity and the spectral integral of UO-A01–UO-A03 to show by spectral truncation …"; no declared contract remains in the folder, and the *Needs:* line of §0.4 drops the label.
- N01 — partly repaired: 29 lines still carry "line N" (30 before); written again above.
- N02 — not repaired: §0.5 carries no *In Tau Ceti:* line; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.4 route: truncations u_R=1_[0,R](Δ)u of a form-domain u lie in the operator domain | general u with ∫(1+λ)dμ_u<∞ | ∫λ²·1_[0,R] dμ_u ≤ R²‖u‖² < ∞ | in Dom Δ (UO-A01 domain = finite second moment) | none |
| §0.4 route: u_R→u in form norm | same | ‖u−u_R‖²+q(u−u_R) = ∫_(R,∞)(1+λ)dμ_u → 0 (tail of a finite integral) | converges; Rayleigh quotients converge since ‖u_R‖→‖u‖≠0 | none |
| §0.4 route: u_R stays mean zero | u ⟂ constants; constants = part of ker Δ | 1_[0,R](Δ) commutes with the projection on HΓ⁰ (§0.3); ⟨1,u_R⟩=⟨1_[0,R](Δ)1,u⟩=⟨1,u⟩=0 | mean zero | none |
| §0.4: equality of the two infima | model diag(0,21/100,1/4) on ℂ³, constants = first coordinate | operator domain = form domain = ℂ³; both infima over mean-zero vectors = 21/100; with constants kept, 0 | agrees with the three Checks of §0.4 | none |
| §0.4 route: form domain = Dom Δ^(1/2), q(u,u)=∫λ dμ_u | UnboundedOperators §4.7 (UO-D06) with lower bound γ=0; §1.1 (UO-A01) norm-square identity for f=√λ | dom((A−0)^(1/2)); ‖A^(1/2)u‖²=∫(√λ)² dμ_u=∫λ dμ_u | supplied as cited | none |
| teschl Theorem 4.10 and its form-domain observation, p.119 | text at teschl line 5044 and line 5053, printed page 119 (line 5043) | min-max stated for self-adjoint A; the next sentence replaces D(A) by Q(A) | locator right; n=1 on HΓ⁰ is the use made | none |
| §2.0 *Needs:* "AutomorphicSpectralTheory §7.0b, Unitary induction classification, finite-place prefix only" | README of AutomorphicSpectralTheory at this head, §7.0b | bold unit of that name: blocks u(δ,k), complementary blocks 0<α<1/2, over nonarchimedean fields of characteristic zero | exists and covers GL_m(ℚ_p) | none |
| Description: conflicts with this README | trial merges of this head with #4186, #4189, #4349, #4355, #4396, #4628, #4629, #2772, #5417 | conflict in this README: #4628, #4629 only; the other seven merge it cleanly; #4172 merged | description stale (C01) | C01 |
| Title "105" against description "111" | description's breakdown; labels leaving the tree, merge base to the pull request's head | 95+16=111; 1158−1044=114 folder-and-label pairs removed, 0 added | title stale (C02) | C02 |

The rows for the untouched statements stand as in the previous review, of `a1a2867`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.4 | UnboundedOperators UO-A01–UO-A03 | yes, §§1.1–1.3 | yes: exact domain (maximal second moment), action on spectral cutoffs, norm-square identity, product law | read this round |
| §0.4 | UnboundedOperators UO-D06 | yes, §4.7 | yes: closed semibounded form, represented self-adjoint operator, form domain = dom((A−γ)^(1/2)) over ℂ, form identity | read this round; γ=0 here |
| §0.4 | SelfAdjointSpectralTheory SA-E01–SA-E13 | yes | yes: spectral PVM (E01), projections preserve the domain (E07), reducing restrictions (E09), form bound from spectral support (E11) | headings read this round |
| §0.5a | AutomorphicFormsOnReductiveGroups §§3.1, 4.5, 4.7 | yes | yes, as earlier reviews read them | unchanged since `a1a2867` |
| §0.5a | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes, as earlier reviews read it | unchanged |
| §0.5a | AdelicAlgebraicGroups §§2.2, 5.2 | yes | yes, as earlier reviews read them | headings resolved this round |
| §2.0 | AutomorphicLFunctionsAndLocalFactors AL.3.3.9, AL.3.3.10, AL.3.6.4 | yes | yes, as earlier reviews read them | headings resolved this round |
| §2.0 | AutomorphicSpectralTheory §7.0b, Unitary induction classification | yes | yes: the finite-place unitary classification with block uniqueness | read this round |
| §2.0 | SmoothRepresentationsOfLocalGroups SR.2–SR.3; SR.5.2, Segments and their two representations | yes | yes, as earlier reviews read them | the bold unit is in SR.5.2 |
| §2.0 | AutomorphicLFunctionsAndLocalFactors AL.3 units by title (AL.3.2.3, AL.3.3.1, AL.3.3.2, AL.3.6.1); AL.1 | yes | yes, as earlier reviews read them | titles resolved this round |
| §2.1 | AutomorphicLFunctionsAndLocalFactors AL.3.9.7, AL.3.4.2, AL.3.9.4; AL.1.4.2 | yes | yes, as earlier reviews read them | #3027 adds another AL.3.9.7: the second to merge renumbers its addition and its citations |
| §2.1 | AutomorphicFormsOnReductiveGroups §2.6 | yes | yes, as earlier reviews read it | unchanged |

- Change read: 8 lines of `README.md` since `a1a2867` (the §0.4 route and *Needs:* line, the UnboundedOperators contract paragraph, the §7.0b title in the *Needs:* line of §2.0, the last from the merge of `main`); no heading, layer or Lean declaration removed, retitled or added; nothing changed outside the pull request's roadmap folders.
- Sampled targets in changed passages: §0.4 (teschl Theorem 4.10, p.119, read at its locator) and §2.0 (*Needs:* line only); the other sampled targets fall in no changed passage.
- Cross-roadmap citations resolved: 12 rows above; the citation resolver lists none as found nowhere.
- Library declarations opened at the pin: `Set.clippedBottom` (`TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.lean`), for N02.
- Pull request text: title and live description (180 lines) read against this head. The sentence on `gap:form-rayleigh-core` ("closed by §0.4 … The contract paragraph is replaced by a sentence naming that route, and the label leaves the *Needs:* line of §0.4") is true of this head. C01 and C02 are the two sentences that are not. The folder is identical at the pull request's later head `3ed941d`.
- Dependency check: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: every check passed; no declared supplier contract remains in the folder.
- Elaboration of `TauCetiRoadmap/CongruenceSpectralGap/Suggested.lean`: three `sorry` warnings only (lines 52, 63, 79); the file is unchanged.

Overlap check: read AutomorphicSpectralTheory, SchrodingerOperatorsAndSpectralTypes and AutomorphicLFunctionsAndLocalFactors as in the previous reviews; nothing changed in what they share with this roadmap. The form-core comparison of §0.4 is stated here for the quotient Laplacian and its mean-zero subspace only; UnboundedOperators §4.7 owns the closed form, its operator and the square-root domain identity, and is cited.

Source independence: changed passages only, 2 passages compared with 1 source (the §0.4 route and the contract sentence against teschl, Theorem 4.10 and the sentence after it), none shared: the route is a spectral-truncation argument the source does not give. Largest share: lrs95, 28 of 82 source mentions above the References, uncertified with no text held. Contents not compared (no layer added, removed or reordered).

Research link: Layers 1–5 prove Luo–Rudnick–Sarnak's bound (lrs95, 1995), λ′₁(Γ)≥21/100 for congruence Γ, through the Gelbart–Jacquet adjoint lift (gj78, 1978), Rudnick–Sarnak's self-pair positivity (rs96, 1996) and Deligne's hyper-Kloosterman bound as Katz gives it (katz-gkm, 1988). This rests on the README's summary and References.

## Not verifiable

- lrs95 (uncertified, paywalled): the locators of §0.5 (Theorem 1.1 p.387, pp.389–390) and §3.3 (Lemma 3.1 p.396); both sentences are untouched.
- The description's count of 111 was not recounted declaration by declaration (C02 gives the upper count of labels leaving the tree); its sentences about other roadmap folders of this pull request were not checked here; each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- **Not tested.** lrs95 has the largest share of the locators (28 of 82 source mentions in `TauCetiRoadmap/CongruenceSpectralGap/README.md`). It is paywalled and recorded as uncertified, so wording and arrangement were not compared with it.
- **Licence.** The References entry for rs96 (`TauCetiRoadmap/CongruenceSpectralGap/README.md`, line 945, untouched here) links a copy on a staff page at empslocal.ex.ac.uk whose owner is not an author. Open pull request #2772 replaces that link and merges cleanly with this one.
