# Review of GaloisActionOnEtaleCohomology (pull request #6292 at 7ea2642)

**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `00ef3d5`, with the pull request's title and description read against this head. The change repairs both corrections of the previous review that concerned the pull request's own text: Layer 3's Dependencies, the scope's import list and the supplier contract now name ClassicalAdicEtaleCohomology §1.11, and §3.1 now says that the topology of §1.11 (ii) is coarser, in some cases strictly, with the degree of its example; each was recomputed and read against §1.11 at this head. Accepted, with no findings; two small corrections and two format notes remain, all four about text this pull request does not touch, none blocking. The description's sentence on this folder agrees with the head. Nothing is left for a human to decide.

## C01 — Untouched text: Scope and ownership, first bullet (line 496), and the PadicPeriodRings contract (line 583), describe PadicPeriodRings §§1.1 and 2.1 as they are not

The bullet says "PadicPeriodRings §1.1 is the case `K/ℚ_p` finite. PadicPeriodRings §2.1 is the complete discretely valued mixed-characteristic case with perfect residue field", and the contract calls §2.1 "the general-base case". On `main` (PadicPeriodRings is not changed by this pull request) Layer 1 works in the generality of that roadmap's Conventions, and §1.1 itself constructs *PadicFieldCompletion* with the jointly continuous action under "No finite-residue-field or local-compactness assumption"; §2.1 is functoriality and the comparison with Mathlib's `ℂ_p`. So §1.1 already covers, for instance, `K = Frac W(𝔽_p(s)^perf)`.

No stated result is touched: both forms stay narrower than §0.2. A separate pull request could write "PadicPeriodRings §1.1 is the complete discretely valued mixed-characteristic case with perfect residue field (*PadicFieldCompletion*), with finite `K/ℚ_p` inside `ℂ_p` as a specialisation; its §2.1 compares that completion with Mathlib's `ℂ_p`", change "Three narrower forms" to "Two", and bring the contract into line.

## C02 — Untouched text: the supplier contract (line 569) still carries the gap `gap:proper-rigid-finiteness`, inherited from `main` and used by §4.4 (d)

No roadmap states that `H^i(X, ℤ/n)` is finite for every quasi-compact quasi-separated rigid space over an algebraically closed `C`; ClassicalAdicEtaleCohomology at this head (Layer 11 ends at §11.3) does not cite huber2007. The statement is huber2007, Corollary 5.6 (printed page 996): quasi-separated adic spaces of finite type over an algebraically closed base, constructible coefficients over a noetherian torsion ring with torsion prime to the residue characteristic. A separate pull request could state it in ClassicalAdicEtaleCohomology as a new section at the end of Layer 11 (§11.4, after §11.3), in that roadmap's generality with this locator, cite §11.4 from §4.4 (d), Layer 4's Dependencies and the contract, and drop the "must provide" line; or state it in this roadmap. Not blocking.

## N01 — §§1.1 and 1.2 cite AdicSpacesPartIV "R4 (*proetale-site-functoriality*)" by layer

The label sits in §R4.3 at this head, and Layer R4 now also holds §§R4.4a, R4.4b and R4.10, which §§1.1–1.2 do not use. "AdicSpacesPartIV §R4.3 (*proetale-site-functoriality*)" at lines 126, 144 and 191 (and 506, 553) would say which section is meant; ClassicalAdicEtaleCohomology's own Needs lines were changed this way in this pull request.

## N02 — Untouched text: about forty locators carry line numbers a reader cannot resolve

For example "(hansenzavyalov2023, proof of Theorem 3.3.2, page 39, line 1706)" in §3.1 and "lines 1602–1605" in §3.2, and file line numbers after declaration names in the Mathlib and Tau Ceti contracts. The theorem number with the printed page, and the declaration's name with its file, already locate each item.

## Previous findings

The previous review, of `00ef3d5`, had no findings (R); its small corrections and format notes are accounted for here.

- C01 (§1.11 missing from Layer 3's Dependencies, the import list and the contract) — repaired: line 372 "ClassicalAdicEtaleCohomology §§1.3, 1.4, 1.11"; line 507 "§1.11 (continuous `ℓ`-adic cohomology and its topology)"; a contract bullet "§1.11: …" at line 561.
- C02 ("coarser" read as strictly coarser; example without its degree) — repaired: line 311 "is coarser … and can be strictly coarser: for `X = ⊔_m Spa(K, 𝒪_K)` and `i = j = 0` it is the product topology".
- C03 (PadicPeriodRings §§1.1, 2.1 misdescribed) — not repaired, untouched text: C01 here.
- C04 (inherited gap) — not repaired, untouched text: C02 here.
- N01 (AdicSpacesPartIV cited by layer) — not repaired: N01 here.
- N02 (line numbers in locators) — not repaired: N02 here.

The repairs introduced no new problem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.1 (changed): topology (ii) is coarser than the inverse-limit topology | any `X_C`, `U ⊆ X_C` quasi-compact open, level `n` | map to `H^i(U, ℤ/ℓ^n(j))` = restriction ∘ projection to discrete `H^i(X_C, ℤ/ℓ^n(j))`; its kernel contains the open kernel of the projection | holds | none |
| §3.1 (changed): "can be strictly coarser", `X = ⊔_m Spa(K, 𝒪_K)`, `i = j = 0` | countably many points; finitely many points; open unit disc, `ℓ ≠ p` | infinite: (ii) kernels `{x : x_m ∈ ℓ^n, m ≤ M}` (product), `ℓ∏ℤ_ℓ` open only `ℓ`-adically. Finite: equal. Disc: `ℓ`-adic both sides, equal | holds; "can be" is right | none |
| §3.1 (changed): the example needs no Milnor correction and no twist | `i = 0`, `j = 0`, any `ℓ` (also `ℓ = char K`) | `lim¹` of `H^{−1} = 0`, so `H⁰_cont = lim_n ∏_m ℤ/ℓ^n = ∏_m ℤ_ℓ`; `i ≥ 1`: groups 0 | holds | none |
| §3.1 changed sentence against its second Check and §1.11's definition | `⊔_{m ≥ 1}` points | Check: naive topology `ℓ`-adic, strictly finer than product, not compact; sentence: (ii) product, inverse-limit `ℓ`-adic | consistent | none |
| Contract bullet §1.11 (added) against ClassicalAdicEtaleCohomology §1.11 | quasi-compact `X`; `X` a point | supplier: `Hⁿ_cont := Hⁿ(Rlim_m RΓ(X, F_m))`, (ii) coarsest for maps to discrete `Hⁿ(U, F_m)`, "`U = X` sufficing" when quasi-compact; bullet says the same. Point: kernels `ℓ^m ℤ_ℓ` both ways | agrees | none |
| Layer 3 Dependencies (changed) against the Needs lines of §§3.1–3.3 | three lists | §3.1 Needs: §§1.3, 1.4, 1.11; Dependencies: §§1.3, 1.4, 1.11; import list and contract: §1.11 present | consistent | none |
| Headline `exists_galois_continuousAut_equiv` (unchanged; cited by Layer 3 through Layers 1–2) | `K` algebraically closed | both sides `{id}`; file elaborates with one `sorry` warning | holds | none |

The rows for untouched statements stand as in the previous review, of `00ef3d5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 (changed paragraph) | ClassicalAdicEtaleCohomology §1.11 (i) | yes, at this head (added by this pull request) | yes: `RΓ_cont = Rlim_m RΓ(X, F_m)`, the towers `ℤ_ℓ(i)`, the geometric groups of `X_C` | a rigid `X_C` is locally strongly sheafy; twist hypotheses agree |
| §3.1 (changed paragraph) | ClassicalAdicEtaleCohomology §1.11 (ii) | yes | yes: topology through the quasi-compact opens, discrete targets, `U = X` enough for quasi-compact `X` | — |
| Layer 3 Dependencies (changed) | ClassicalAdicEtaleCohomology §§1.3, 1.4, 1.11 | yes | yes, as in the Needs line of §3.1 | — |
| Scope import list (changed) | ClassicalAdicEtaleCohomology §1.11 | yes | yes: "continuous `ℓ`-adic cohomology and its topology" is the second half of that section's title and content | — |
| Supplier contract (added bullet) | ClassicalAdicEtaleCohomology §1.11; EnhancedDerivedSheaves §0.3 | yes (this head; `main`) | yes: definition and topology as the supplier states them; derived limits from §0.3 | — |

- Source locators checked against the text: 0 new (the diff adds no source locator; the changed paragraph restates a roadmap section). The seeded sample falls in the changed passages only at §3.1, whose locators the previous review read.
- Library declarations opened at the pin: none new; the diff names no declaration.
- Cross-roadmap citations resolved: ClassicalAdicEtaleCohomology §§1.3, 1.4, 1.11 at this head (§1.11 at line 694 of its README, unchanged in substance since `00ef3d5`); EnhancedDerivedSheaves §0.3 and PadicPeriodRings §§1.1, 2.1 on `main`.
- Automatic checks: all passed on this head; one gap inherited from `main` (C02); the bare `import Mathlib` note gets no remark. Elaboration of `Suggested.lean`: one `sorry` warning (line 120), nothing else; no `set_option`; file unchanged since `00ef3d5`, so the 3 elaborated types are as compared before.
- Dependency check: `depcheck: 36 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: 5 layers at the merge base and at the head; no heading or Lean declaration removed or added; the folder differs from `main` by 9 lines of README. The pull request changes no path outside the folders it owns.
- Pull request text: the title names sections added to seventeen roadmaps, of which this is not one (it gains no section). The description's sentence on this folder, read in the live description beyond the quoted part (that §3.1 identifies its continuous ℓ-adic cohomology with ClassicalAdicEtaleCohomology §1.11, and "§3.1 adds that its inverse-limit topology is §1.11's for quasi-compact X_C with vanishing Milnor term, and finer, in some cases strictly, for X_C not quasi-compact"), agrees with line 311; no heading, declaration or supplier roadmap changes, so nothing about this folder is left unstated.
- Downstream use: not rerun (incremental re-review; no headline altered).

Overlap check: read ClassicalAdicEtaleCohomology (this head and `main`), EtaleCohomologyFoundations, DiamondEtaleCohomology. One object is shared, the continuous `ℓ`-adic cohomology of `X_C`: its group and topology are owned by ClassicalAdicEtaleCohomology §1.11 (earlier in the merge order), its Galois action by §3.1 here, and each names the other's part. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 3 passages (the changed sentence of §3.1, the import-list clause, the contract bullet) compared with 2 sources (hansenzavyalov2023, proof of Theorem 3.3.2; milneLEC §19), none shared; they restate a roadmap section, not a source. Largest share stacks03N1, 15 of 69 locators (count of an earlier review, text unchanged); no layer added, removed or reordered, so contents not compared.

Research link: Layer 3's `ℓ`-adic groups with their Galois action are those whose inertia action Hansen–Zavyalov 2023 (Theorems 3.3.1–3.3.2) studies, and Scholze 2013 treats the `p`-adic case; rests on the README's summary and on hansenzavyalov2023 read at printed page 39.

## Not verifiable

- huber1996, huber1994, sga4half, serreGC1997: settled as uncertified; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- none
