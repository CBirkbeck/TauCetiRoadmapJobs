# FIX-PKG-NoPatchRuleByDiagonalizationPartIX~2

This round repairs the package `NoPatchRuleByDiagonalizationPartIX` after the review `REV-PKG-NoPatchRuleByDiagonalizationPartIX` (of 6b3c963). The review has one finding, F01, and three small corrections, C01–C03. All four are applied.

Files changed:
- `packages/NoPatchRuleByDiagonalizationPartIX/README.md`
- `packages/NoPatchRuleByDiagonalizationPartIX/Suggested.lean`

`sources.toml`, `metadata.toml`, `design/plan.json` and `additions.json` are unchanged. The package still adds nothing to a supplier.

## F01 (P2) — applied

Old (6.3, Check "One bonus"): "6.5(i) would compare the cost with N·l(δ) − N·g(δ)·i instead of the limit l(δ) − g(δ)·i that the gate accepts".

New: "… with N·l(δ) + N·g(δ)·i instead of the limit l(δ) + g(δ)·i that the gate accepts (at g(δ) = 1, l(δ) = 0 and i = 2, the cost would be compared with 2N instead of 2)".

Verification:
- The finding is right. NoPatchRuleByDiagonalization §3.4, read at the head of its open pull request, says a gate accepts (j, c) when c(δ) + g(δ)·j ≤ l(δ). A deal uses j = −i (6.4). So the gate accepts c(δ) ≤ l(δ) + g(δ)·i.
- The same bound follows from 6.5(i), where the total charge is cost(δ) − g(δ)·i − l(δ) ≤ 0.
- The same bound follows from the 6.5 Check "The sign of the offset": at g = 1, l = 0, i = 2 the gate accepts exactly when c ≤ 2.

Pattern search: I grepped the README and `Suggested.lean` for every occurrence of `g(δ)`, `l(δ)` and "offset". These are the other places:
- 6.3: the definition, u(i) = −g(δ)·i − l(δ).
- 6.5(i).
- 6.5: the Check "The sign of the offset".
- 9.3: the bounds |bonus_u| ≤ 2D.

Each of these is consistent with acceptance at c ≤ l + g·i. No other sentence had the wrong sign.

## Small corrections (C01–C03) — applied

- **C01.** I deleted `phaseA_of_compressionProperty_of_sparseMinorClass` (11.2) from `Suggested.lean`. I also removed:
  - its "Lean: …" sentence in 11.2;
  - its bullet in the module docstring;
  - "(11.1, 11.2)" in the Conventions "Formal statements".

  The README still states 11.2 as a target. The Conventions now say that 11.2 follows in one step and is stated in the README only, and the docstring lists 11.2 among the README-only targets. A scratch probe confirms that `phaseA_of_compressionProperty φ hSR (msClass_of_gaClass gaClass)` closes the 11.2 statement with no error.

  Two reasons for keeping 11.1 rather than 11.2: 11.1 is the filed statement, and it is the input (I3_φ) that NoPatchRuleByDiagonalization §4.3 names. Neither the board packages, nor main, nor any open pull request cites the deleted name (`roadmaps grep --fixed`: "no match").
- **C02.** The 6.1 "Proved in" line now adds: "The library proves the bounds: the pin takes at most 2L + 1 digits and ℓ_h ≤ 3L + 2; the equality ℓ_h = 3L + 2 is the witness ⌈log₂(D + 1)⌉ = 2L + 1 of the Conventions".
  - Checked in OAI26lib, D/HostCodec.lean (worker cache line 29: `pid_len … = s.L`; line 31: `pin_len … ≤ 2*s.L+1`; line 36: `header_len … ≤ 3*s.L+2`).
  - The other HostCodec citation (8.1, `Scale.fast_invocCodec`) is a fastness statement and claims no equality.
- **C03.** In the 4.2 Check "k ≥ 1 is needed", "(NoPatchRuleByDiagonalizationPartIV §4.1)" became "(NoPatchRuleByDiagonalization §1.4: an emission at cost 0 has no slot)".
  - Base §1.4 defines an emission at cost k as having at most k slots, and says the zero charge is emitted at cost 0 with no slots.
  - Part IV §4.1 states monotonicity, pullback, composition and padding; the fact appears there only as a Check.
  - 4.2's Needs line already cites NoPatchRuleByDiagonalization §1.4, so no edge changes.
  - The Part IV contract line "§§4.1, 4.2 and 4.6: emissions (zero at cost 0, …)" is true as it stands, because the opening of Part IV §4.2 states the zero emission. It is left unchanged.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 6.3 Check "One bonus" (new) | g = 1, l = 0, i = 2; g = −1, l = 0, i = 2; i = 0, l = 0 | 1st: gate c ≤ 0 + 1·2 = 2; bonus at every marked record: c − N·2 ≤ 0 ⇔ c ≤ 2N (N = 2^L ≥ 2, so 2N ≠ 2). 2nd: gate c + (−1)(−2) ≤ 0 ⇔ c ≤ −2 = l + g·i; N copies: c ≤ −2N. 3rd: both limits 0, no discrepancy (the Check's instance has i = 2) | holds for either sign of g | F01 |
| 6.1 "the library proves the bounds" (new) | L = B(10^6); L = 0 | D + 1 = 2^(2L) + 1, so `Nat.clog 2 (D + 1)` = 2L + 1 ≤ 2L + 1 and ℓ_h = L + 1 + (2L + 1) = 3L + 2 ≤ 3L + 2; at L = 0: D + 1 = 2, clog = 1 = 2L + 1 | holds; the library's ≤ and the README's = agree | C02 |
| 4.2 Check, citation (new) | k = 0, k = 1 | k = 0: at most 0 slots, so the emitted vector is the empty sum 0 ≠ e_(a,b) − e_(b,a); k = 1: cost 8·1 = 8 | holds | C03 |
| 11.2 (now README only) | one-term probe on the edited file | `phaseA_of_compressionProperty φ hSR (msClass_of_gaClass gaClass)` elaborates against `CompressionProperty φ → PhaseA φ` | holds | C01 |

Mechanical check of the binders:
- I appended `#check @name` for each of the 105 remaining declarations to a scratch copy of `Suggested.lean` and elaborated it once.
- I compared each elaborated type with the elaborated signatures of the file as it stood before this round: 105 identical, 0 changed. The only missing name is the deleted `phaseA_of_compressionProperty_of_sparseMinorClass`.
- `phaseA_of_compressionProperty` elaborates as `∀ (φ : Reading), SparseMinorClass → MSClass → CompressionProperty φ → PhaseA φ`, as 11.1 states.

## Checks run

- **Elaboration.** I ran `lake env lean` on `packages/NoPatchRuleByDiagonalizationPartIX/Suggested.lean` from the content checkout. It gives six warnings "declaration uses `sorry`" (lines 748, 753, 773, 900, 908, 921) and nothing else. There is no `set_option`, no sorry'd definition and no `lemma`.
- **Dependency check.**

      depcheck: 97 roadmaps, 423 edges, 0 problem(s)

  There is no UPWARD, CYCLE or moved line. One run on the edited README printed "99 roadmaps, 428 edges, 0 problem(s)". Rerunning on both the unedited and the edited README gave 97/423 for each, so that difference came from the open pull-request index, not from this edit.
- **Section check.**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartV (#8014 at a594509)
      sections: 0 finding(s) against 06c4e7130658 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Gate failures.** The brief lists none.

## For the maintainer

- **Changed name.** `phaseA_of_compressionProperty_of_sparseMinorClass` has left `Suggested.lean`. No other roadmap cites it. The README section 11.2 keeps its id and its statement.
- **Unanswered question for the author.** The review asks how the samples of the random Checks of 4.1 and 4.3 were drawn. The earlier reports do not record the sampling, so I added no clause. Both Checks stand beside exhaustive two-term Checks, and the statements they test are proved by their routes.
- **Ownership against open pull requests.** I did not need to recheck ownership: no statement was added, and no citation was re-pointed except the C03 parenthesis, which now points at a section that the Needs line of 4.2 already cites.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §4(b) emission of socket charges | 4.2 | same; only the citation in its Check changed (C03) |
| §6(a) queries | 6.1 | same; the README's ℓ_h = 3L + 2 implies the filed ℓ_h ≤ 3L + 2, which is now named as the library's form (C02) |
| §6(c) the loom of a bus | 6.3 | same; only the Check "One bonus", which goes beyond the filed text, changed (F01) |

## Beyond the filed text

No new targets. The one sentence added beyond the filed text is the numeric instance at the end of the 6.3 Check (2N against 2).
