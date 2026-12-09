# Review of BorelRegulators (pull request #4856 at dcd4f41)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `6efc72c`. The change replaces one supplier gap with a citation of the new AdelicAlgebraicGroups §2.8, and that section states what §3.5 needs: a positive mass in ℤ[1/p] for every compact open subgroup, every nonzero rational gauge form and every finite place, with the finite-index and global-gauge clauses. The sentence added to the inner-type-A contract describes ClassicalArithmeticCompletion §§7.26 and 7.44 accurately, the changed Check computes correctly, the dependency check reports no problem and `Suggested.lean` (unchanged) elaborates with only `sorry` warnings. The folder's text is the same as at the previously reviewed head; that review had no finding, and its one small correction and two format notes (one on untouched text) still apply, none blocking. One manifest question is left for the human reviewers.

## C01 — The narrowed inner-type-A contract no longer says who provides simple connectedness, and §§3.4 and 3.6 still cite only that contract for it

The sentence added at the end of the gap:inner-type-a-structure contract (line 793) says the contract "is for the rest: that SL₁(D) is absolutely almost simple". The first sentence of the same paragraph still asks AdelicAlgebraicGroups for "absolutely almost simple and simply connected". An implementer of §3.4 (τ=1 uses a simply connected group) or §3.6 (strong approximation) who follows their *Needs:* lines (lines 277 and 321) reaches this paragraph and cannot tell whether simple connectedness is still asked of the contract; if it is not, those lines do not name the section that provides it.

What the new sentence says is true: ClassicalArithmeticCompletion §7.44 states that SL₁(C) is connected, semisimple and simply connected for a central simple C of degree d>1; its §7.26 identifies its SL₁(D) with the group of AdelicAlgebraicGroups §3.4 and gives SL_d after splitting; and no roadmap on main or at an open head states absolute almost simplicity of SL₁(D). Both readings ask for the same property of the same group, so no stated result changes. Either add "ClassicalArithmeticCompletion §§7.26, 7.44 (simple connectedness)" to the *Needs:* lines of §§3.4 and 3.6, or reword the first sentence of the contract so that it asks only for absolute almost simplicity.

## N01 — The Dependencies paragraph of Layer 3 (line 329), which this change edits, leaves out AdelicAlgebraicGroups §1.2

The *Needs:* line of §3.5 names §1.2; the paragraph lists §§1.4, 2.2–2.5, 2.8, 3.4 and 4.2, and the first sentence of the AdelicAlgebraicGroups supplier contract (line 791) also omits §1.2. Adding it to both would make them agree with the items.

## N02 — Untouched text: README, throughout: locators also give line numbers of a text extraction

Fifty lines carry such references, for example "borel1977 line 229–236" in the locator of §3.5 (line 281). A reader holding the published paper cannot resolve them; the theorem, section and printed page each locator already gives suffice, so the "line N" parts could be dropped in a separate pull request.

## Verified sound

| Statement | Instances | Computed (left) | Computed (right) | Result |
|---|---|---|---|---|
| §3.5 Check, index-three subgroup (changed) | SL₂(ℤ₂)→SL₂(𝔽₂)≅S₃, preimage of an order-2 subgroup; ω=2ω_std | SL₂(ℤ₂): \|2\|₂·6/2³=3/8; index 6/2=3 | 3/8÷3=1/8∈ℤ[1/2], >0; ω=0 gives 0 | true; matches §2.8's index formula and positivity |
| §3.5 statement (*Needs:* changed) | a=2, standard v with q=5 | #SL₂(𝔽₅)/5³=120/125 | 1−5^(−2)=24/25 | equal; adding v to S multiplies c_S by 1 |
| §3.5, a=3 | standard v, q=2 | 168/2⁸=21/32 | (3/4)(7/8)=21/32 | equal |
| §3.5, ramified place | D=(−1,3)/ℚ at v=2,3: SL₁(D_v) compact, no smooth SL₂ model | mass from §2.8 with W the whole group | positive element of ℤ[1/p] | covered: §2.8 assumes no integral model |
| §2.8 contract paragraph (changed) | G_m/ℚ_p, ω=dT/T, U=1+pⁿℤ_p | (1−p^(−1))/((p−1)p^(n−1)) | p^(−n); with p·dT/T: p^(−n−1) | rational, positive; agrees with §2.8's Check |
| same, hypotheses | trivial group over ℚ₂ with form 2; SO(2) over ℝ with x dy−y dx | 1/2 | 2π, irrational | "nonzero" and "nonarchimedean" needed, both stated here and in §2.8 |
| same, each clause against §2.8 | every compact open U; U′⊂U; cω; one global ω | §2.8: every nonempty compact open W; [U:U′]·\|ω\|(U′); \|c\|_K∈q^ℤ; global form with one F-rational ω | contract: every compact open subgroup, finite-index comparison, single global gauge | all four clauses present in §2.8 |
| Inner-type-A sentence (added) | a=2: SL₁(D)⊗F̄≅SL₂ | §7.44: connected, semisimple, simply connected for d>1; §7.26: equals the AA.3.4 group, SL_d after splitting | sentence says the same | accurate; a=1 gives the trivial group, excluded by d>1 and by the §3.4 Check |
| "absolutely almost simple, which no roadmap states" | main and the open heads searched | hits for SL₁(D): only this README, lines 274 and 793 | other hits: AA §4.2's hypothesis (ArithmeticLocallySymmetricSpacesPartII l.676), Spin groups (OrthogonalTamagawaAndLatticeMass l.136) | claim holds |
| §3.4 (touched by C01) | D=(−1,3)/ℚ | Hilbert symbols at 2, 3, ∞: −1, −1, +1 | product +1; division, split at ∞ | true; provider wording is C01 |
| §3.6 (touched by C01; sampled) | U′⊂U of index 3; Hamilton quaternions | m_f/3 and 3·vol∞, product 1 | SU(2) compact, outside infinite splitting | true; borel1977 Prop. 2.4 proof, p.619, gives τ=vol·m(U) by strong approximation |
| Layer 3 Dependencies (changed) | union of AdelicAlgebraicGroups sections in the *Needs:* of §§3.1–3.6 | 1.2, 2.2–2.5, 2.8, 3.4, 4.2 | paragraph: 1.4, 2.2–2.5, 2.8, 3.4, 4.2 | §1.2 missing (N01) |

- Changed text: 5 passages (the §3.5 Check and *Needs:*, the Layer 3 Dependencies, the added contract sentence, the §2.8 paragraph), each read against its target at this head. Merge-base README against head: 6 layers, none removed, renumbered or retitled; no heading and no Lean declaration changed.
- Cross-roadmap citations resolved at this head: AdelicAlgebraicGroups §§1.2, 2.4, 2.8, 3.4, 4.2 (§2.8 is added by this pull request; its needs are AA.2.4, AA.1.1 and ReductiveGroupsPartII RG2.0, none of this roadmap); ClassicalArithmeticCompletion §§7.26, 7.44 (on main, unchanged by this pull request, cites nothing of this roadmap). The AdelicAlgebraicGroups consumers table lists BorelRegulators §3.5 against AA.2.8.
- Source locators checked: 1 (borel1977 Proposition 2.4 and proof, printed pp.618–619; borel1977 lines 213–236): supports §§3.5–3.6 as stated, including rationality of every local mass (line 231) and the identity τ=vol·m(U) (lines 221–227).
- Previous review: no finding to repair. Its C01, N01 and N02 are in text identical at this head and are repeated above.
- Dependency check: `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all pass.
- Elaboration of TauCetiRoadmap/BorelRegulators/Suggested.lean: four `declaration uses sorry` warnings (lines 51, 77, 89, 105), nothing else. The file is unchanged since the merge base; the four elaborated signatures were read and no binder is lost.
- Outside the folder: 37 files changed in the pull request, all README files of the roadmap folders it names as its own.
- Pull request text against this folder: "`BorelRegulators` `gap:inner-type-a-structure` … the appended sentence says which part" holds; §2.8 is listed among the new units; "README files only" and "Every cited roadmap is on `main`" hold for this folder.

Downstream use: §3.5 (m_f(U)=c_S(U,ω)·∏ζ_F(j)^(−1), c_S∈ℚ_>0), 6 clauses: H=SL₁(D) → §3.4 and AdelicAlgebraicGroups §3.4; nonzero rational gauge ω → §3.3 and AdelicAlgebraicGroups §2.4; product compact open U → AdelicAlgebraicGroups §1.2; standard-place mass ∏(1−q_v^(−j)) → AdelicAlgebraicGroups §2.4 with the SL_a point count; positive rational mass at v∈S and finite-index recovery → AdelicAlgebraicGroups §2.8; Euler product → LFunctions Layer 3.

Overlap check: read Polylogarithms, MotivicEtaleKTheory, PeriodsAndSpecialValues (the vocabulary lists; the results list is empty), and AdelicAlgebraicGroups §2.8 and ClassicalArithmeticCompletion §§7.26, 7.44 for the objects the change cites; nothing shared. Rational compact-open masses: owner AdelicAlgebraicGroups §2.8, cited here. Simple connectedness of SL₁(C): owner ClassicalArithmeticCompletion §7.44. PeriodsAndSpecialValues PS.9.24 cites §6.3 here, which exists. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 5 passages compared with 1 source (borel1977, Proposition 2.4) and with the supplier sections they describe, none shared; largest share burgos2002, 19 of 46 parenthesised locators as counted in the previous review (borel1977 18); contents not compared: no layer added, removed or reordered.

Research link: the headline targets are Borel's regulator and zeta-covolume theorems (Borel 1974, 1977) and the Borel–Beilinson comparison (Burgos 2002; Beilinson 1985); Polylogarithms and PeriodsAndSpecialValues consume them. Rests on the README's summary and its Downstream consumers.

## Not verifiable

- The displayed formulas of borel1977 Proposition 2.4 (p.619) are missing from the extraction (images); the surrounding prose was read.
- weil1961 (waived) and beilinson1985 (uncertified) are cited by locator only, as the manifest settles.
- Of the seeded sample of 15 targets only §3.6 lies in a passage the change affects; the other 14 are untouched and unaffected and were not re-checked in this review of the change.

## Source issues

- none

## For the human reviewers

- **Licence.** borel1980 (Borel's Errata-Corrigé to borel1977) is cited in TauCetiRoadmap/BorelRegulators/README.md (lines 29, 380, 444, 473; reference list line 869) but has no entry in packages/BorelRegulators/sources.toml; this pull request carries no manifest.
