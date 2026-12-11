# Review of ProfiniteCohomologyPartII (pull request #5319 at 9699a59)

**Verdict:** accepted

**Summary.** An incremental re-review of the 75 lines changed since `9998ec0`: accepted, with no finding. The one mathematical change, in §0.4 and in the DGAInfinity contract, repairs the previous small correction: the README now says that DGAInfinity §8.5 applies for `n ≥ 2`, with `1 × 1` blocks and the opposite sign of the value, and that for `n = 1` every value is `0`; this was recomputed on the triple product over `ℤ/3`. The rest of the change is `main`'s generated progress and status text, merged in. One small correction remains, in untouched text (the characteristic-`p` gap inherited from `main`), and no format note; nothing is left for a human to decide.

## C01 — Untouched text: `README.md` §7.4 (line 1210), the Layer 7 Dependencies (line 1323) and the ProfiniteCohomology contract (line 2061) still declare the characteristic-`p` vanishing of `H²(Γ_K, ℤ/p)` as a gap against ProfiniteCohomology Layer 9

The characteristic-`p` half of the easy local case of 7.4 rests on a statement no supplier makes: ProfiniteCohomology on `main` has no Artin–Schreier sequence and states no bound `cd_p(Γ_K) ≤ 1` for a field of characteristic `p` (its section on cohomological dimension explicitly leaves the values for Galois groups to other roadmaps). The text is `main`'s and this change does not touch it, so it does not block. The repair is the usual one: state it in ProfiniteCohomology as a new section at the end of Layer 9 and cite that section in place of the token, or state it in this roadmap.

## Previous findings

- The previous report (of `9998ec0`) had no finding; its two small corrections are accounted for here.
- C01 of the previous report — repaired: "For `n ≥ 2` this is DGAInfinity §8.5 for `1 × 1` blocks in `C•_cts(Γ, R)`, which has the same defining systems and gives each the negative of its value in 0.3; for `n = 1` every value is the empty sum `0`"; the contract entry now says "of `n ≥ 2` adjacent inputs".
- C02 of the previous report — not repaired (untouched text, inherited from `main`): "*Needs:* ProfiniteCohomology Layer 9 (gap:char-p-galois-h2-vanishing)". Written again as C01 above.

## Verified sound

| Statement | Instance | Computed on one side | Computed on the other | Result | Change |
|---|---|---|---|---|---|
| §0.4, new sentence: §8.5 has the same defining systems and the negative value (`n ≥ 2`) | `Γ = ℤ/3`, `R = 𝔽₃` trivial action, `n = 3`, inputs `(χ, χ, χ)`, `χ = id`; all 27² pairs `(a₀₂, a₁₃)` enumerated | §0.3: 9 systems (`d a_ij = −Σ`), each with `dδ + δ² = 0` in blocks `(0,2)`, `(1,3)`; value set `{v}`, `v ≠ 0`, `|B²| = 9` | §8.5: the same 9 systems, value set `{−v} ≠ {v}` | holds: same systems, values negated | none |
| same, second and third inputs | `(χ, −χ, χ)` and `(χ, 0, χ)` | §0.3: `{−v}`; `{0}` | §8.5: `{v}`; `{0}` | negatives in each case; contains-zero agrees | none |
| §0.4, new clause for `n = 1` | any `Γ, R`; `a₀₁` and `a₀₁ + du` | §0.3: no entry besides `a₀₁`, no equation, value the empty sum: `V = {0}` on both sides | §8.5 assumes `n ≥ 2`, so is not invoked | holds | none |
| §0.4 at `n = 2` against the first Check of §0.3 | `Γ = ℤ/3`, `χ ∪ χ` | §0.3: `{−[χ ∪ χ]}`; `χ ∪ χ` is a coboundary (class `0`) | §8.5: `{[χ ∪ χ]} = {0}` | consistent | none |
| Contract entry for §8.5 (changed) | against §8.5's hypotheses | contract: unital DG algebra or DG category, any commutative ring, `n ≥ 2` | §8.5: with or without unit, `n ≥ 2`, `p_i ≥ 1`, any commutative `k` | covered | none |
| §7.4, characteristic-`p` case (inherited gap) | `K = 𝔽_p((t))` | needed: `H²(Γ_K, ℤ/p) = 0` | no section of ProfiniteCohomology on `main` states it | unowned since `main` | C01 |

The rows of the previous review, of `9998ec0`, for the untouched statements stand as they are there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.4 | DGAInfinity §8.5 | yes, at this head (end of Layer 8, after §8.4) | yes: for `n ≥ 2`, `V(a) = V(a + du)` for `1 × 1` blocks of degree-one cocycles and degree-zero `u_i`, over any commutative ring | sign of the value opposite, now said in §0.4 |
| §0.4 | ProfiniteCohomology Layer 2 | yes, on `main` | yes: the explicit low-degree complex (unchanged) | — |
| Contract entry | DGAInfinity §8.5 | yes | yes, with `n ≥ 2` | — |

- Change since `9998ec0` in the folder: `README.md` 7 lines (the §0.4 sentence and the §8.5 contract entry); `PROGRESS.md` and `STATUS.md` are byte for byte `main`'s (the folder's difference from `main` is `README.md` alone, 11 insertions and 10 deletions). No file outside the pull request's own folders changes.
- DGAInfinity §8.5 since `9998ec0`: two clarifying clauses (the sign `dα = α²` reading the value from the corner of `dα − α²`; the DG-category case run in the matrix algebra over the disjoint union); neither alters what §0.4 uses.
- Record: 12 layers at the merge base and at this head; no heading or Lean declaration removed, added or restated.
- Source locators: none in changed text is new; the HW §7, p. 26 locator of §0.4 is unchanged and was read by the previous review. No target of the seeded sample lies in a changed passage.
- Cross-roadmap citations resolved: 3 (table above). The one other open pull request that changes this folder merges cleanly with this head; no id cited here is dropped or defined only by an open revision.
- Elaboration: `lake env lean` on `Suggested.lean` gives no error and 8 `sorry` warnings; the file is unchanged since the merge base and its 17 elaborated signatures show no lost binder.
- Automatic checks: all pass on this head. Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the title, the DGAInfinity row of the table of new units, the note on the sign and on `n ≥ 2`, and the note that the generated status file still names the closed declaration all agree with this head.

Overlap check: read ProfiniteCohomology (main), ArithmeticGaloisDuality (main), DGAInfinity (main and this head); the one shared object of the changed text, gauge invariance of degree-one matric Massey products, is owned by DGAInfinity §8.5 and cited here.

Source independence: changed passages only; 2 passages (the §0.4 sentence, the §8.5 contract entry) compared with 1 source (HW §7), none shared; largest share HW, 38 of 42 parenthesised locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7–8 give the local refined lifting and local Massey vanishing that Harpaz–Wittenberg (2019) use for Massey vanishing over number fields; Layer 1 is Dwyer's (1975) criterion, Layer 4 rests on Michailov (2013) and Moravec (2012). Rests on the README's Summary and References and on HW §7.

## Not verifiable

- Dwyer, Theorem 2.4: settled as cited by its locator alone; the change does not touch it.

## Source issues

- none

## For the human reviewers

- none
