# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #6714 at abaf36a)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `4600424`. The change adds one sentence to §7.2, identifying the quadratic idele character `η` of `E/E⁺` with the character `η_{E/E⁺}` of ClassFieldTheory §11.3 (added by this pull request), and adds §11.3 to the `*Needs:*` line. I recomputed the identification on the kernel and on five ideles, resolved every supplier citation of §7.2 at this head, and opened the source §7.2 cites. The previous review raised no findings, so there was nothing to repair. Accepted: no finding, no small correction and one format note. There is one question about untouched text and nothing for a human to decide.

## N01 — The supplier list does not name the new section that §7.2 now cites

In "Results taken from other roadmaps", the entry "Global class field theory: ClassFieldTheory Layers 10–13 (…)" (line 2730) lists what is taken from those layers but not the quadratic character of §11.3. The layer range does cover §11.3, so nothing in the entry is false. Adding "the quadratic character of a quadratic extension, §11.3" to its parenthesis would show a reader what §7.2 now takes from ClassFieldTheory.

## Questions for the author

- Untouched text, the *Origin* of §7.2 (line 1529): does Weil (1956) treat Hecke characters of a CM field with a prescribed restriction to the ideles of `E⁺`? Raghuram, arXiv:2207.03399, §4 gives only the prescribed infinity type (Proposition 25 in §4.3.2, p. 17). It has nothing on the restriction to `𝔸_{E⁺}^×`. If that half comes from Weil, the locator could say so, and "§4" could be narrowed to Proposition 25. I could not read Weil's paper, so I could not check this.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.2 new sentence: `η` (1 on `a·z·z̄`, `a = ā ∈ Eˣ`, else −1 on conjugation-fixed ideles) is `η_{E/E⁺}` of ClassFieldTheory §11.3 | kernel on `𝔸_{E⁺}^×`: §7.2 against the preimage of item 2's `N(C_E)` | both `E⁺ˣ·N(𝔸_Eˣ)`, index 2 (item 2 surjectivity; §12.1) | agree | none |
| same, `E = ℚ(i)`, idele −1 at ∞, 1 at finite places | §7.2: need `a < 0` with `(a,−1)_p = 1` at every finite `p`, against the product formula; §11.3 item 5: `η_∞` = sign | −1 and −1 | agree | none |
| same, `E = ℚ(i)`, `ϖ_3` (inert) and `ϖ_5` (split) | §7.2: `v_3(a)` odd forces `(a,−1)_2 = −1`, so not `a·N(z)`; `ϖ_5 = N(z)` with `a = 1`; §11.3 item 3 | (−1, 1) and (−1, 1) | agree | none |
| same, `E = ℚ(ζ₁₂)`, `E⁺ = ℚ(√3)`: principal −1; idele −1 at one real place only | §7.2: `a = −1` gives 1; second idele needs `a` negative at one real place, a local norm at all finite places: Hilbert product −1, impossible; §11.3 item 5 | (1, −1) and (1, −1) | agree | none |
| §7.3 (affected: cites `η` of 7.2): restriction of a rank-`k` splitting character to `𝔸_{E⁺}^×` is `η^k` | `k = 1`, `χ = υ`, idele with finite part 1 and one negative real component; `k = 0` | `υ = −1 = η`; trivial `= η⁰` | consistent with identification | none |
| §7.2 (b), `υ(ι_w(ϖ)) = −1` at `w = w̄`, under the new identification | 5040 condition: `E = E⁺(i) = E⁺(ζ₃)`, so `E/E⁺` is unramified at finite places and `w = w̄` is inert; §11.3 item 3 gives −1 | −1 and −1 | agree | none |
| §7.2 *Origin* locator, Raghuram §4 | arXiv:2207.03399, §4.3.2, Proposition 25 | CM field, pure infinity type `n_τ + n_τ̄ = w`: an algebraic Hecke character of some modulus exists | supports the infinity-type half | question above |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.2 | ClassFieldTheory §11.3 | yes, at this head (added by this pull request) | yes: the idele class character (item 1), its kernel `N(C_E)` of index 2 (item 2), the sign at real places (item 5) | §11.3 names §7.2 in prose only; no `*Needs:*` edge back |
| 7.2 | ClassFieldTheory §6.1 | yes | yes: finite local reciprocity | unchanged citation |
| 7.2 | ClassFieldTheory §7.1 | yes | yes: absolute local Artin map | unchanged citation |
| 7.2 | ClassFieldTheory §10.1 | yes | yes: archimedean symbols (`infiniteArtinAt_eq_one_iff_of_isReal`) | unchanged citation |
| 7.2 | ClassFieldTheory §11.1 | yes | yes: `globalArtinMap`, `globalArtinMap_local` | unchanged citation |
| 7.2 | ClassFieldTheory §12.1 | yes | yes: `card_ideleClassNormQuotient` | unchanged citation |
| 7.2 | AdelicUnitaryGroupsAndAlgebraicModularForms §3.4 (a) | yes | yes: a conjugation-fixed unit `u ∈ Ô` is `ȳy`, under the 5040 condition | unchanged citation |
| 7.2 | WeilRepresentationsOnBanachSpacesOfData §3.1 | yes | yes: the definition of a splitting character | unchanged citation |

- Source locators checked against the text: one (Raghuram arXiv:2207.03399, §4.3.2, Proposition 25; Raghuram2022 line 719). The other fourteen sampled targets are in text the change neither touches nor affects, so I did not re-verify them.
- Cross-roadmap citations resolved: 8 (table above). §11.3 is new at this head. Main (8cfa2e6) has §§11.1–11.2 and does not have it.
- README at the merge base against the head: 11 layers, none removed or retitled, no item removed. This folder's README is byte-identical to its version on the parent pull request. The other open revision of this roadmap changes only one line, in §9.1, so it does not conflict with §7.2.
- Dependency check: `depcheck: 37 roadmaps, 148 edges, 0 problem(s)`.
- Automatic checks: rerun on this head. The only failure is the one set aside below.
- Elaboration of `Suggested.lean`: exit 0, no warnings. The file is unchanged and declares nothing, so neither the one-tactic probe nor the `#check` comparison applies.
- Pull request text: the description's sentences on this folder ("IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 cite ClassFieldTheory §11.3"; "cites nothing outside `main` and itself"; the five READMEs byte-identical to the parent pull request) match the head.
- Downstream use: not rerun. This is a review of a change, and no statement of the roadmap changed.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, CongruencesOfTwistedThetaLifts, GaloisRepresentationsOfUnitaryEigenforms and ClassFieldTheory. The quadratic character of `E/E⁺` is owned by ClassFieldTheory §11.3, the general character. §7.2 keeps the CM case by its kernel and now cites §11.3. WeilRepresentationsOnBanachSpacesOfData and SiegelWeilAndRallisFormulasOnUnitaryGroups only use the character. The splitting character `υ` is defined in WeilRepresentationsOnBanachSpacesOfData §3.1; its existence and restriction are proved in §7.2 here.

Source independence: changed passages only. I compared 2 passages (the new sentence and the new clause of the `*Needs:*` line) with 1 source (Raghuram §4.3.2) and with the supplier's text; no wording is shared. The arrangement was not compared, since the diff adds, removes and reorders no layer. Largest share of locators: [ShortProof], 47 mentions, not recounted against the other sources.

Research link: the roadmap sets out the class field theory, Selmer-group counts and cyclotomic class-group bounds that the formal proof [ShortProof] of its family's goal uses. They follow Greenberg–Wiles, Kolyvagin and Rubin (1991) and Weil (1956), as the README's own origins give them. This line rests on the README.

## Not verifiable

- A. Weil, *On a certain type of characters of the idèle-class group* (1956), cited in the *Origin* of §7.2: I found no legal copy in the earlier rounds, so the attribution in the *Origin* was not checked against it.

Automatic checks set aside as false positives: the check that nothing changes outside the roadmap folder flags the READMEs of AnalyticNumberTheoryPartI, ClassFieldTheory, FunctionFieldArithmetic and FunctionFieldArithmeticPartII. This pull request revises those four folders, and each has a review of its own. Also, the signature listing read the words "theorem of 2.3" in the module docstring of `Suggested.lean` as two declarations; the file declares none.

## Source issues

- none

## For the human reviewers

- none
