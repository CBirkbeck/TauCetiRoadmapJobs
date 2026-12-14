# Review of GaloisActionOnEtaleCohomology (pull request #6292 at 00ef3d5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `c5d46a6`. The paragraph added to §3.1 and the new citation of ClassicalAdicEtaleCohomology §1.11 were read against that section at this head; the identification of the continuous groups, the homeomorphism for quasi-compact `X_C` and the comparison of the two topologies were recomputed on examples, and the supplier citations, the dependency check and the elaboration were rerun. Accepted, with no findings; the head is the one the previous review read, so its remarks stand. There are four small corrections and two format notes, none blocking: two corrections concern the change (§1.11 is missing from Layer 3's Dependencies and from the supplier contract; "coarser" reads as "strictly coarser"), two concern untouched text, one of them the finiteness gap inherited from `main`. Nothing is left for a human to decide.

## C01 — §3.1 now needs ClassicalAdicEtaleCohomology §1.11, but Layer 3's Dependencies, the scope's import list and the supplier contract do not name it

A reader who checks what Layer 3 takes from ClassicalAdicEtaleCohomology finds only §§1.3 and 1.4. The Needs line of §3.1 (line 328) reads "ClassicalAdicEtaleCohomology §§1.3, 1.4, 1.11", while Layer 3's Dependencies (line 372) still read "ClassicalAdicEtaleCohomology §§1.3, 1.4", and neither the ClassicalAdicEtaleCohomology bullet of the scope's import list (line 507) nor the list under "From TauCetiRoadmap.ClassicalAdicEtaleCohomology" (from line 555) mentions §1.11.

The smallest change: "§§1.3, 1.4, 1.11" at line 372; "§1.11 (continuous `ℓ`-adic cohomology and its topology)" in the import bullet; and a contract bullet such as "§1.11: for a locally strongly sheafy analytic adic space and a tower of sheaves of `ℤ_ℓ`-modules, `RΓ_cont := Rlim_m RΓ(X, F_m)` with its Milnor sequence, and the topology (ii) formed through the quasi-compact opens; applied to `X_C` with the tower `(T_j)_C`."

## C02 — In the added comparison, "coarser" holds only in the weak sense, and the example is a statement about degree 0

The sentence "for `X_C` not quasi-compact that topology, formed through the quasi-compact opens, is coarser than the inverse-limit topology used here" (line 311) follows the quasi-compact case, where the two agree, so it reads as saying that they differ. They need not. For the open unit disc, `ℓ` invertible in `𝒪_K` and `i = 0`, the group is `ℤ_ℓ`; a nonempty quasi-compact open `U` has `H⁰(U, ℤ/ℓ^m) = (ℤ/ℓ^m)^{π₀(U)}` and the kernel of the map from `ℤ_ℓ` is `ℓ^m ℤ_ℓ`, so topology (ii) is the `ℓ`-adic one, which is also the inverse-limit topology. The weak inclusion always holds, since each map to `H^i(U, F_m)` factors through the discrete `H^i(X_C, F_m)`. The parenthesis names `∏_m ℤ_ℓ` without a degree; for `X = ⊔_m Spa(K, 𝒪_K)` that is `H⁰` only (the higher groups are 0).

A wording that says both: "is coarser, and can be strictly coarser: for `X = ⊔_m Spa(K, 𝒪_K)` and `i = 0` it is the product topology of `∏_m ℤ_ℓ`, while the inverse-limit topology is the `ℓ`-adic one (second Check below)".

## C03 — Untouched text: Scope and ownership, first bullet (line 496), and the PadicPeriodRings contract (line 582), describe PadicPeriodRings §§1.1 and 2.1 as they are not

The bullet says "PadicPeriodRings §1.1 is the case `K/ℚ_p` finite. PadicPeriodRings §2.1 is the complete discretely valued mixed-characteristic case with perfect residue field", and the contract calls §2.1 "the general-base case". On `main` (PadicPeriodRings is not changed by this pull request) Layer 1 opens with `K` "in the generality of the Conventions", and §1.1 itself constructs *PadicFieldCompletion* with the jointly continuous action under "No finite-residue-field or local-compactness assumption"; §2.1 is functoriality and the comparison with Mathlib's `ℂ_p`. So §1.1 already covers, for instance, `K = Frac W(𝔽_p(s)^perf)`.

No stated result is touched: both forms stay narrower than §0.2. A separate pull request could write "PadicPeriodRings §1.1 is the complete discretely valued mixed-characteristic case with perfect residue field (*PadicFieldCompletion*), with finite `K/ℚ_p` inside `ℂ_p` as a specialisation; its §2.1 compares that completion with Mathlib's `ℂ_p`", change "Three narrower forms" to "Two", and bring the contract into line.

## C04 — Untouched text: the supplier contract (line 568) still carries the gap `gap:proper-rigid-finiteness`, inherited from `main` and used by §4.4 (d)

No roadmap states that `H^i(X, ℤ/n)` is finite for every quasi-compact quasi-separated rigid space over an algebraically closed `C`; ClassicalAdicEtaleCohomology on `main` and at this head does not cite huber2007. The statement is huber2007, Corollary 5.6 (printed page 996): quasi-separated adic spaces of finite type over an algebraically closed base, constructible coefficients over a noetherian torsion ring with torsion prime to the residue characteristic. A separate pull request could state it in ClassicalAdicEtaleCohomology as a new section at the end of Layer 11 (§11.4, after §11.3), in that roadmap's generality with this locator, cite §11.4 from §4.4 (d), Layer 4's Dependencies and the contract, and drop the "must provide" line; or state it in this roadmap. Not blocking.

## N01 — §§1.1 and 1.2 cite AdicSpacesPartIV "R4 (*proetale-site-functoriality*)" by layer

The label sits in §R4.3 at this head, and Layer R4 now also holds §§R4.4a, R4.4b and R4.10, which §§1.1–1.2 do not use. "AdicSpacesPartIV §R4.3 (*proetale-site-functoriality*)" at lines 126, 144 and 191 (and 506, 553) would say which section is meant.

## N02 — Untouched text: about forty locators carry line numbers a reader cannot resolve

For example "(hansenzavyalov2023, proof of Theorem 3.3.2, page 39, line 1706)" in §3.1, and file line numbers after declaration names in the Mathlib and Tau Ceti contracts. The theorem number with the printed page, and the declaration's name with its file, already locate each item.

## Previous review

- The previous review read this same head and had no findings.
- Its C01 (§1.11 missing from Dependencies and contract): not repaired; C01 here.
- Its C02 ("coarser", degree 0): not repaired; C02 here.
- Its C03 (the layer-wide citation of AdicSpacesPartIV R4): not repaired; kept as N01, since the citation names its label.
- Its C04 (PadicPeriodRings description) and C05 (inherited gap): untouched text, not repaired; C03 and C04 here.
- Its N01 (line numbers): not repaired; N02 here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.1 (added): the continuous group is §1.11's for `X_C` | `X = Spa(K, 𝒪_K)`, `ℓ ≠ char K`, `j = 1`, `i = 0`; `X = ∅`; `ℓ = char K` | §3.1: `Rlim μ_{ℓ^n}(C) = ℤ_ℓ(1)`; §1.11 (i): same tower, `ℤ_ℓ(1)`. `∅`: 0 and 0. `ℓ = char K`: both sides allow `j = 0` only | holds | none |
| §3.1 (added): homeomorphism for quasi-compact `X_C`, Milnor term zero | `X` a point; closed disc, `ℓ ≠ p`, `i = 0` | both topologies are initial for the same maps to discrete `H^i(X_C, ℤ/ℓ^m(j))`; open kernels `ℓ^m ℤ_ℓ` on each side | holds | none |
| §3.1 (added): non-quasi-compact case, (ii) coarser | `⊔_m` points, `i = 0`; open unit disc, `ℓ ≠ p`, `i = 0` | `⊔`: product versus `ℓ`-adic; `ℓ∏ℤ_ℓ` open only in the second. Disc: `ℓ`-adic on both sides, equal | true weakly | C02 |
| §3.1 (added): "product topology of `∏_m ℤ_ℓ`" | `⊔_m Spa(K, 𝒪_K)`, `i = 0`, `i = 1` | `i = 0`: `∏_m ℤ_ℓ`, kernels for finite unions of points give the product topology; `i = 1`: group 0 | degree 0 only | C02 |
| §3.1 second Check against the added paragraph and §1.11's Check | `⊔_m` points | README Check: naive topology `ℓ`-adic, not compact; added text: (ii) product; §1.11 Check: (ii) product, compact, `ℓ`-adic strictly finer | consistent | none |
| §3.2 (affected): continuity on the naive group | quasi-compact `X`, Milnor term zero | (ii) equals the inverse-limit topology there, so the continuity statement is the same for either | consistent | none |
| §3.1 Needs against Layer 3 Dependencies and the contract | three lists | Needs: §§1.3, 1.4, 1.11; Dependencies: §§1.3, 1.4; contract: no §1.11 | §1.11 missing twice | C01 |
| §§1.1, 1.2 Needs: AdicSpacesPartIV "R4 (*proetale-site-functoriality*)" | label located at this head | label in §R4.3; layer also has R4.4a, R4.4b, R4.10 | label pins it | N01 |
| Scope: "PadicPeriodRings §1.1 is the case `K/ℚ_p` finite" | `K = ℚ_p`; `K = Frac W(𝔽_p(s)^perf)` | `main` §1.1: both covered; README: the first only | out of date | C03 |
| §4.4 (d) through `gap:proper-rigid-finiteness` | huber2007 Cor. 5.6; supplier searched for it | Cor. 5.6 gives finite type for quasi-separated finite-type `X`; supplier Layer 11 ends at §11.3 and does not state it | still unowned | C04 |
| Headline `exists_galois_continuousAut_equiv` (unchanged) | `K` algebraically closed; `K = ℚ_p`, `σ(√p) = −√p` | closed: both sides `{id}`; `ℚ_p`: `e σ` moves the image of `√p`, so `e` is not constant | elaborates, `sorry` only | none |
| Sample §3.1: hansenzavyalov2023, proof of Thm 3.3.2; milneLEC §19 | text at the locators | hansenzavyalov2023 line 1706 (printed p. 39): `ℤ_ℓ` groups as `lim_n`; milneLEC line 4808 (printed p. 123): same definition | supports the naive group | N02 only |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 (added paragraph) | ClassicalAdicEtaleCohomology §1.11 (i) | yes, at this head (added by this pull request) | yes: `RΓ_cont = Rlim_m RΓ(X, F_m)`, the tower `ℤ_ℓ(i)`, geometric groups of `X_C` | rigid `X_C` is locally strongly sheafy; twist hypotheses agree |
| §3.1 (added paragraph) | ClassicalAdicEtaleCohomology §1.11 (ii) | yes | yes: topology through quasi-compact opens; `U = X` suffices for quasi-compact `X`; product topology on `⊔` of points (its Check) | — |
| §3.1 Needs | ClassicalAdicEtaleCohomology §1.3 | yes | yes: étale–pro-étale comparison | only the Needs line changed |
| §3.1 Needs | ClassicalAdicEtaleCohomology §1.4 | yes | yes: `μ_n`, twists, towers | unchanged |
| §3.1 Needs | EnhancedDerivedSheaves §0.3 | yes (`main`) | yes: derived inverse limits and the Milnor sequence | unchanged |

- Source locators checked against the text: 3 (hansenzavyalov2023 line 1706; milneLEC line 4808; huber2007 line 963, Corollary 5.6, printed p. 996, for the repair offered in C04).
- Library declarations opened at the pin: `TauCeti.ModuleTower.lim` and `limOne` (`TauCeti/Algebra/Category/ModuleCat/Tower/Basic.lean`), `isMittagLeffler_of_isArtinian` and `subsingleton_limOne_of_isMittagLeffler` (`TauCeti/Algebra/Category/ModuleCat/Tower/MittagLeffler/Basic.lean`): 4, all present.
- Cross-roadmap citations resolved: ClassicalAdicEtaleCohomology §§1.3, 1.4, 1.11 and AdicSpacesPartIV §R4.3 at this head; EnhancedDerivedSheaves §0.3 and PadicPeriodRings §§1.1, 2.1 on `main`.
- Automatic checks: all passed; one gap inherited from `main` (C04); the bare `import Mathlib` note gets no remark. Elaboration of `Suggested.lean`: one `sorry` warning (line 120), nothing else; no `set_option`; the 3 elaborated types compared with the README, no binder lost.
- Dependency check: `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: 5 layers at the merge base and at the head; no heading or Lean declaration removed or added; the pull request changes nothing outside `TauCetiRoadmap/`.
- Pull request text: its sentence on this folder ("§3.1 adds that its inverse-limit topology is §1.11's for quasi-compact X_C with vanishing Milnor term, and finer for X_C not quasi-compact") agrees with the head; nothing about this folder is left unstated.
- Downstream use: not rerun (a review of a change; no headline altered).

Overlap check: read ClassicalAdicEtaleCohomology (this head and `main`), EtaleCohomologyFoundations, DiamondEtaleCohomology. One object is shared, the continuous `ℓ`-adic cohomology of `X_C`: its group and topology are owned by ClassicalAdicEtaleCohomology §1.11 (earlier in the merge order), its Galois action by §3.1 here, and each section names the other's part. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 2 passages (the added paragraph, the changed Needs line) compared with 2 sources (hansenzavyalov2023, proof of Theorem 3.3.2; milneLEC §19), none shared; the paragraph restates a roadmap section, not a source. Largest share stacks03N1, 15 of 69 locators (count of the previous review, text unchanged); no layer added, removed or reordered, so contents not compared.

Research link: Layer 3's `ℓ`-adic groups with their Galois action are those whose inertia action Hansen–Zavyalov 2023 (Theorems 3.3.1–3.3.2) studies, and Scholze 2013 treats the `p`-adic case; rests on the README's summary and on hansenzavyalov2023 read at printed page 39.

## Not verifiable

- huber1996, huber1994, sga4half, serreGC1997: settled as uncertified; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- none
