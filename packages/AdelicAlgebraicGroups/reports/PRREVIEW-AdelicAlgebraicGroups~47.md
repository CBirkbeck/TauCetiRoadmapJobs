# Review of AdelicAlgebraicGroups (pull request #4856 at 1aad0c0)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `7b11bca` (0 lines), so this round read the pull request's title and description against this head. Every sentence of the description that concerns this roadmap agrees with the head: the three new units §2.8, §3.9 and §4.15, the one changed statement (the archimedean condition in §3.1), the three new consumer rows, the citations in the consumer roadmaps, and the stated conflicts with nine other open pull requests. Accepted, with no small correction and one format note carried over, not blocking. Nothing is left for a human to decide.

## N01 — Unit 4.15 needs Mathlib `PontryaginDual` (its *Needs* line names it), which neither the Dependencies of Layer 4 nor the contract *From Mathlib* lists; add it to both.

## Previous findings

The previous report had no findings and no small corrections; its format note at this head:

- N01 — not repaired: `PontryaginDual` still appears only on the *Needs* line of 4.15 ("*Needs:* AA.1.2; AA.2.1; AA.3.1; AA.3.4; Mathlib `PontryaginDual`"); written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.1 Check, cited by the description: conjugates of `O(2)` by nontrivial upper unipotents are excluded | `GL₂/ℚ`, `x ≠ 0`, `diag(a, b)` | `n(−x) diag(a,b) n(x) = [[a, x(a − b)], [0, b]]`; orthogonal iff `a² = b² = 1` and `x(a − b) = 0`; intersection with the torus `{±I}`, index 2 in `{diag(±1, ±1)}` | holds; description's sentence true |
| 2.8 Check, `G_m` over `ℚ_p`, `U = 1 + pⁿℤ_p` | `p = 2, n = 1`; `p = 3, n = 2` | `(1 − 1/2)/1 = 1/2 = 2⁻¹`; `(2/3)/(2·3) = 1/9 = 3⁻²`; both in `ℤ[1/p]`, positive | holds |

The rows for untouched statements stand as in the previous review, of `7b11bca`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.8 (added against `main`; unchanged since `7b11bca`) | ReductiveGroupsPartII, RG2.0 *smooth-group-analytic-charts* | yes, on `main` | yes: analytic charts on `G(K)` for smooth affine `K`-groups, `K` locally compact of characteristic zero, with `μ(O_K) = 1` | covers the nonarchimedean characteristic-zero use of 2.8 |

- Folder against the previous head: `git diff 7b11bca..HEAD` on the folder is empty; against `main` 258 insertions and 1 deletion in the README, three headings added (§2.8, §3.9, §4.15), no heading or layer removed, no Lean declaration changed.
- Description against this head, sentences on this roadmap: 54 files changed, 48 READMEs and six Lean files, in 48 roadmap folders; the table of new units has 23 suppliers and 82 units, this roadmap's row being §2.8, §3.9, §4.15; §3.1's condition is on `S_0`, the maximal split torus whose centraliser is `M_0`; three consumer rows added (two for AutomorphicSpectralTheoryPartII, one for BorelRegulators); a reference entry for BPCZ added.
- Cross-roadmap citations resolved at this head, 6: AutomorphicSpectralTheoryPartII names §3.9 in the *Needs* lines of §§2.1–2.4, the routes of §§2.1–2.3, the Layer 2 dependencies, scope and its contract, and §4.15 in §§4.1, 4.5, 4.7, 4.8; BorelRegulators §3.5 names §2.8; SelmerIwasawaCohomologyPartII no longer names this roadmap; EndoscopicTransferAndUnitaryTraceComparison cites §§2.2, 2.4, 4.1 and no longer cites this roadmap for extension of characters (Layer 2 here states none); AutomorphicLFunctionsAndLocalFactors cites §2.4; ReductiveGroupsPartII RG2.0 as in the table.
- Merge simulations of this README against nine open heads: #3027 (`aba254c`) one conflict, at the end of Layer 2, where it adds a §2.6 and this head §2.8; #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 one conflict each, in the downstream-consumer table. This is what the description says.
- The roadmap as a record: no layer, item or id removed or renumbered against the merge base `cc01c42`.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error.
- Seeded sample: none of its targets falls in a changed passage (there is none); no source locator was re-read this round.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, ArithmeticLocallySymmetricSpaces; nothing shared.

Source independence: 0 passages compared, changed passages only (the folder has no changed passage since `7b11bca`); README-wide the largest share is [Borel]; arrangement not compared, as the change adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and with 4.15 feeds AutomorphicSpectralTheoryPartII; 2.8 feeds BorelRegulators' volume computations. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §2.4.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
