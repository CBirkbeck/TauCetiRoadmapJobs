# Review of SecondKindIntegralEquations (pull request #10477 at 61f8e5d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `91099eb`. The change rewrites the second Check of §1.2 (the Dirac measure); the old sentence, that the operator "has rank one", was false when the column `k(·, p)` vanishes, and the new text was recomputed and is correct, including its instance `G = [0, 1]`, `p = 0`, `k(x, y) = y`. Accepted: no findings, no small corrections, no format notes. The fingerprint record's kind `strengthened` is right. Nothing new is left for a human beyond the standing notes on the unreadable sources and the author's prior formalization.

## Previous findings

The previous review of this folder (of another pull request, at `2b3a778`) had no findings, small corrections or format notes open; nothing to recheck.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.2 Check: Dirac measure, formula for A and ‖A‖ | μ = δ_p on compact metric G, k continuous | `Aφ(x) = ∫ k(x,y)φ(y) dδ_p = k(x,p)φ(p)`; headline formula: `supₓ ∫|k(x,y)| dδ_p = supₓ |k(x,p)|`; direct: `‖Aφ‖ ≤ ‖φ‖·supₓ|k(x,p)|`, equality at φ ≡ 1 | true, both sides agree | none |
| §1.2 Check: range and rank | φ ≡ c; column nonzero; column zero | `A(c) = c·k(·,p)`, so range = span of `k(·,p)`; dimension 1 if `k(·,p) ≠ 0`, 0 if `k(·,p) = 0` | true | none |
| §1.2 Check: instance `G = [0,1]`, `p = 0`, `k(x,y) = y` | k at (0,1); column at p = 0 | `k(0,1) = 1 ≠ 0`; `k(x,0) = 0` for all x; `Aφ(x) = φ(0)·0 = 0`; ‖A‖ = 0 = `supₓ|k(x,0)|` | true; refutes the old "has rank one" | none |
| §1.2 Check against the headline (norm formula, compactness) | same instance; `k ≡ 1`, any p | zero operator: norm 0 = formula, compact; `k ≡ 1`: `Aφ = φ(p)`, rank 1, norm 1 = formula | consistent with both headlines and with the first Check's pattern | none |
| §1.2 Check against the Summary's Nyström sentence ("a measure without atoms and a nonzero operator") | δ_p | δ_p has an atom, so the Summary's claim says nothing about it | no contradiction | none |

- Source locators checked against the text: 0. The change adds or alters no locator; Kress (2014) and the other three books are cited by locator alone and no legal copy is readable, so the fifteen sampled targets were not checked against the text (see Not verifiable).
- Library declarations opened: none needed; the changed passage names no declaration, and the `*Needs:*` line of §1.2 is unchanged.
- Cross-roadmap citations in the changed section: none (the `*Needs:*` line of §1.2 cites Mathlib only), so no citation table is owed. Consumers of §1.2 on `main` (BoundaryIntegralEquationsAndBoundaryElements, TimeHarmonicScattering §§1.2, 3.x) use the kernel-operator predicate and the compactness statement, not this Check.
- Automatic checks at this head: all pass. Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 91099eb0c3bf (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` at the pins: no error; `sorry` warnings only. The change touches no Lean file, so no signature comparison or one-tactic probe was repeated.
- Record at the merge base against the head: 7 layers, none removed, retitled or added; no heading or item removed. Outside the folder the only change is the pull request's own fingerprint record.
- Fingerprint change: `SecondKindIntegralEquations.1.2`, recorded and read as `strengthened`. The old Check asserted rank one for every kernel; the new one asserts a different, case-split conclusion, so a completion recorded against the old text should not carry over: `strengthened` is the right kind, not a pure rewording.
- Pull request title and description against the head: the instance, the corrected statement, "The fingerprint record is strengthened" and "No Lean file changes" all agree with the head. The linked external run was not opened and nothing rests on it.
- Filed text: none found.

Overlap check: read BoundaryIntegralEquationsAndBoundaryElements, GaussQuadratureErrorsAndExtrapolation, TimeHarmonicScattering (their citations of this roadmap and of §1.2); nothing shared. The change adds no object; the one other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 1 passage (the rewritten Check) compared with 0 sources, because none of the four books could be read; the Check is a computation with no locator and is the pull request's own correction; largest share Kress, by the earlier count 30 of 56 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 3–5 are the collectively compact and projection theory that Kress (2014) and Atkinson (1997) apply to boundary integral equations, named in the README as the downstream consumer; Layer 7 is the Volterra collocation theory of Brunner (2004). Rests on the README's Summary, Downstream consumers and References; the sources were not read.

Scope: mainstream mathematics — the change corrects a Check and adds no section, target or source. The headlines are carried by Kress (Springer, 2014), Atkinson (Cambridge University Press, 1997), Brunner (Cambridge University Press, 2004) and Atkinson–Han (Springer, 2009), venues as the README's References give them; the books themselves were not opened.

## Not verifiable

- Every locator into Kress (2014), Atkinson (1997), Brunner (2004) and Atkinson–Han (2009), including the fifteen sampled targets: no legal copy is readable; Kress is recorded as cited by locator alone. The change touches none of them.
- The external check run linked in the description: not opened; the worker's own checks were run instead.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kress (2014) has the largest share of the locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it. The change adds no passage that cites it.
- **Licence.** The README's "Prior formalization" section (untouched by this change) cites the repository lean-NASC, Apache-2.0, as by the roadmap's author; it was not opened to compare names with `Suggested.lean`.
