# Review of CongruenceSpectralGap (pull request #4856 at cb1d41f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 43 lines changed since `1d53fcf`. All 43 are in the two generated files `STATUS.md` and `PROGRESS.md`, which arrived by merging `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, and so is every supplier section the README cites. The mathematics the new status text states agrees with the pinned Tau Ceti and with §§0.5, 3.3 and 4.3–4.4. No finding; one small correction (the description does not name #4629, which now conflicts with this pull request in the *Needs:* lines of §§2.0 and 2.1) and two format notes. For the humans: the most-cited source (lrs95) is paywalled and was not compared, and an untouched reference links a third party's copy of rs96.

## C01 — The description orders this pull request against seven others that edit §2.0, but an eighth, #4629, now conflicts in the same two lines

A maintainer who merges #4629 and this pull request in either order meets a conflict the description does not announce. The description says "CongruenceSpectralGap is also edited by #4172, #4186, #4189, #4349, #4355, #4396 and #4628"; #4629 is absent. A trial three-way merge of this head's `TauCetiRoadmap/CongruenceSpectralGap/README.md` with the README at the head of #4629 conflicts in exactly two places, the *Needs:* lines of §2.0 (line 348) and §2.1 (line 370): #4629 writes "AutomorphicSpectralTheory §7.0b, Unitary induction classification" and "AutomorphicLFunctionsAndLocalFactors Layer AL.1" there, as #4628 does, while this pull request rewrites both lines to cite the new AL.3 sections. Its other two edits (the *Needs:* lines of §4.2b, lines 595 and 633) merge cleanly. Adding #4629 beside #4628 in that sentence, with the same rule (the second to merge is rebased and keeps both edits), is enough.

## N01 — README.md still cites sources by extraction line numbers in 30 lines

§2.0 (lines 327 and 329), the AL.3.6.4/AL.3.3.9 contract paragraph (line 908), the Conventions (line 25), §§0.2–0.4, 0.7, 1.2, 4.2a–4.2b and 5.3–5.5, three supplier-contract subsections and the References (lines 945–950) cite teschl, bms02, gj78, katz-gkm, laumon-swan and rs96 by "line N". A reader holding the published text cannot use these; the theorem, equation and page locators beside them are enough, so the "line N" parts can go. Unchanged since the previous review.

## N02 — §0.5 is realised at the pin and could name its declarations

The pinned Tau Ceti has `Set.clippedBottom` with `Set.clippedBottom_eq_sInf_insert`, `Set.clippedBottom_le_of_mem`, `Set.le_clippedBottom` and `Set.clippedBottom_empty` (in `TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.lean`): the definition, the three API facts and the first Check of §0.5. The status file at this head reports §0.5 done, while the README names none of them. An `*In Tau Ceti:*` line after the statement of §0.5 would tie the two together; the statement and Checks stay as they are.

## Previous findings

- none: the previous report (of `1d53fcf`) had no finding (R) and no small correction. Its other remark:
- N01 — not repaired: the 30 "line N" citations are unchanged (the README is byte-identical to `1d53fcf`); written again above as a format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Status text on §0.5 ↔ README §0.5 ↔ `Set.clippedBottom` at the pin | S=∅; {21/100}; {1/3} | pin: sInf(insert (1/4) S). ∅→1/4; {21/100}→21/100; {1/3}→1/4. README Checks: 1/4, 21/100, 1/4 | agree | none (N02) |
| §0.5 upper comparison: README "{1/4}∪S bounded below" ↔ pin `BddBelow S` | S=(−∞,0] | {1/4}∪S bounded below iff S is; unbounded S: real sInf is junk 0, not ≤ −1, so the hypothesis is needed on both sides | same hypothesis | none |
| Status text on §3.3 (sampled) ↔ README §3.3 ↔ `TauCeti.exists_norm_dualMellinCutoffKernel_le_rpow` | σ=1/2, β₀=2/5, ε=1/10; σ+β₀=1 | κ=1−β₀, Re β−κ=σ+β₀−1=−1/10; pin needs c≥0, c>−1/10: c=0 gives O(1); README: 1+x^(1−β₀−σ−ε)=1+x^0. Collision: c=ε, both x^(−ε) | agree; pin's G is pole-free on Re w<κ, README's ratio still to be fed in, as the status text says | none |
| Status text on §4.3 identity ↔ `gauss_power_even_average_bound` in Suggested.lean | q=3, k=1, r=1 | no even nonprincipal χ mod 3: left 0; right ((3−1)/2)(Kl₁(1)+Kl₁(−1))−(−1)=ζ+ζ²+1=0. Bound: (q−1)k·q^((k−1)/2)+1=3≥0 | agree | none |
| Status text on §4.4 main term (sampled) | count of (q,χ), Q<q≤2Q | each q has (q−1)/2−1 even nonprincipal χ; Σq over (Q,2Q] ~ (4Q²−Q²)/(2 log Q); half is (3/4)Q²/log Q | agrees with status text and §4.4 | none |
| Status text on §0.1 areas (sampled) | Γ=SL₂(ℤ); Γ(2) | π/3·[PSL₂(ℤ):±Γ]: 1→π/3; Γ(2)∋−1, index 6→2π | agrees with §0.1 Checks | none |

The rows for the untouched statements stand as in the previous review, of `1d53fcf`.

- Change read: 43 lines, all in `STATUS.md` (36) and `PROGRESS.md` (7); both files are identical to `main`'s. `README.md` and `Suggested.lean` unchanged since `1d53fcf`; against the merge base the folder changes 38 lines of the README only, no heading, layer or Lean declaration removed, retitled or added.
- Supplier text: the READMEs of AutomorphicFormsOnReductiveGroups, AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory, AdelicAlgebraicGroups, ArithmeticLocallySymmetricSpaces, SmoothRepresentationsOfLocalGroups, ZerosOfLFunctions, LFunctions and UnboundedOperators are unchanged since `1d53fcf`; GL2AutomorphicRepresentationsAndTransfer changed in two lines of its own Tau Ceti contract, which this roadmap does not cite.
- Library at the pin (Tau Ceti f98bd9c, unchanged since the previous review): 9 declarations opened: `Set.clippedBottom` and four of its lemmas, `TauCeti.dualMellinCutoffKernel`, `TauCeti.exists_norm_dualMellinCutoffKernel_le_rpow` (`TauCeti/NumberTheory/LSeries/ApproximateFunctionalEquation.lean`), `TauCeti.hyperKloosterman`, `TauCeti.DirichletCharacter.evenPrimeTwistSum`.
- Source locators: none in the changed lines; the sampled targets fall in the change only through the status text on §§0.1, 3.3, 4.3 and 4.4, computed above.
- Dependency check: `depcheck: 34 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks rerun at this head: every counter 0 except the count of files changed outside the folder (38: the README files of the 36 other roadmap folders of this pull request and two of their Lean files). Against the merge base the pull request changes 37 folders under `TauCetiRoadmap/` and nothing else.
- Elaboration of `TauCetiRoadmap/CongruenceSpectralGap/Suggested.lean`: three `sorry` warnings only (lines 52, 63, 79).
- Overlaps: no cited id dropped by an open pull request, none defined only by an open revision, none dropped here. Trial merge with #4629: two conflicts (C01), two clean hunks. Declared contracts: `gap:form-rayleigh-core` only, untouched.

Overlap check: read AutomorphicSpectralTheory, SchrodingerOperatorsAndSpectralTypes and MaassForms as in the previous review; nothing changed in what they share with this roadmap. The principal-level isometry, its constant and its component action are owned by AutomorphicFormsOnReductiveGroups §4.7 and cited in §0.5a; the measure match with §0.1 and the closed-operator domains are owned here.

Source independence: changed passages only, 2 compared (the status and progress texts); neither cites a source text and neither is roadmap prose of this pull request. Largest share: lrs95, 28 of 82 source mentions above the References, uncertified with no text held. Contents not compared (no layer added, removed or reordered).

Research link: Layers 1–5 prove Luo–Rudnick–Sarnak's bound (lrs95, 1995), λ′₁(Γ)≥21/100 for congruence Γ, through the Gelbart–Jacquet adjoint lift (gj78, 1978), Rudnick–Sarnak's self-pair positivity (rs96, 1996) and Deligne's hyper-Kloosterman bound as Katz gives it (katz-gkm, 1988). This rests on the README's summary and References.

## Not verifiable

- lrs95 (uncertified, paywalled): the locators of §0.5 (Theorem 1.1 p.387, pp.389–390) and §3.3 (Lemma 3.1 p.396); both sentences are untouched by this change.
- Of the pull requests the description orders against this one, only #4629 was merged on trial in this round; the others are as earlier reviews found them.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder under review counts the 36 other roadmap folders this pull request changes as outside changes; each is one of the pull request's own roadmap folders, with a review of its own.

## Source issues

- none

## For the human reviewers

- **Not tested.** lrs95 has the largest share of the locators (28 of 82 source mentions in `TauCetiRoadmap/CongruenceSpectralGap/README.md`). It is paywalled and recorded as uncertified, so wording and arrangement were not compared with it.
- **Licence.** The References entry for rs96 (`TauCetiRoadmap/CongruenceSpectralGap/README.md`, line 945, untouched here) links a copy on a staff page at empslocal.ex.ac.uk whose owner is not an author. Open pull request #2772 replaces that link.
