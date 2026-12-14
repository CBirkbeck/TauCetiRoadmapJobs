# Review of ProetaleCohomologyOfPAdicCurvesAndTowers (pull request #5289 at 97d1f97)

**Verdict:** accepted

**Summary.** An incremental re-review of the two lines changed since `c804fa7`, both in the Conventions, and of the pull request's title and description against this head. The change repairs the previous small correction: the `G_K`-equivariant section is now asked for only where `G_K` acts on a tensor product over `C̆`, the action over `F` is derived from `s|_k = s_K` alone, and existence is claimed exactly when `k_C` is algebraic over `k`; each of the three claims was recomputed. No finding and no small correction; one format note, on untouched text, is carried over and does not block. Nothing is left for a human to decide.

## N01 — Untouched text: the supplier contracts give line numbers of library files after declaration names

Fourteen entries of `## Exact supplier contracts` (lines 937–957) write a line number of a Mathlib or Tau Ceti file after a declaration's name. They drift: at the pin `TauCeti.glTitsSystem` is at line 190 of its file, where the README says 195. The name and the file are enough. For a separate pull request.

## Previous findings

- C01 — repaired: "The condition `s|_k = s_K` already makes `G_K` act `F`-linearly on `B_st^+` … Where `G_K` acts on a tensor product over `C̆`, `s` is moreover `G_K`-equivariant … It need not exist when `k_C` is transcendental over `k`."
- N01 — not repaired: the supplier contracts still give line numbers of library files (`TauCeti.glTitsSystem` "line 195", at the pin 190); written again as N01, a format note on untouched text.

The previous report had no finding (no R-numbered point).

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `s|_k = s_K` makes every `g ∈ G_K` fix `W(s)(F)` | `x ∈ k`, `g ∈ G_K` | `s_K(x) = (τ(x^{1/p^n}) mod p)_n`, each `τ(x^{1/p^n}) ∈ K`; so `g(s_K(x)) = s_K(x)` and `g[s_K(x)] = [s_K(x)]` | true | none |
| Conventions: an equivariant `s` exists when `k_C` is algebraic over `k` | `C` the completion of `K̄`; `k_C` algebraic over `𝔽_p` | `k` perfect, so `k_C/k` separable; the lifted minimal polynomial has one root with given residue (Hensel); `g ∘ s ∘ ḡ^{−1}` extends `s_K`, hence equals `s` | true | none |
| Conventions: an equivariant `s` need not exist when `k_C` is transcendental over `k` | `K = ℚ_p`, `L` the Gauss completion of `ℚ_p(T)`, `C` the completion of `L̄` | `y = s(t)` fixed by `G_L` puts `(y^{1/p})^♯` in `C^{G_L} = L`, with residue `t^{1/p} ∉ 𝔽_p(t)` | true | none |
| Conventions: the witness now labelled "for `s|_k = s_K`" | `k` the perfection of `𝔽_p(T)`, `K = F`, `T ↦ s_K(T)ε` | `θ(W(s)[T^{1/p}]) = ζ_p·τ(T^{1/p})` against `τ(T^{1/p})` | the witness tests the first condition, as labelled | none |
| §4.9, which uses the equivariant section over `C̆` | `K/ℚ_p` finite, `C = ℂ_p` | `k_C = 𝔽̄_p`, algebraic over `k`; the existence clause applies | consistent | none |

The rows of the previous review, of `c804fa7`, for the untouched statements stand as they are there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | PadicPeriodRings §5.7 | yes, at this head (*Plus period rings over an arbitrary complete algebraically closed field*) | yes: `θ`, `θ_0`, ring sections of the residue map, `W(s)`, the unramified constants | the relative statements over `k` are argued in the Conventions themselves |

- Changed passages: one bullet of the Conventions (line 26), three new or altered claims, each recomputed (table). No statement of a layer, no *Needs:* line and no Lean statement changed.
- Seeded sample: none of its fifteen targets lies in the changed passage; they stand as verified at `c804fa7`. No locator is added or changed.
- Library declarations opened at the pin: `TauCeti.glTitsSystem` (`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Diagonal/TitsSystem.lean`) and `TauCeti.compositionMultiplicity` (`TauCeti/RingTheory/CompositionSeries/Multiplicity.lean`), for N01.
- Elaboration of `Suggested.lean`: `sorry` warnings only, at lines 73, 87, 102 and 125; the file is unchanged since `c804fa7`.
- Dependency check: `depcheck: 28 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all pass; the README holds no gap token and no contract of the form "must provide".
- Changes of the pull request outside its 24 roadmap folders: none (24 `README.md` files and 6 `Suggested.lean` files, all in the folders the pull request owns).
- Title and description against this head, as far as they are quoted: 55 gap declarations (35 + 2 + 4 + 6 + 4 + 1 + 2 + 1); 35 new units in 12 suppliers (the table sums to 35); 24 README files and the six `Suggested.lean` files named; the new units PadicPeriodRings §§5.7 and 7.5, CohomologyComparisonsPartII §4.6 and PadicDifferentialEquationsAndRigidCohomology §RD.7.23 exist at this head and this README cites each; this folder's `Suggested.lean` states its four Layer 0 theorems on Tau Ceti's carriers. Nothing contradicted. The note on this roadmap lies after the cut of the quoted description and was not read.
- Overlaps: #5417 also changes this roadmap and merges cleanly; no cited id is dropped or defined only by an open revision; this pull request drops none. The new id AlgebraicModuliForArithmeticGeometry §7.10.3, which #3027 and #4856 add too, is not cited by this folder (the second to merge renumbers its addition and its citations).

Overlap check: read PadicLocalLanglandsForGL2QpPartII, CstConjectureForDaggerVarieties, PadicHodgeTheory; nothing shared.

Source independence: changed passages only; 1 passage (the Conventions' sentences on the section `s`) compared with 1 source (CDN-CURVES §0.4.1 and introduction), none shared: the passage is the roadmap's own argument; largest share CDN-CURVES; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 3–5 are the fundamental diagrams of Colmez–Dospinescu–Nizioł (CDN-CURVES 2021, CDN-STEIN 2018); Layers 6–7 apply them to Drinfeld half-spaces and the Drinfeld tower (CDN20 2017, CDN23 2022), used by PadicLocalLanglandsForGL2QpPartII and Thorne (THO24). Rests on the README's summary and sources.

## Not verifiable

- SS91, IS01, DS01, NAK84, KM74 and BW00: settled as uncertified and not read; the change alters no statement cited to them.
- The part of the pull request's description after the cut of the quoted text, which holds the note on this roadmap: not read in this round.

## Source issues

- **Misprint** in CDN-CURVES at §8.2.5, printed p. 107: the source says the group law of `WD_Y` has the factor `p^{deg g₁}` on `λ₂`; it should be `p^{−deg g₁}`, as the relation `Ng = p^{deg g}gN` stated a few lines later requires; affects nothing.
- **Error** in CDN-STEIN at §5.2.2, printed p. 38: the source says the dual of `Sp_J(Λ)` is the inverse limit of the duals of `LC(X_{n,J}, Λ)`; it should be the limit of the duals of their images in `Sp_J(Λ)`, the former being the dual of `LC(X_J, Λ)`; affects nothing.

## For the human reviewers

- none
