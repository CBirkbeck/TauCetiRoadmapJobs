# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #4629 at 84b73bd)
**Verdict:** accepted

**Summary.** Accepted: no finding and no small correction; two format notes on text this pull request does not change are carried, neither blocking. Since the head of the previous review the folder changed only in its generated `PROGRESS.md` and `STATUS.md`, both brought in by a merge of `main`; the pull request's own change is still seven citation lines of the README, and the title and description still describe it. The kinds in the fingerprint record could not be verified; nothing is left for a human to decide.

## N01 — Untouched text: README §1.2, line 154, presents an undeclared proposed name as code

In `TauCetiRoadmap/ComplexMultiplicationAndExplicitReciprocity/README.md`, `cmSerreTensor M A` is in code font, but `Suggested.lean` declares no such name, so a reader cannot tell a proposed name from a declaration. Writing “which we call the CM Serre tensor” would do. This belongs in a separate change.

## N02 — Untouched text: README §§0.2 and 1.2 use target titles as lower-case noun phrases

In `TauCetiRoadmap/ComplexMultiplicationAndExplicitReciprocity/README.md`, lines 158–175, phrases such as “serre tensoring by a CM ideal” stand in running prose as references to a target; quoting or capitalising the title would make the reference visible. This belongs in a separate change.

## Previous findings

The previous report had no R findings and no small corrections.

- N01 — not repaired: `cmSerreTensor M A` is still in code font at README line 154; carried as N01, on text the pull request does not change.
- N02 — not repaired: “serre tensoring by a CM ideal” still stands lower-case at README lines 158, 160, 167, 171, 173 and 175; carried as N02, on text the pull request does not change.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1, `ψ_{A,j}=r_{l,η}(χ_{A,τ}⁻¹)` has arithmetic Frobenius value `j(ψ_A(v))` (cites AutomorphicGaloisRepresentationsPartII §AG2.0.4) | Gaussian `c=2+i`, norm 5, `l≠5`; control `χ=‖·‖` over ℚ at `p` | Inverse character has uniformizer value `c⁻¹=(2−i)/5` at geometric Frobenius, so arithmetic value `c=2+i`, norm 5 (wrong convention: norm 1/5). Control: uniformizer value `p⁻¹`, arithmetic value `p=ε_l(Frob_p)`, as §AG2.0.4 states | Agrees with the supplier's geometric normalisation | None |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on main (heading “The `l`-adic character `r_{l,ι}(χ)` of an algebraic Hecke character …”) | yes: existence and uniqueness of the avatar, the local identity for `v∤l`, geometric Artin normalisation | this pull request does not change that roadmap |
| §4.1 | ArithmeticGaloisRepresentations §§6.1, 6.2 and 6.4 | yes, on main (“The Tate module”, “Weil pairing and determinant”, “Coefficients and images”) | yes, as in the previous review | this pull request does not change that roadmap |

- Incremental diff since `5ec944d`: 49 lines, all in `PROGRESS.md` and `STATUS.md`, identical to `main`'s; `README.md` and `Suggested.lean` unchanged. Against the merge base `47be388`: 7 README lines replaced, citations only; no layer, heading, target, source, supplier or Lean declaration added or removed.
- Pull request text: “In the other changed READMEs only citations change, or names and numbers that belong to one” describes this folder; the counts recompute at this head to 91 READMEs, 15 `Suggested.lean` files and the one classification file; that file's entries total 2422 editorial and 48 strengthened over 86 roadmaps, as the description says.
- Cross-roadmap citations resolved: 2 (above); source locators newly checked: 0 (no source-based passage changed); library declarations newly opened: 0. The seeded sample falls in no changed passage.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- The worker's automatic checks all passed. Elaboration of `Suggested.lean` rerun: only `sorry` warnings, at lines 72 and 95.
- Dependency check: `depcheck: 161 roadmaps, 1118 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: the previous review read ComplexMultiplicationAndExplicitReciprocityPartII, NonordinaryCMSpecialValues and EllipticCurveModularityPartIIGL2TypeAbelianVarieties; its ownership conclusions stand, nothing shared is added. The other open pull request that changes this roadmap merges cleanly with this one. The avatar is owned by AutomorphicGaloisRepresentationsPartII §AG2.0.4 and cited here.

Source independence: changed passages only; 0 changed source-based passages, so 0 new comparisons. The previous largest-share source was MilneCM; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 4's attached character, `L(E/K)=L(ψ)L(ψ̄)` and the Tate-module splitting are inputs of Burungale–Tian's rank-zero `p`-converse (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1); Layers 2–3 state explicit CM reciprocity (MilneCM §9). Rests on the README's References and on BT read at p.6.

Scope: mainstream mathematics — number theory. Verified through Crossref and Numdam: Shimura, Acta Math. 141 (1978); Gross–Zagier, Invent. Math. 84 (1986); Yang, Math. Ann. 329 (2004); Kato, Astérisque 295 (2004). Streng's reciprocity law is an arXiv preprint resting on Shimura's refereed law. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The worker's fingerprint report could not be made (its check failed or ran out of time), so the kind the record file gives this roadmap's seven changed sections was not verified.

## Source issues

- none

## For the human reviewers

- none
