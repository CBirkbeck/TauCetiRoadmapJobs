# Review of ArithmeticGaloisDuality (pull request #9832 at 149600b)
**Verdict:** accepted

**Summary.** Possibly out of scope: §R02.4.10 is stated by no source in this form (an existence statement beside Milne's Proposition II.2.6); a maintainer has already ruled the pull request in scope. An incremental re-review: the folder has not changed since the review of `149600b`, which accepted it, so this round reads the pull request's title and description against the change. The description now states the list lines the change adds, which the previous review asked for. Accepted, with two small corrections on the description and two format notes carried over, none blocking; the scope question stays with a human.

## C01 — The description does not say that ArithmeticGaloisDuality gains a supplier, nor that §R02.4.10 rests on sections only open revisions state

The description says ArithmeticGaloisDuality gains "three in its supplier contracts, one under Tau Ceti and two under further roadmaps", without naming the roadmaps. One of them is new to this roadmap: the README at the merge base `8c4420f` does not name GaloisActionOnEtaleCohomology anywhere, and the head names it four times (the `*Needs:*` line of §R02.4.10, its proof sketch, the Dependencies bullet at lines 4715–4718, the contract entry at lines 8361–8368). The sections §R02.4.10 uses, the Frobenius fibre sequence (§2.7 at the head of #8864) and the Godement cochains on the small étale site (SchemeAndStackFoundations §2.28 at the head of #7685), are on main in neither roadmap. A reader of the prose learns of the first only from the generated task list and of the second only from the merge order, where nothing ties them to this folder.

Text that would be right, after "two under further roadmaps": "these name GaloisActionOnEtaleCohomology, which ArithmeticGaloisDuality did not cite before, and SchemeAndStackFoundations; §R02.4.10 uses one section of each that only their open revisions state (#8864 and #7685), so this folder merges after both".

## C02 — The description says that nothing changes outside the roadmap folders and does not mention the fingerprint-change record the pull request adds

The Validation line says that the diff outside the roadmap folders has no path, so a reader expects every change to lie in a roadmap folder. The pull request changes six files, and one lies in none of the three roadmap folders: `goals/fingerprint-changes/ArithmeticGaloisDuality-c52afb79.toml` (127 lines), which classifies the 16 units of Layer R02.4 whose fingerprints the two new Dependencies bullets change. The file is required and its entries are right; the description leaves it unstated. One sentence would do: "The pull request also adds `goals/fingerprint-changes/ArithmeticGaloisDuality-c52afb79.toml`, recording the 16 fingerprint changes in Layer R02.4 as editorial."

## N01 — Two supplier sections of §R02.4.10 are cited by layer and description, not by id

The `*Needs:*` line of §R02.4.10 (lines 4644–4647), the Dependencies bullet (lines 4715–4718) and the contract entry (lines 8361–8368) cite "GaloisActionOnEtaleCohomology Layer 2 (its section on the Frobenius fibre sequence over a finite field)" and "SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site)". Both sections exist only at the heads of open revisions (§2.7 in #8864, §2.28 in #7685), so the wording is the workable one today. Once they are on main, the ids would let a reader and the schedule find the one section instead of the whole layer.

## N02 — Untouched text: the tower comparison names still omit their namespace

In `TauCetiRoadmap/ArithmeticGaloisDuality/README.md`, lines 4820–4821, 4843, 8055–8056 and 8306, `Tower.toModuleFunctor`, `Tower.limComparison` and `Tower.limOneComparison` are declared under `TauCeti.CompactCoefficients` (`TauCeti/Algebra/Category/ModuleCat/Tower/AddCommGroup.lean`). Inherited from main; it belongs to a separate change.

## Previous findings

The previous report has no finding (no R01); its other remarks, at this head:

- C01 — repaired: the description now reads "ArithmeticGaloisDuality also gains entries for the inputs of its two new sections, two in the Dependencies of Layer R02.4 and three in its supplier contracts, one under Tau Ceti and two under further roadmaps"; the counts match the diff.
- N01 — not repaired: the citations by layer and description stand (lines 4644–4647, 4715–4718, 8361–8368); written again as N01.
- N02 — not repaired, untouched text: written again as N02.

## Verified sound

The diff since `149600b` is empty, so it changes no statement. One row for each statement the description names:

| Statement | Instances tried | Computed: one side | Computed: other side | Result | Change |
|---|---|---|---|---|---|
| R02.4.9, `H³_c(U, μ_ℓ)` has `ℓ` elements, as coinvariants of `φ` on `H²_c(U_k̄, μ_ℓ)` | `U = 𝔾_m` over `𝔽_5`, `ℓ = 3`; over `𝔽_3`, `ℓ = 2` | `H²_c(𝔾_m,k̄, μ_ℓ) = μ_ℓ(−1) = ℤ/ℓ`, `φ` trivial; coinvariants `ℤ/ℓ`: 3 and 2 elements | statement: `ℓ` elements, 3 and 2 | agree; no condition `ℓ ∣ q − 1` needed | none |
| R02.4.10 (c), `tr` takes the value `1/n` when the degrees are coprime | missing points of degrees 2 and 3, orders `−1` and `1`; `𝔾_m`, `u = (T, 1)`, `n = 3` | `2·(−1) + 3·1 = 1`; `𝔾_m`: total order `1` | value `1/n`; `1/3`, where the opposite sign gives `2/3` | holds, and (b) fixes the sign | none |

The rows for the other statements stand as in the previous review, of `149600b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R02.4.9 | EtaleCohomologyFoundations §0.11 | yes | yes | curve duality, finite Tor amplitude |
| R02.4.9 | EtaleCohomologyFoundations §F.0.1 | yes | yes | finite locally constant sheaves |
| R02.4.9 | EtaleCohomologyFoundations §F.2.5 | yes | yes | compact support, field-extension exchange |
| R02.4.9 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness, affine Artin vanishing |
| R02.4.9 | EtaleCohomologyFoundations §F.3.0 | yes | yes | vanishing above twice the dimension |
| R02.4.9 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_galois_comparison`, `hochschildSerre_galois_covering` |
| R02.4.10 | GaloisActionOnEtaleCohomology Layer 2 (Frobenius fibre sequence) | at the head of #8864 (§2.7, resolved again this round), not on main | yes | every abelian sheaf after derived reduction mod `m`; C01 |
| R02.4.10 | SchemeAndStackFoundations Layer 2 (Godement cochains on the small étale site) | at the head of #7685 (§2.28, resolved again this round), not on main | yes | strict functoriality, degreewise exactness; C01 |
| R02.4.10 | SchemeAndStackFoundations §2.11 | yes | yes | `hilbert90` |
| R02.4.10 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_cohomology_limits`, `hochschildSerre_galois_covering` |
| R02.4.10 | SchemeAndStackFoundations §2.16 | yes | yes | `curve_Gm_cohomology`, degree sequence |

The nine ids on main were resolved again by this round's section check; what each states was read at `149600b`, the same text, in the previous review.

- Description against the change: 216 insertions and no deletion in this folder; headings added §R02.4.9 and §R02.4.10, titled as the description gives them; two Dependencies bullets (lines 4713–4718), one entry under `### From Tau Ceti (pinned)` (lines 8248–8255), two under `### From further roadmaps` (lines 8361–8373): the description's counts hold. No layer, item or Lean declaration removed or renumbered.
- Supplier names at the merge base and at the head: GaloisActionOnEtaleCohomology 0 and 4 occurrences; EtaleCohomologyFoundations 3 and 14; SchemeAndStackFoundations 19 and 35. All three are on main.
- Dependency check, my run: `depcheck: 168 roadmaps, 1159 edges, 0 problem(s)`. Section check, my run: `sections: 0 finding(s) against 8c4420fa5c26`.
- Elaboration, my run: `Suggested.lean` elaborates with `sorry` as the only warning; it and `metadata.toml` (`core = true`) are identical to the merge base. The worker's automatic checks all passed at this head.
- Fingerprints: 16 units of Layer R02.4 recorded `editorial` and read so by the check; each changes only through the two new Dependencies bullets. Correct.
- Outside the folder: only the pull request's own two other folders and its record file.
- Seeded sample: none of its targets lies in changed text (there is none); not re-read.
- Filed text: none found.

Overlap check: read SelmerIwasawaCohomology, ArithmeticGaloisRepresentations, InverseGaloisAndArithmeticFundamentalGroups; nothing shared with the added sections. #3027 also edits this README with a textual conflict; the description states the rebase rule. No id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; no passage changed since `149600b`, so none compared this round (the previous review compared 6 passages with 2 sources, none shared); no layer added, removed or reordered.

Research link: §R02.4.9 is the function-field case of Milne's duality for curves over finite fields (*ADT* II, Theorem 3.1, Corollary 3.3); §R02.4.10 is a trace on Milne's `H³_c(U, 𝔾_m)` (II, Proposition 2.6). AbelianDualityOnTori uses both toward Birch–Swinnerton-Dyer over function fields. Rests on the README and Milne's text.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test is in doubt for one added target. §R02.4.10 (an additive trace on `H³_c(U, 𝔾_m)` with prescribed values on cup products of local units) is stated in this form by no source; the README says it asserts existence only, beside Milne, *ADT* (Academic Press 1986; second edition BookSurge 2006), II, Proposition 2.6. §R02.4.9 is Milne II, 3.1 and 3.3. No source is by `CBirkbeck`. A maintainer has ruled this pull request in scope.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- Scope: §R02.4.10 (`TauCetiRoadmap/ArithmeticGaloisDuality/README.md`, lines 4556–4667) is an existence statement no source states in this form; Milne *ADT* II, Proposition 2.6 proves `H³_c(U, 𝔾_m) ≅ ℚ/ℤ`. The pull request is already ruled in scope.
- Order: §R02.4.10 rests on sections that exist only at the heads of #8864 and #7685; this folder should merge after both.
