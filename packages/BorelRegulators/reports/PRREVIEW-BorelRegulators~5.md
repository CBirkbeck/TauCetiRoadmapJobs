# Review of BorelRegulators (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `6efc72c`. The change closes one supplier gap by citing the new AdelicAlgebraicGroups §2.8. That section covers what §3.5 needs: a positive rational mass for every compact open subgroup, every nonzero rational gauge form and every finite place, ramified places included. The change also adds a sentence that narrows the inner-type-A contract, and what it says about ClassicalArithmeticCompletion §§7.26 and 7.44 is accurate. The changed Check computes correctly, the dependency check finds no problems, and `Suggested.lean` (unchanged) elaborates with only `sorry` warnings. Accepted with one small correction (the *Needs:* lines of §§3.4 and 3.6 were not updated for the narrowed contract) and two format notes, one of them on untouched text. One manifest question is left for the human reviewers.

## C01 — The narrowed inner-type-A contract no longer covers simple connectedness, but §§3.4 and 3.6 still cite only that contract for it

The new last sentence of the gap:inner-type-a-structure contract (line 793) says the contract "is for the rest: that SL₁(D) is absolutely almost simple". The first sentence of the same paragraph still asks AdelicAlgebraicGroups for "absolutely almost simple and simply connected". An implementer of §3.4 (τ=1 needs a simply connected group) or §3.6 (strong approximation) who follows their *Needs:* lines (lines 277 and 321) reaches this contract and cannot tell whether simple connectedness is still asked of it. If it is not, those lines do not name the section that now provides it.

The new sentence's claims hold. ClassicalArithmeticCompletion §7.44 states that SL₁(C) is connected, semisimple and simply connected for a central simple C of degree d>1 over a number field. Its §7.26 identifies its SL₁(D) with the group of AdelicAlgebraicGroups §3.4 and gives SL₁(C)≅SL_d after splitting. No roadmap on main or at an open head states absolute almost simplicity of SL₁(D). The two readings ask for the same property of the same group, so no stated result changes; the README should pick one. Either add "ClassicalArithmeticCompletion §§7.26, 7.44 (simple connectedness)" to the *Needs:* lines of §§3.4 and 3.6, or end the sentence with "…absolutely almost simple; simple connectedness may be taken from either source."

## N01 — The Dependencies paragraph of Layer 3 (line 329), which this change edits, leaves out AdelicAlgebraicGroups §1.2

§3.5's *Needs:* line names §1.2. The paragraph lists §§1.4, 2.2–2.5, 2.8, 3.4 and 4.2, and so does the first sentence of the AdelicAlgebraicGroups supplier contract (line 790). Adding §1.2 to both would make them match the items.

## N02 — Untouched text: README, throughout: locators also give line numbers of a text extraction

There are 91 such references on 50 lines, for example "borel1977 line 229–236" in the locator of §3.5 (line 281). A reader holding the published paper cannot resolve them. The theorem, section and printed page that each locator already gives are enough, so the "line N" parts could be dropped in a separate pull request.

## Verified sound

| Statement | Instances | Computed (left) | Computed (right) | Result |
|---|---|---|---|---|
| §3.5 Check, index-three subgroup (changed) | SL₂(ℤ₂)→SL₂(𝔽₂)≅S₃; preimage of an order-2 subgroup; ω=2ω_std | SL₂(ℤ₂): \|2\|₂·6/2³=3/8; index 3 | 1/8∈ℤ[1/2]>0; ω=0 gives 0 | true; matches the index formula of AdelicAlgebraicGroups §2.8 |
| §3.5 statement (its *Needs:* changed) | F=ℚ, a=2, D=(−1,3), standard v=5 | #SL₂(𝔽₅)/5³=120/125 | 1−5^(−2)=24/25 | equal; adding v=5 to S multiplies c_S by 1 |
| §3.5, a=3 | standard v=2 | #SL₃(𝔽₂)/2⁸=168/256 | (3/4)(7/8)=21/32 | equal |
| §3.5, nonstandard places | D=(−1,3) ramified at 2, 3; SL₁(D₂) compact | no smooth SL₂ model; mass from §2.8 | positive element of ℤ[1/2] | covered: §2.8 needs no integral model |
| §2.8 contract paragraph (changed) | ℚ_p, G_m, ω=dT/T, U=1+p^nℤ_p | (1−p^(−1))/((p−1)p^(n−1)) | p^(−n)∈ℚ>0; with p·dT/T: p^(−n−1) | true; agrees with §2.8's own Check |
| same, hypotheses | trivial group over ℚ₂, ω=2; ℝ, SO(2), x dy−y dx | 1/2, rational | 2π, irrational | "nonarchimedean" and "nonzero" are both needed and stated |
| same, scope | every compact open U, not only hyperspecial | §2.8 states it for every nonempty compact open W | contract says "every compact open subgroup" | agree; finite-index and global-gauge clauses present in §2.8 |
| Inner-type-A sentence (added) | a=2: SL₁(D)⊗ℚ̄≅SL₂ | sl₂ simple; SL₂(ℂ) simply connected | §7.44: connected, semisimple, simply connected for d>1 | agrees; a=1 (trivial group) excluded by d>1 and by the §3.4 Check |
| "absolutely almost simple, which no roadmap states" | main and 416 open heads searched | SL₁(D) almost simplicity: only this README, lines 274, 793 | ArithmeticLocallySymmetricSpacesPartII l.676 is AA §4.2's hypothesis; OrthogonalTamagawa l.136 is Spin | claim holds |
| §3.4 (touched by C01) | D=(−1,3)/ℚ | Hilbert symbols −1, −1, +1 at 2, 3, ∞ | product 1; τ(SL₁(D))=1 needs simple connectedness | true; provider wording is C01 |
| §3.6 (touched by C01) | a=2, D split at ∞; Hamilton ℍ over ℚ | H∞≅SL₂(ℝ), noncompact | SU(2), compact, excluded by infinite splitting | true; provider wording is C01 |
| Layer 3 Dependencies (changed) | union of AdelicAlgebraicGroups sections in §§3.1–3.6 *Needs:* | 1.2, 2.2–2.5, 2.8, 3.4, 4.2 | line: 1.4, 2.2–2.5, 2.8, 3.4, 4.2 | §1.2 missing (N01) |

- Changed text: 5 passages (the §3.5 Check and *Needs:*, the Layer 3 Dependencies, the added contract sentence, the §2.8 paragraph), each checked against its target at this head. Merge-base README against head: 6 layers, nothing removed, renumbered or retitled. No Lean declaration changed.
- Cross-roadmap citations resolved: AdelicAlgebraicGroups §§1.2, 2.4, 2.8, 3.4, 4.2, plus the two §2.4 anchors that §2.8 uses. ClassicalArithmeticCompletion §§7.26, 7.44: on main, and it cites nothing of this roadmap. ReductiveGroupsPartII RG2.0 *smooth-group-analytic-charts*, which §2.8 needs. The AdelicAlgebraicGroups consumers table lists BorelRegulators §3.5 against §2.8.
- Source locator checked: borel1977 Proposition 2.4 and proof, printed p.619 (borel1977 lines 213–236). It supports §3.5 as stated, including rationality of every local mass (line 231).
- Previous review: no open finding. Its settled item (borel1980 absent from the manifest) lies outside this pull request and still holds (below).
- Automatic checks: all pass at this head. Dependency check: `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on TauCetiRoadmap/BorelRegulators/Suggested.lean gives four `declaration uses sorry` warnings (lines 51, 77, 89, 105) and nothing else. The file is unchanged since the merge base.
- Outside the folder: the only other changes are the 36 roadmap folders the pull request names as its own.
- Pull request text matches the head for this folder: the inner-type-A contract "stays declared and gains one sentence"; §2.8 is listed among the new units; "Every cited roadmap is on main" holds.

Downstream use: §3.5 (m_f(U)=c_S(U,ω)·∏ζ_F(j)^(−1), c_S∈ℚ>0), 6 clauses: H=SL₁(D) → §3.4 and AdelicAlgebraicGroups §3.4; nonzero rational gauge ω → §3.3 and AdelicAlgebraicGroups §2.4; product compact open U → AdelicAlgebraicGroups §1.2; standard-place mass ∏(1−q_v^(−j)) → AdelicAlgebraicGroups §2.4 (Weil's volume formula) with the SL_a count; positive rational mass at v∈S and finite-index recovery → AdelicAlgebraicGroups §2.8; Euler product ∏ζ_F(j) → LFunctions Layer 3.

Overlap check: read Polylogarithms, MotivicEtaleKTheory and PeriodsAndSpecialValues (the vocabulary lists; the results list is empty), plus AdelicAlgebraicGroups §2.8 and ClassicalArithmeticCompletion §§7.26, 7.44 for the objects the change cites. Nothing is shared. Rational compact-open masses are owned by AdelicAlgebraicGroups §2.8 and cited here. Simple connectedness of SL₁(C) is owned by ClassicalArithmeticCompletion §7.44. PeriodsAndSpecialValues PS.9.24, new in this pull request, cites §6.3 here, which exists. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 5 passages compared with 1 source (borel1977, Proposition 2.4, the locator of §3.5) and with the supplier texts they describe; no wording shared. Largest share: burgos2002, 19 of 46 parenthesised locators (borel1977 18). Arrangement not compared: no layer added, removed or reordered.

Research link: the headline targets are Borel's regulator and zeta-covolume theorems (borel1974, borel1977), with the Borel–Beilinson comparison (burgos2002, beilinson1985). Polylogarithms (Zagier's conjecture) and PeriodsAndSpecialValues (leading terms of number-field motives) consume them. This rests on the README's summary and its Downstream consumers.

## Not verifiable

- borel1977 Proposition 2.4's displayed formulas (p.619) are images in the extraction; its prose was read.
- weil1961 (waived) and beilinson1985 (uncertified) are cited by locator only, as the manifest settles.
- The seeded sample of 15 targets lies outside the changed and affected passages; it was not re-checked in this review.

Automatic checks set aside as false positives: rerunning the checks with the single-folder command reports the 36 other roadmap folders this pull request carries as changes outside the folder. All of them are the pull request's own, and the worker's own run, which knows them, passed.

## Source issues

- none

## For the human reviewers

- **Licence.** borel1980 (Borel's Errata-Corrigé to borel1977) is cited in TauCetiRoadmap/BorelRegulators/README.md (lines 29, 380, 444, 473; reference list line 869) but has no entry in packages/BorelRegulators/sources.toml; this pull request carries no manifest.
