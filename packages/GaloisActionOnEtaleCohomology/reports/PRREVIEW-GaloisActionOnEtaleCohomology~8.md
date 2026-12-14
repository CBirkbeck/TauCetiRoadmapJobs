# Review of GaloisActionOnEtaleCohomology (pull request #6292 at 00ef3d5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `c5d46a6`. The paragraph added to §3.1 and its new citation of ClassicalAdicEtaleCohomology §1.11 were checked against that section at this head; the identification of the continuous groups, the homeomorphism for quasi-compact `X_C` and the comparison of topologies were recomputed on examples, and the supplier citations, the dependency check and the elaboration were rerun. Accepted, with no findings. There are five small corrections and one format note, none blocking. Three of the corrections concern the change: §1.11 is missing from Layer 3's Dependencies and the supplier contract; "coarser" can be misread as "strictly coarser"; and a whole-layer citation of AdicSpacesPartIV R4 now takes in the sections this pull request adds there. The other two corrections and the format note concern untouched text, one of them the finiteness gap inherited from `main`. Nothing is left for a human to decide.

## C01 — §3.1 now cites ClassicalAdicEtaleCohomology §1.11, but Layer 3's Dependencies, the scope's import list and the supplier contract do not name it

Anyone checking what Layer 3 takes from ClassicalAdicEtaleCohomology finds only §§1.3 and 1.4 there. The Needs line of §3.1 (line 328) now reads "ClassicalAdicEtaleCohomology §§1.3, 1.4, 1.11". However, Layer 3's Dependencies (line 372) still say "ClassicalAdicEtaleCohomology §§1.3, 1.4". The ClassicalAdicEtaleCohomology bullet of the scope's import list (line 507) and the list under "From TauCetiRoadmap.ClassicalAdicEtaleCohomology" (lines 555–568) do not mention §1.11 at all.

The smallest fix is to write "§§1.3, 1.4, 1.11" at line 372 and add "§1.11 (continuous `ℓ`-adic cohomology and its topology)" to the import bullet. The contract would also need a bullet along these lines: "§1.11: for a locally strongly sheafy analytic adic space and a tower of sheaves of `ℤ_ℓ`-modules, `RΓ_cont := Rlim_m RΓ(X, F_m)` with its Milnor sequence, and the topology (ii) defined through the quasi-compact opens; applied to `X_C` with the tower `(T_j)_C`."

## C02 — The added comparison's "coarser" is true only in the weak sense, and its example holds in degree 0 only

The sentence says that for `X_C` not quasi-compact "that topology, formed through the quasi-compact opens, is coarser than the inverse-limit topology used here" (line 311). It follows the quasi-compact case, where the two topologies agree, so a reader takes it to mean that they differ. They can also agree when `X_C` is not quasi-compact. Take the open unit disc with `ℓ` invertible in `𝒪_K` and `i = 0`: `H⁰_cont(X_C, ℤ_ℓ) = ℤ_ℓ`. Every nonempty quasi-compact open `U` has `H⁰(U, ℤ/ℓ^m) = (ℤ/ℓ^m)^{π₀(U)}`, and the kernel of the diagonal map from `ℤ_ℓ` is `ℓ^m ℤ_ℓ`. So topology (ii) is the `ℓ`-adic topology, which is the inverse-limit topology. The weak inclusion always holds, because each map to `H^i(U, F_m)` factors through the discrete group `H^i(X_C, F_m)`. Separately, for `X = ⊔_m Spa(K, 𝒪_K)` the group is `∏_m ℤ_ℓ` only in degree 0; the higher groups vanish.

One possible wording: "is coarser, and can be strictly coarser: for `X = ⊔_m Spa(K, 𝒪_K)` and `i = 0` it is the product topology of `∏_m ℤ_ℓ`, while the inverse-limit topology is the `ℓ`-adic one (second Check below)".

## C03 — §§1.1 and 1.2 cite AdicSpacesPartIV "R4" for one label, so they now read as needing the sections this pull request adds to Layer R4

The Needs lines of §1.1 (line 126) and §1.2 (line 144), and Layer 1's Dependencies (line 191), cite "AdicSpacesPartIV R4 (*proetale-site-functoriality*)". At this head that label is in §R4.3 (the pro-étale site and `ν`). Layer R4 now also holds §R4.4a (the big smooth étale site), §R4.4b (the rigid Picard functor) and §R4.10 (pre-adic generic fibres). §§1.1–1.2 use none of them, but a reader or the graph of needs reads the citation as covering the whole layer. In ClassicalAdicEtaleCohomology §§1.1–1.3 this pull request repairs the same citation by writing §R4.3.

The smallest fix is "AdicSpacesPartIV §R4.3 (*proetale-site-functoriality*)" at lines 126, 144 and 191, and optionally at lines 506 and 553.

## C04 — Untouched text: Scope and ownership, first bullet (line 496), and the PadicPeriodRings contract (line 582), describe PadicPeriodRings §§1.1 and 2.1 as they no longer are

The bullet says "PadicPeriodRings §1.1 is the case `K/ℚ_p` finite. PadicPeriodRings §2.1 is the complete discretely valued mixed-characteristic case with perfect residue field". The contract calls §2.1 *PadicFieldCompletion* "the general-base case". PadicPeriodRings on `main` has not changed since the merge base. There, Layer 1 opens with `K` "in the generality of the Conventions", which means characteristic 0, complete for a discrete valuation, with an arbitrary perfect residue field. Its §1.1 constructs *PadicFieldCompletion* with the jointly continuous action and uses "No finite-residue-field or local-compactness assumption". Its §2.1 proves functoriality and the comparison with Mathlib's `ℂ_p`. For example, §1.1 covers `K = Frac W(𝔽_p(s)^perf)`.

No stated result is affected, since both forms remain narrower than §0.2. A separate pull request could write: "PadicPeriodRings §1.1 is the complete discretely valued mixed-characteristic case with perfect residue field (*PadicFieldCompletion*), with finite `K/ℚ_p` inside `ℂ_p` as a specialisation; its §2.1 compares that completion with Mathlib's `ℂ_p`". It would also change "Three narrower forms" to "Two" and update the contract to match.

## C05 — Untouched text: the supplier contract at line 568 still declares the gap `gap:proper-rigid-finiteness`, inherited from `main` and used by §4.4 (d)

No roadmap states that `H^i(X, ℤ/n)` is finite for every quasi-compact quasi-separated rigid space over an algebraically closed `C`. On `main` and at the open heads, huber2007 is cited only in this README. The statement is huber2007, Corollary 5.6 (printed page 996), which applies to a quasi-separated adic space of finite type over `Spa(k, k°)` with `k` algebraically closed, a noetherian torsion coefficient ring with torsion prime to the residue characteristic, and a constructible sheaf. A separate pull request could state it in ClassicalAdicEtaleCohomology as a new section at the end of Layer 11, §11.4 after §11.3, in that roadmap's generality and with this locator, which this README already gives. It would then cite §11.4 from §4.4 (d), from Layer 4's Dependencies and from the contract, and drop the "must provide" line. Alternatively, it could state the result in this roadmap. This does not block.

## N01 — Untouched text: about forty locators carry line numbers that readers cannot resolve

For example, §3.1 has "(hansenzavyalov2023, proof of Theorem 3.3.2, page 39, line 1706)", and the Mathlib and Tau Ceti contracts give file line numbers. Source line numbers refer to a text extraction that readers do not have, and library line numbers drift with each commit. The theorem number with the printed page, and the declaration name with its file, already locate each item.

## Previous review

- The previous review had no findings.
- Its C01 (the PadicPeriodRings description): not repaired; the text is untouched, so it appears here as C04.
- Its N01 (line numbers): not repaired; it appears here as N01.
- Its C02 concerned another pull request's description and does not apply here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.1 (added): `H^i_cont(X_C, ℤ_ℓ(j))` is §1.11's group for `X_C` | `X = Spa(K, 𝒪_K)`, `ℓ ≠ p`, `j = 1`, `i = 0`; `X = ∅` | §3.1: `Rlim μ_{ℓ^n}(C) = ℤ_ℓ(1)`; §1.11 (i): same tower, `ℤ_ℓ(1)`. `∅`: both 0 | holds | none |
| §3.1 (added): homeomorphism for quasi-compact `X_C`, Milnor term zero | closed disc, `ℓ ≠ p`, `i = 0, 1` | `i = 0`: open kernels `ℓ^m ℤ_ℓ` in (ii) and in the inverse limit; `i = 1`: both groups 0 | holds | none |
| §3.1 (added): non-quasi-compact, (ii) coarser | `⊔_m` points, `i = 0`; open unit disc, `ℓ ≠ p`, `i = 0` | `⊔`: product vs `ℓ`-adic, `ℓ∏ℤ_ℓ` open only in the second. Disc: both `ℓ`-adic, equal | true weakly | C02 |
| §3.1 (added): "product topology of `∏_m ℤ_ℓ`" | `⊔_m Spa(K, 𝒪_K)`, `i = 0` and `i = 1` | `i = 0`: `∏_m ℤ_ℓ`, product; `i = 1`: `H¹(Spa(C, 𝒪_C), ℤ/ℓ^n) = 0`, group 0 | degree 0 only | C02 |
| §3.1 second Check against the added paragraph | `⊔_m` points | Check: naive topology `ℓ`-adic, strictly finer than product; added: (ii) is product | consistent | none |
| §3.2 (affected): `TopRep` on the naive group | qcqs `X`, Milnor term zero | added: (ii) equals the inverse-limit topology, so `TopRep` transports unchanged | consistent | none |
| Needs of §3.1 against Layer 3 Dependencies and contract | the three lists | Needs: §§1.3, 1.4, 1.11; Dependencies: §§1.3, 1.4; contract: no §1.11 | §1.11 missing twice | C01 |
| §§1.1, 1.2 Needs: AdicSpacesPartIV "R4 (*proetale-site-functoriality*)" | label located at this head | label in §R4.3; layer now also has R4.4a, R4.4b, R4.10 | reads as 3 unused needs | C03 |
| Scope: "PadicPeriodRings §1.1 is the case `K/ℚ_p` finite" | `K = ℚ_p`; `K = Frac W(𝔽_p(s)^perf)` | main §1.1: both (general base); README: first only | out of date | C04 |
| §4.4 (d) via `gap:proper-rigid-finiteness` | huber2007 Cor. 5.6; all roadmaps searched | Cor. 5.6: finite type for quasi-separated finite-type `X` over algebraically closed `k`; no roadmap states it | still unowned | C05 |
| Headline `exists_galois_continuousAut_equiv` | `K = ℂ_p`; `K = ℚ_p`, `σ(√p) = −√p` | `ℂ_p`: `G_K` trivial, continuous automorphisms `{id}`, bijection of singletons; `ℚ_p`: `e σ` moves `√p` | elaborates, `sorry` only | none |
| Sample §3.1: hansenzavyalov2023 Thm 3.3.2 proof; milneLEC §19 | text at locators | hansenzavyalov2023 line 1706 (printed p. 39): `H^i(ℤ_ℓ) = lim H^i(ℤ/ℓ^n)`; milneLEC line 4808 (p. 123): same definition | supports naive group | N01 only |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 (added paragraph) | ClassicalAdicEtaleCohomology §1.11 (i) | yes, at this head (added by this pull request) | yes: `RΓ_cont = Rlim_m RΓ(X, F_m)`; geometric groups of `X_C` with pulled-back tower | rigid `X_C` is locally strongly noetherian, so in its scope |
| §3.1 (added paragraph) | ClassicalAdicEtaleCohomology §1.11 (ii) | yes | yes: topology through quasi-compact opens; maps to `Hⁿ(X, F_m)` suffice for quasi-compact `X`; product topology on `⊔` points | — |
| §3.1 Needs | ClassicalAdicEtaleCohomology §1.3 | yes | yes: `Ẑ_p = lim_r ν*ℤ/p^r` on locally noetherian `X` over `ℚ_p` | only its Needs line changed here |
| §3.1 Needs | ClassicalAdicEtaleCohomology §1.4 | yes | yes: `μ_n`, twists, reduction maps of twisted towers | unchanged |
| §3.1 Needs | EnhancedDerivedSheaves §0.3 | yes (main) | yes: *ClassicalDerived.inverseLimits*, module comparison, Milnor sequence | unchanged |

- Source locators checked against the text: 3 (hansenzavyalov2023 line 1706; milneLEC line 4808; huber2007 Corollary 5.6, line 963, printed p. 996, for the repair in C05).
- Library declarations: `Suggested.lean` is unchanged. The elaborated types of its 3 declarations were compared with the README; no binder is lost.
- Cross-roadmap citations resolved: ClassicalAdicEtaleCohomology §§1.3, 1.4, 1.11 and AdicSpacesPartIV §R4.3 at this head; EnhancedDerivedSheaves §0.3 and PadicPeriodRings §§1.1, 2.1 on `main`, unchanged since the merge base.
- Automatic checks: all passed. One gap is inherited from `main` (C05); a bare `import Mathlib` note gets no remark. `lake env lean` on `Suggested.lean`: one `sorry` warning at line 120 and nothing else; no `set_option`.
- Dependency check: `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`. ClassicalAdicEtaleCohomology comes before this roadmap in the merge order.
- Record: 5 layers at the merge base and at the head. No heading or Lean declaration is removed or added, and no file outside `TauCetiRoadmap/` is changed.
- Pull request text: the description's sentence on this folder ("§3.1 adds that its inverse-limit topology is §1.11's for quasi-compact X_C with vanishing Milnor term, and finer for X_C not quasi-compact") agrees with the head, and the description leaves nothing about this folder unstated.
- Downstream use: not rerun, since this is a review of a change and no headline is altered.

Overlap check: read ClassicalAdicEtaleCohomology (this head and `main`), EtaleCohomologyFoundations and DiamondEtaleCohomology. One object is shared, the continuous `ℓ`-adic cohomology of `X_C`. Its group and topology are owned by ClassicalAdicEtaleCohomology §1.11, which comes earlier in the merge order; its Galois action is owned by §3.1 here, and each section names the other's part. EtaleCohomologyFoundations §F.4.2 is the scheme analogue, and DiamondEtaleCohomology shares nothing. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only. 2 passages (the added paragraph and the changed Needs line) were compared with 2 sources (hansenzavyalov2023, proof of Theorem 3.3.2; milneLEC §19), and no wording is shared; the paragraph restates a roadmap section, not a source. The largest share of locators is stacks03N1, 15 of 69. No layer is added, removed or reordered, so the contents were not compared.

Research link: Layer 3's `ℓ`-adic groups with their Galois action are those whose inertia action Hansen–Zavyalov 2023 (Theorems 3.3.1–3.3.2) studies, and Scholze 2013 (Theorem 5.1) gives the `p`-adic case; this rests on the README's summary and scope and on hansenzavyalov2023, read at page 39.

## Not verifiable

- huber1996, huber1994, sga4half, serreGC1997: settled as uncertified; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- none
