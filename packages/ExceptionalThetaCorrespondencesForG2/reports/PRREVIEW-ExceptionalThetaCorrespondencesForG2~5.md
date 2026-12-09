# Review of ExceptionalThetaCorrespondencesForG2 (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `6efc72c`. These lines close the declared contract for real unitarity in §10.7 and cite AutomorphicFormsOnReductiveGroups §2.18, which this pull request adds. The checks covered the replacement contract sentence against §2.18 and LL §8.4, the fit of §2.18's bound with the §10.7 consequence, the Needs and Dependencies lines, the dependency direction and the elaboration. The previous review's finding was already repaired on `main`, and the description needs no change for this folder. Accepted, with one small correction (a sentence in Layer 10 still points to supplier gaps that no longer exist) and three format notes. Nothing blocks, and nothing is left for a human to decide.

## C01 — Layer 10's Dependencies still says its supplier gaps are on the Needs lines, but no Needs line of Layer 10 declares a gap any more

A reader who follows this sentence looks for a gap that the change has just removed. At the merge base, the only gap token in Layer 10 was §10.7's real-unitarity contract. At this head, no line from 1520 to 1648 has one, because §10.7 now cites §2.18. In the Dependencies paragraph of Layer 10 (line 1648), the sentence "The exact additional supplier gaps are those on the individual Needs lines" would become "Layer 10 declares no supplier gap", or it could simply be deleted.

## N01 — "its good-range bound" in §10.7 (line 1634) names something §2.18 does not have

§2.18 calls its constant `C_G = max⟨ρ,α∨⟩`, which is 5 for both groups. "Good range" is Vogan's name for a different condition, on the parameter of `A_𝔮(λ)`. "Apply AutomorphicFormsOnReductiveGroups §2.18 only after checking its bound `C_G`" would say what is meant.

## N02 — The new contract sentence (line 1764) keeps "(LL lines 1038–1040)"

That is a line of a text extraction that a reader does not have. "LL, §8.4, proof of Lemma 8.3, p. 25" is the locator a reader can follow.

## N03 — Untouched text: README throughout, line-number locators

Extraction line numbers follow many source locators, for example "(LL line 1024)" in §10.7 and "(GS line 196)" in §0.1. Library line numbers also follow file names in the From Tau Ceti contract (line 1696, such as `GroupScheme.lean:120`, which has already drifted once). For a separate pull request: keep the theorem, section or printed page, and the declaration's name and file, and drop the line numbers.

## Previous findings

- R01 of the previous review (the line of `TauCeti.D4Tripled.groupScheme` was one short): repaired. Line 1696 now reads "TauCeti/Algebra/Lie/D4/Tripled/GroupScheme.lean:120", and `noncomputable abbrev groupScheme` is on line 120 at the Tau Ceti pin 2fd255d. The other six line locators of that paragraph (Carrier.lean:188, E6 GroupScheme.lean:109, Triality/Basic.lean:155, GraphAutomorphism.lean:479, ShortRoot/Basic.lean:173, Serre.lean:267) also match the pin.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Contract sentence, line 1764, against AutomorphicFormsOnReductiveGroups §2.18 (its line 596 at this head) | type C₃; type G₂; trivial module; SL₂(ℝ) | C₃: ρ=(3,2,1), maximum ⟨ρ,(e₁+e₂)∨⟩=5. G₂: (2α+β)∨=2α∨+3β∨, pairing 5. Trivial: Λ=ρ, minimum pairing 1 ≤ 5, excluded. §2.18's explicit C_G=5 gives the contract's existence of C | agrees | none |
| §10.7 consequence consuming §2.18 (H=PGSp₆) | λ=ρ_G₂ under G₂^∨⊂Spin₇; a general regular λ | G₂ coroot pairings at ρ: {1,1,2,3,4,5}. The short coroots are doubled among the restricted B₃ roots, giving {1,1,1,2,2,3,3,4,5}, the C₃ pairings of ρ_H. All G₂ pairings >5 ⇒ all H pairings >5 | fits, under the unshifted matching §10.7 is to prove | none |
| Connectedness in the contract | PGSp₆(ℝ); G₂(ℝ) | PGSp₆(ℝ): two components (sign of similitude); §2.18 restricts to PSp₆(ℝ). Split G₂(ℝ): connected, simply connected group | agrees | none |
| "discrete-series infinitesimal character" for PGSp₆ | ρ_H; image of an integral G₂ parameter | ρ_H=(3,2,1), sum 6 even, so it lies in the C₃ root lattice. The image of X_*(T_G₂) lies in X_*(T_Spin₇)=X^*(T_PGSp₆) | agrees | none |
| §10.7 Needs line (1636) and Layer 10 Dependencies (1648) | existence; order; cycle | §2.18 is at line 594 of AutomorphicFormsOnReductiveGroups at this head. That roadmap is at order 66, this one at 325. §2.18 needs §§2.2, 2.4, 5.4 and RootSystems Layer 4, none of them here | agrees | none |
| Layer 10's closing sentence on gaps (1648) | gap tokens on Layer 10 Needs lines | merge base: 1 (§10.7 real unitarity); head: 0 | stale | C01 |
| LL §8.4, p. 25 (line 1764) | LL lines 1024, 1038–1040 | Page marker 25; the printed running head is "Forum of Mathematics, Pi 25". Proof of Lemma 8.3(i): only discrete series are unitary at discrete-series infinitesimal characters far from the walls, used for Σ∞ on PGSp₆ | agrees; §2.18 also covers G₂(ℝ) | N02 (form) |
| "good-range bound" (1634) | AutomorphicFormsOnReductiveGroups README; this README | 0 uses of "good range" in the supplier; §2.18's constant is C_G | wording | N01 |
| Previous R01 (1696) | D4 `groupScheme` and five other locators at pin 2fd255d | README :120 against declaration line 120; 188, 109, 155, 479, 173, 267 all exact | repaired | none |

- Source locators checked against the text: 1 (LL §8.4, p. 25), the only locator the diff adds or changes. None of the 15 seeded-sample targets falls in a changed or affected passage.
- Library declarations opened at the pin (Tau Ceti 2fd255d): 7 line-numbered locators of line 1696, all exact.
- Cross-roadmap citations resolved: AutomorphicFormsOnReductiveGroups §2.18 (added by this pull request) and §§2.1–2.7, 5.4. That roadmap's downstream-consumers paragraph names this roadmap as a user of §2.18. LocalLanglandsCorrespondenceForG2 also cites §2.18, so the object has one owner.
- Dependency check: `depcheck: 48 roadmaps, 192 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line.
- Automatic checks: every check passed, with one form note on the bare `import Mathlib`. `lake env lean` on Suggested.lean produced no output. The file has no declaration, so the `#check` comparison and the one-tactic probe have nothing to act on.
- Files changed outside the folder: only the pull request's own roadmap folders.
- The board's design plan still lists gap regular-real-unitarity, which the README at this head neither declares nor uses.

Downstream use: §10.7's discrete-series H output, 5 clauses: real G₂×PGSp₆ pair and minimal module → §§10.1, 2.4; Harish–Chandra modules and infinitesimal characters → AutomorphicFormsOnReductiveGroups §§2.1–2.7; central-character matching → §10.7 (own target, HPS); unitary + very regular ⇒ discrete series → AutomorphicFormsOnReductiveGroups §2.18; discrete series and A_𝔮(λ) → AutomorphicFormsOnReductiveGroups §§2.4, 5.4.

Overlap check: read LocalLanglandsCorrespondenceForG2, AutomorphicLFunctionsAndLocalFactorsPartII and MetaplecticAutomorphicForms. The one object the changed passages share is the real unitarity bound for split G₂(ℝ) and PGSp₆(ℝ). Its owner is AutomorphicFormsOnReductiveGroups §2.18, which both this roadmap and LocalLanglandsCorrespondenceForG2 cite.

Source independence: 4 changed passages compared (changed passages only) with 1 source, LL §8.4. They share 2 consecutive words ("discrete series"). The largest share is GS, 88 of 149 locators. Contents were not compared again, because the diff adds, removes and reorders no layer.

Research link: Layer 10 and the local correspondences are the inputs of Gan–Savin's proof of the local Langlands correspondence for G₂ (LL, 2023), and §10.7 is the archimedean step of its globalization in §8.4. Rests on the README and LL §8.4.

## Not verifiable

- HPS (waived), the infinitesimal-character correspondence cited by §10.7: untouched. The change only removes its mention from the contract.
- GS05 (waived) and Var (uncertified): the change does not touch the targets that cite them.

## Source issues

- none

## For the human reviewers

- none
