# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4856 at 96f2c1d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 46 lines that changed since `1b8ac42`. All of them come from merging `main`: the contracts on BunGAndNewtonStrata for weight fibres and for basic Levi lifts are now citations of that roadmap's §§1.46, 1.48 and 1.49, which are on `main`, and each of those sections states what the citing sections use, with hypotheses that cover the use. Accepted: no finding, two small corrections (both carried from the previous review) and one format note on untouched text, none blocking; nothing is left for a human to decide.

## C01 — Eight open pull requests add a different EndoscopicTransferAndUnitaryTraceComparison §2.17, and the description names one

This roadmap cites EndoscopicTransferAndUnitaryTraceComparison §2.17 (compact closure of the support of orbital integrals on a maximal torus) in the route and *Needs:* line of §3.2, the Layer 3 dependencies, the Scope and ownership and its supplier contract. The description says that #4629 adds a §2.17 on another subject and that this pull request is rebased on it. At their heads #4172, #4186, #4189, #4349, #4355, #4396 and #4628 add a §2.17 to that roadmap as well, so a reader who merges one of those first finds this roadmap's citations of §2.17 pointing at the wrong section. The second to merge renumbers its addition and its citations; the sentence on #4629 would be right if it named all eight ("#4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each add …; whichever of them merges before this pull request, its §2.17 takes a number that README does not use, and the citations in ExcursionOperatorsAndSpectralActionPartII follow").

## C02 — Eleven supplier contracts inherited from `main` stay declared

The README still declares eleven contracts on SmoothRepresentationsOfLocalGroups, HeckeStacksAndLocalShtukas, BunGAndNewtonStrata and EndoscopicTransferAndUnitaryTraceComparison (for example the normalized Bernstein-centre restriction to Levis, the all-weight shriek trace formula, and the identification of the torus comparison map with the cup-product isomorphism of EndoscopicTransferAndUnitaryTraceComparison §1.2(a)), all as on `main`; this pull request adds none. Two fewer than at the previous head: the weight fibres and the basic Levi lifts are now citations of BunGAndNewtonStrata §§1.46, 1.48 and 1.49. Not blocking. The repair is the same as for those: state each in its supplier as a new section at the end of the layer named in the contract and cite it, or state it in this roadmap where it is special to it. The description already says which two it keeps deliberately (the Kazhdan decomposition, in part, and character independence).

## N01 — Sources are still cited by line numbers of a private text extraction

64 lines carry "H26 line N", "HKW22 line N", "FS24 line N", "FU25 line N" or "KAL18 line N" beside the published locators; two of them are in the changed contract paragraphs for BunGAndNewtonStrata §§1.48 and 1.49, which arrived with that text from `main`. A reader with the papers cannot find these. For a separate pull request: keep the theorem, section and printed page, and drop the line numbers.

## Previous findings

- The report on `1b8ac42` had no finding (R).
- C01 (small correction) — not repaired: the description still names only #4629 as a second adder of EndoscopicTransferAndUnitaryTraceComparison §2.17; written again as C01 above.
- C02 (small correction) — partly repaired: eleven contracts stay declared, thirteen before; the two on weight fibres and basic Levi lifts are now citations; written again as C02 above.
- N01 (format note) — not repaired: 64 lines carry "line N" locators; written again as N01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 | BunGAndNewtonStrata §§1.46 and 1.48 | yes, on `main` and at this head | yes | used at `b=1` with `1∈B(G,μ)`: §1.48's `b` is the basic class with `κ(b)=μ♯=0` |
| §1.6 | BunGAndNewtonStrata §§1.46 and 1.48 | yes | yes | dominant μ, basic `b∈B(G,μ)`, elliptic strongly regular `g`: the hypotheses of §1.48 |
| §2.3 | BunGAndNewtonStrata §§1.46 and 1.48 | yes | yes | §1.46 part 3 at `b=1` gives the bijection of classes with the fibre over `[1]`; §1.48 gives one class per weight |
| §2.4 | BunGAndNewtonStrata §§1.46 and 1.48 | yes | yes | for part (b) only |
| §2.5 | BunGAndNewtonStrata §§1.46 and 1.48 | yes | yes | through §2.3 and the trace contract |
| §5.1 | BunGAndNewtonStrata §1.49 | yes | yes | parts 1–3 give `M*`, basic `b_M` over `[b]` and `M≃(M*)_(b_M)`; `E` p-adic there and here |
| §5.3 | BunGAndNewtonStrata §1.49 | yes | yes | part 4 gives the L-group compatibility the Levi square needs |
| §6.1 | BunGAndNewtonStrata §1.49 | yes | yes | as §5.1 |
| §1.3 | SmoothRepresentationsOfLocalGroups §SR.2.2 | yes, at this head (the folder is the pull request's own) | yes | normalised parabolic induction and Jacquet functors, which define `D_ind(G)` and its Levi components |
| §1.3 | EndoscopicTransferAndUnitaryTraceComparison §§1.3 and 1.14 | yes, at this head (the folder is the pull request's own) | yes | §1.3 defines stable conjugacy of strongly regular elements over characteristic 0; §1.14(a) gives the rational classes in a stable class with `inv`; both cover p-adic `E` |
| §1.6 | EndoscopicTransferAndUnitaryTraceComparison §§1.3, 1.13 and 1.14 | yes, at this head (the folder is the pull request's own) | yes | §1.13 gives `e(G)=(−1)^(r(G*)−r(G))` for nonarchimedean `F`: −1 for GL₂ and `D^×`, the sign of the Check |
| §1.6 | GeometricSatakeAndFusion GS4, “Integral identification, normalization and functoriality” | yes, on `main` and at this head | yes | the layer holds §§4.14–4.16, the pinned dual identification and the normalized Satake equivalence that fix `V_μ` and its weights |
| §1.6 | ReductiveGroupsPartII §RG2.5 | yes, on `main` and at this head | yes | §RG2.5.1 gives the dual group with its Galois action, the carrier of `V_μ` |
| §2.3 | EndoscopicTransferAndUnitaryTraceComparison §§1.2(a), 1.3 and 1.14 | yes, at this head (the folder is the pull request's own) | yes | §1.2(a) gives `H¹(F,S)≅(X_*(S)_Γ)_tors` for a torus over a local field; §1.14(a) the bijection of classes with `D(T,G;F)` for strongly regular elements |
| §2.3 | GeometricSatakeAndFusion GS4, “Integral identification, normalization and functoriality” | yes, on `main` and at this head | yes | weight multiplicities `dim V_(μ_m)[λ]` of the dual representation, as in §1.6 |
| §2.3 | ReductiveGroupsPartII §§RG2.5 and RG2.1.5 | yes, on `main` and at this head | yes | §RG2.1.5 defines the algebraic fundamental group and the Kottwitz homomorphism, the target of `X_*(T_g)_Γ → π₁(G)_Γ` |
| §2.3 | BunGAndNewtonStrata §§1.11 and 1.36 | yes, on `main` and at this head | yes | §1.11: κ is a bijection of basic classes with `π₁(G)_Γ`; §1.36: `κ:B(T)≅X_*(T)_Γ` for a torus |
| §2.4 | EndoscopicTransferAndUnitaryTraceComparison §§1.3, 1.14 and 2.18 | yes, at this head (the folder is the pull request's own) | yes | for part (b): §2.18 gives finitely many classes of maximal tori over a local field of characteristic 0, hence one constant for all `g` |
| §2.5 | EndoscopicTransferAndUnitaryTraceComparison §§1.3, 1.14 and 2.16 | yes, at this head (the folder is the pull request's own) | yes | §2.16(b): the character function times the square root of the discriminant norm is locally bounded, for `F` nonarchimedean of characteristic 0 and π of finite length |
| §5.1 | BunGAndNewtonStrata §§1.11, 1.13, 1.18–1.19 and 1.23 | yes, on `main` and at this head | yes | §1.18 defines basic classes, §1.13 says `J_b` is an inner form of `G*` exactly for basic `b`, §1.19 gives `Bun_G≃Bun_(J_b)`, §1.23 defines `B(G,{μ})` |
| §5.1 | EndoscopicTransferAndUnitaryTraceComparison §§1.3, 1.6, 1.14 and 2.18 | yes, at this head (the folder is the pull request's own) | yes | §1.6 gives the unique quasi-split inner form and the transport of stable classes along an inner twist |
| §5.1 | SmoothRepresentationsOfLocalGroups §SR.2.2 | yes, at this head (the folder is the pull request's own) | yes | normalised induction, for the induced proper-Levi components in the rank induction |
| §5.3 | SmoothRepresentationsOfLocalGroups §SR.2.2 | yes, at this head (the folder is the pull request's own) | yes | normalised parabolic induction, with which `r_M` and `r_(M*)` are normalised |
| §6.1 | SmoothRepresentationsOfLocalGroups §SR.2.2 | yes, at this head (the folder is the pull request's own) | yes | induction from relevant Levi subgroups, with which the transfer commutes |
| §6.1 | EndoscopicTransferAndUnitaryTraceComparison §§1.3, 1.13, 1.14, 2.1, 2.4 and 2.11 | yes, at this head (the folder is the pull request's own) | yes | §1.13 the sign `e(G)`; §2.1 measures transported along the inner twist; §2.4 stable orbital integrals; §2.11 matching functions. The stable tempered transfer itself stays a declared contract (C02) |
| contract for the invariant comparison | BunGAndNewtonStrata §§1.46, 1.47; EndoscopicTransferAndUnitaryTraceComparison §1.2(a) | yes | yes | §1.47 part 1 gives the injection and the isomorphism onto torsion, part 2 the equality with the stable-class invariant; the cup-product identification is not stated there, as the contract says |

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §2.3, kernel `C_m` with fibres from BunGAndNewtonStrata §§1.46 and 1.48 | GL₂, SL₂ with elliptic torus, GL₁; dual type A₁ at m=1, 2 | `H_g`: GL₂ `ker(ℤ→ℤ)=0`, one class; SL₂ `ℤ/2`, two classes; GL₁ 0. Masses 3/5, 2/5 and 5/9, 4/9; each sums to 1 | agrees with the Checks of §1.46 (one class in GL₂, two in SL₂) | none |
| §2.5, weighted averaging estimate | class values 2 and 6 with the A₁ masses | m=1: 18/5 against average 4, error 2/5; m=2: 34/9, error 2/9; ℓ¹ coefficient errors 1/5 and 1/9, equal to 1/(4m+1) | agrees with the README's Check and with C=1/4 | none |
| §1.3, correction lies in `D_ind(G)`, fibres at `b=1` | stable elliptic value 3, `dim V_μ=5`; GL₂ with μ=(1,0) | 15−15=0 on the elliptic set; for μ=(1,0), `κ=1≠0`, so `1∉B(G,μ)` and the operator is not defined, as §1.1 requires | consistent | none |
| §1.6, stable inner-form formula | GL₂ and `D^×`, μ=(1,0), elliptic quadratic torus | weights (1,0), (0,1) both map to 1 in `X_*(T)_Γ=ℤ`; one class of `D^×` (§1.48 Check); 1+1=2=dim; sign −1, value 3 gives −6 | agrees on both sides | none |
| §5.1 and §5.3, Levi lift from BunGAndNewtonStrata §1.49 | `D^×` as inner form of GL₂; GL₂(D) in GL₄ with κ(b)=2; b=1 | `D^×`: only `M=G`, `M*=GL₂`, `b_M=b`. GL₂(D): `M*=GL₂×GL₂`, basic classes (κ₁,κ₂) have slopes κ₁/2, κ₂/2, all 1/2 only for (1,1). b=1: `b_M=1` | the lift exists and is unique in each case, as the sections use it | none |
| §6.1, transfer compatibility | elliptic value 3, `e(G)=−1`, central scalar 2 | both sides −6; irrelevant Levi summand 0 on both | agrees | none |

The rows for the other statements stand as in the previous review, of `1b8ac42`.

- The change: 23 lines replaced in the README, all brought by merging `main`; the README differs from `main`'s by this pull request's own 25 replaced lines, the same edits the previous review read. No heading or Lean declaration removed, added or retitled; 7 layers at the merge base and at the head.
- Cross-roadmap citations resolved: 26 rows above; BunGAndNewtonStrata §§1.46–1.49 read in full on `main` and at this head (identical there); the other cited sections of BunGAndNewtonStrata, EndoscopicTransferAndUnitaryTraceComparison, SmoothRepresentationsOfLocalGroups, GeometricSatakeAndFusion and ReductiveGroupsPartII opened at this head at their statements.
- Source locators checked against the text: 6, those of the changed passages (H26 Theorem 1.4 on p. 3, H26 line 114; Proposition 2.5 on p. 7, line 338; Lemma 2.6 on p. 8, line 368; §2.4 from p. 11, line 521; HKW22 Remark 3.2.5 on p. 14, line 649; FU25 Lemma 4.2.7 on pp. 24–25, line 955). Of the seeded sample, §§2.3, 2.5, 5.1, 5.3 and 6.1 fall in the changed passages and were checked there.
- Library declarations opened: 0 (the Lean file is unchanged since `1b8ac42`).
- Files changed by the pull request outside this folder: only the other roadmap folders that are its own; BunGAndNewtonStrata is not changed by it.
- Automatic checks: all passed. Dependency check: `depcheck: 31 roadmaps, 150 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration with `lake env lean`: one warning, `declaration uses 'sorry'` at line 51; the one elaborated signature keeps all its binders.
- Title and description: read at the pull request's later tip, where this folder is identical; its paragraph on #5059 says that `main` is merged in and that the BunGAndNewtonStrata citations come from there, which is what this head shows.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and EndoscopicTransferAndUnitaryTraceComparison (the list by results and headings is empty); nothing shared. The weight fibres and basic Levi lifts are owned by BunGAndNewtonStrata §§1.46–1.49, on `main`, and cited; the description states an order for the conflict with #4629; the eight adders of a §2.17 are C01.

Source independence: changed passages only; 3 passages compared with 3 sources (the two contract paragraphs for BunGAndNewtonStrata §§1.48 and 1.49 and the sentence added to the invariant-comparison contract, against HKW22 Remark 3.2.5, FU25 Lemma 4.2.7 and H26 §2.4), none shared; largest share H26, as in the previous reviews; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem (H26, Forum of Mathematics, Pi, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, with the inner-form map τ_G; it uses the character formula of Hansen–Kaletha–Weinstein (HKW22), Fu's weight equidistribution (FU25) and Fargues–Scholze (FS24). Rests on the README's summary and H26 §1.1.

## Not verifiable

- Kot14, §1.3.3, cited by BunGAndNewtonStrata §1.47 for the zero-Newton fibre: not opened; this roadmap uses §1.47 only in the sentence that says what the remaining contract still asks.
- The description's counts for the whole pull request (72 declarations closed, 64 new units, 40 README files) were not recounted here; only its sentences about this roadmap were read against the head.

## Source issues

- none

## For the human reviewers

- none
