# FIX-RT-RankTestsAndBlockApproximationPartII~1

Repair round after red-team round 1, passes a and b. Both reviews accepted the roadmap and raised no finding: they raised two small corrections and two format notes each, and the two N01 notes are the same item. All seven items are applied, each in its own section below. Only `packages/RankTestsAndBlockApproximationPartII/README.md` changes. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the two units under `additions/` are unchanged. No Lean name and no section id changes.

## RT-RankTestsAndBlockApproximationPartII~1a/C01 (small correction) — applied

Old → new. 6.1's second item (t ≅ u gives t × v ≅ u × v) now carries "(RankTestsAndBlockApproximation §1.1 for families of two …)", and the closing sentence says so. Scope line: "which does not state them" → "which, of these, states only the compatibility of ≅ with products".

Evidence. At the head of its open pull request, RankTestsAndBlockApproximation `### 1.1 Tuples, maps and short exact sequences` has under "Prove": "Products of termwise isomorphic families are isomorphic". It also defines t × u as the product of a family of two. For the families (t, v) and (u, v), with v ≅ v by reflexivity (stated in the same bullet: "≅ is an equivalence relation"), this gives t × v ≅ u × v.

The other items of 6.1 are not in that section:
- t × 0 ≅ t, commutativity and associativity;
- t^(I ⊔ J) ≅ t^I × t^J (§1.1 has (t^J)^I ≅ t^K, a different isomorphism);
- the short exact sequence with a spectator x (§1.1 has copies of a short exact sequence, a different statement);
- an isomorphism followed by nearness.

6.1's *Needs:* line already cites §§1.1 and 1.2, so it is unchanged.

Pattern. The supplier contract for §1.1 already says "Isomorphism is assumed to be … compatible with products", which agrees. No other sentence of the README says Part I lacks these isomorphisms.

## RT-RankTestsAndBlockApproximationPartII~1a/C02 (small correction) — applied

Old → new. 1.1 Check "*The hypothesis is not necessary.* … This is Tau Ceti's two-subspace form." → "*The bound is not sharp.* … In general #I ≤ #K suffices, …", with the count for an irredundant cover. It ends by saying the strict bound is that of the Mathlib avoidance lemma used in the route.

Of the reviewer's two offers, this is the first: the Check now says that the strict bound is Mathlib's and that #I ≤ #K suffices.

Evidence for the count. Take a cover of X by proper subspaces W_1, …, W_n in which no member is redundant. Pick u ∈ W_1 in no other member, and v ∉ W_1. For every c ∈ K:
- v + cu ∉ W_1, since u ∈ W_1 and v ∉ W_1;
- if v + cu and v + c′u lie in one W_i with c ≠ c′, then (c − c′)u ∈ W_i, so u ∈ W_i, which is impossible for i ≥ 2.

So c ↦ i is injective from K into {2, …, n}, and n ≥ #K + 1. Every cover contains a cover with no redundant member, so no cover has #K or fewer members.

At the pin, `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt` (`Mathlib/Algebra/Module/Submodule/Union.lean`) has `s.card < ENat.card K`, and Mathlib has no form with ≤.

Why not the second offer. That would restate 1.1, 5.3 and 6.4 with #I ≤ #K and #k ≥ 2d − 1, and change the signatures of `exists_submodule_forall_bijective` and `exists_extractor`. It is a stronger theorem than the one stated, needs an avoidance lemma that Mathlib lacks, and makes no stated result true that is now false. Pass b also sends the roadmap's own forms beyond the formal development (#I < #K, #k ≥ 2d) to the maintainers as a scope question. So this round keeps the stated bounds and records the sharp count in the Check. The 5.3 and 6.4 Checks ("nothing is claimed over 𝔽₂ or 𝔽₃") stay true and are unchanged.

Pattern.
- The opening sentence of Layer 1 said that both statements are "at the generality of its subject". That overclaims for 1.1 once the Check records the sharper bound. It now says "for spaces of any dimension", which holds for 1.1 (X arbitrary) and for 1.2 as widened under RT-RankTestsAndBlockApproximationPartII~1b/C01.
- The *Fields* paragraph said "1.1 needs #I < #K". It now says "asks".
- The Summary bullet and the Lean docstring describe 1.1 as stated, with the strict bound, and are unchanged.

## RT-RankTestsAndBlockApproximationPartII~1a/N01, RT-RankTestsAndBlockApproximationPartII~1b/N01 (format note) — applied

Old → new. In the Check "*mB > 0 cannot be dropped*" of 2.3, "… for every r, but J/𝔪J = 0 has dimension 0, not r" → "… for every r, but for r ≥ 1 its J/𝔪J = 0 has dimension 0, not r".

At r = 0 the zero corner satisfies the conclusion (dimension 0 = r), so the Check is a counterexample only for r ≥ 1, as both notes say. No other Check of the README has the same form.

## RT-RankTestsAndBlockApproximationPartII~1a/N02 (format note) — applied

Old → new. In the comparison table, row Frames: "a map … whose kernel is O((d/P)N)" → "a map … whose kernel has dimension O((d/P)N)".

Proposition 11.3 (p. 54) says that the map is surjective with kernel of dimension O((d/P)N) (OAI26TCD line 2718). The other rows of the table bound dimensions or codimensions explicitly and are unchanged.

## RT-RankTestsAndBlockApproximationPartII~1b/C01 (small correction) — applied

Old → new. 1.2: "X and Y are finite-dimensional of the same dimension" → "X and Y are isomorphic and α(Z) is finite-dimensional", plus "In particular, this holds when X and Y are finite-dimensional of the same dimension". The route uses `LinearEquiv.ofFinrankEq` only there. Scope and contract say "over a field it is the case of 1.2".

The reviewer is right. At the pin, `TauCeti.exists_linearEquiv_comp_eq_of_injective` (`TauCeti/LinearAlgebra/FiniteDimensional/Extension.lean`) asks `[FiniteDimensional K U]` of the source only, over a division ring, with V arbitrary. So for V infinite-dimensional it was not a case of 1.2 as stated.

This repair takes the reviewer's second option, the widening, which keeps the Layer 1 claim of generality true for 1.2. The route is unchanged in substance. `Submodule.exists_linearEquiv_restrict_eq` (`Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean`) asks only `[FiniteDimensional K W]` of the subspace W = α(Z); its proof cancels the finite rank of W against complements of any rank. The reviewer's instance now falls under 1.2: Z = U = K, X = Y = K^(ℕ), α = β the inclusion of e_0.

Both hypotheses are needed, and a Check witnesses each:
- *Isomorphic targets* (the old "Equal dimensions" Check, same instance, renamed): with Z = X = k and Y = k², no isomorphism exists.
- *α(Z) finite-dimensional* (new Check): with Z = X = Y = k^(ℕ), α the identity and β the shift, both kernels are 0, but β = u ∘ α forces u = β, which misses e_0.

The filed form, from the filed §11 route step (1) and with "dim X = dim Y finite", stays as the "In particular" sentence.

Pattern. Every sentence that described 1.2 or its relatives was updated:
- Conventions: 1.2 joins the list of statements whose general form has no counterpart in the library, and the `gauge` line now says it is the case of X and Y finite-dimensional of the same dimension. This was checked against `gauge` in OAI26lib Extraction/Near.lean, which has `Module.Finite` on both and `finrank k X = finrank k Y`.
- 1.2's Locator gets the same remark.
- The Mathlib contract for `Submodule.exists_linearEquiv_restrict_eq` now says "of a space of any dimension".
- Layer 1's Examples now list the shift.

5.6 applies 1.2 to targets of equal finite dimension (rmB, rP²), the "In particular" case, so its text is unchanged.

## RT-RankTestsAndBlockApproximationPartII~1b/C02 (small correction) — applied

Old → new. After the route of 1.1, added: "In the form of maps, for two surjective maps onto one space W, it is Tau Ceti `LinearMap.exists_injective_comp_of_surjective` …: some linear map L : W → X makes both composites with L injective …". The Tau Ceti contract and the scope line name it too.

Evidence. `TauCeti/LinearAlgebra/Submodule/CommonComplement.lean` defines `LinearMap.exists_injective_comp_of_surjective` with `[DivisionRing K]` and `[FiniteDimensional K V]`. For f, g : V → W surjective, it gives L : W → V with f ∘ L and g ∘ L injective. Then L is injective and dim L(W) = dim W = dim V − dim ker f. So L(W) is a complement of ker f, and likewise of ker g, and f and g are bijective on it: this is 1.1 for #I = 2 and one target. The docstring says the same.

Pattern. The contract line formerly said the two-subspace form is "cited there and in its Checks". The Check no longer cites it (RT-RankTestsAndBlockApproximationPartII~1a/C02), so the line now says "cited after its route".

## RT-RankTestsAndBlockApproximationPartII~1b/N02 (format note) — applied

Old → new:
- 3.1, "*Needs:* nothing beyond the libraries." → "*Needs:* 2.4 (for the last Check only)."
- 3.4's *Needs:* line gains "; 2.4 and 3.2 (for the first Check only)".
- The Layer 3 Dependencies paragraph says the same in two added sentences.

Both edges point backwards or within the layer: 2.4 needs 2.1, 2.3 and ZeroDimensionalIdeals Layer 2, and 3.2 needs 2.1, 2.3 and 3.1. So neither makes a cycle, and the section check gives 0 findings.

Pattern. A script compared every Check and boundary-case paragraph with its section's *Needs:* line. The only other hit is 5.2's Check "The root is read on both sides", which names 5.3. That is a forward pointer ("A frame (5.3) uses both …"), not an input of the Check, which follows from 5.2(c) alone. Listing it would create a cycle (5.3 needs 5.2), so it stays as prose.

## Checks

- **Elaboration.** `lake env lean packages/RankTestsAndBlockApproximationPartII/Suggested.lean`, run from the content checkout, takes 16.8 s. It gives 11 warnings, all `declaration uses sorry` (lines 55, 142, 153, 164, 467, 473, 479, 485, 495, 505, 513), and no error. The file is unchanged by this round (`git diff --stat` empty for it). It has no `TauCeti.*` import, so nothing needs building.
- **Signatures.** A scratch copy of `Suggested.lean` with `#check @name` for the eleven theorems, elaborated once, gives no error. Each type agrees with its README statement:
  - `exists_submodule_forall_bijective`: X with no finiteness; `Fintype I`; every `Z i` finite-dimensional of `finrank` n; surjective maps; `↑(Fintype.card I) < ENat.card K`. This is 1.1 as stated; the README keeps the strict bound.
  - `Corner.Size.synth_bijective`, `stair_spec` and `tail_spec`: the laws, the size and `0 < m * B`.
  - `Code.Size.good_of_layered`; `Code.ShortExact.good`, with `D.Laws q`; `Code.Good.pi`; `Code.Iter.good`.
  - `exists_extractor`, with `↑(2 * d) ≤ ENat.card k`.
  - `Extractor.near_of_siteInjective`, and `Extractor.approx_of_copies` with `[Nonempty I]`.

  No binder is lost, and nothing changed. (The worker's `signatures.md` transcript lists "Unknown constant …Corner.Setup" errors. They come from its own namespacing of the `#check` lines, not from the file.)
- **Dependency check**, after the edits:

  ```
  depcheck: 91 roadmaps, 374 edges, 0 problem(s)
  ```

  No UPWARD or CYCLE line. The counts equal those recorded before this round.
- **Section check**, after the edits:

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293)
  sections: 0 finding(s) against aa9bcef269af (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Full gate on a scratch copy** of the three files: every count is 0 except `git=1`. That failure is "not a git repository", an artefact of the scratch copy. The gate also notes that the section check is unavailable in a scratch copy; it was run separately above.
- **Citations.** `roadmaps resolve` on the edited README reports no cross-roadmap citation found nowhere and no Lean name found nowhere. On this host it does not check names outside TauCetiRoadmap, so the new name `LinearMap.exists_injective_comp_of_surjective` was checked by hand at the pin (CommonComplement.lean, line 101).
- **Worker checks**, run locally with the worker's Python: `depgraph.sign_problems` on the README gives 0, and `additions.package_problems` on the package and plan gives 0.
- **Gate failures listed in the brief:** none listed.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1 (second item now cited) | RankTestsAndBlockApproximation §1.1 | yes, at the head of its open pull request (`### 1.1 Tuples, maps and short exact sequences`) | yes: "Products of termwise isomorphic families are isomorphic"; t × u is the product of a family of two; ≅ is an equivalence relation | the *Needs:* line already lists §§1.1 and 1.2 |
| 3.4 (*Needs:* line extended) | RankTestsAndBlockApproximation §1.1 | yes | yes: tuples on an alphabet with their operators, used in framing | citation unchanged; only own ids added |
| Scope and ownership (6.1 entry) | RankTestsAndBlockApproximation §1.1 | yes | yes: as for 6.1 | not a *Needs:* line |

Sections 1.1, 1.2, 2.3 and 3.1 cite no other roadmap.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2, general form | Z = 0; α = β = 0 | α(Z) = 0 is finite-dimensional; any isomorphism X → Y works | holds | widened |
| 1.2, isomorphic targets needed | Z = X = k, Y = k², α = id, β the first axis | kernels 0 = 0; dimensions 1 ≠ 2, so no isomorphism | hypothesis needed | Check renamed |
| 1.2, α(Z) finite needed | Z = X = Y = k^(ℕ), α = id, β the shift | kernels 0 = 0 and X = Y; u = β misses e_0; α(Z) = k^(ℕ) is infinite-dimensional | hypothesis needed | Check added |
| 1.2, rank one in infinite dimension | Z = k², X = Y = k^(ℕ), α(a, b) = a·e_0, β(a, b) = a·e_5 | both kernels are {(0, b)}; φ(a·e_0) = a·e_5; e = id; g swaps coordinates 0 and 5; u(α(a, b)) = a·e_5 = β(a, b) | holds | none |
| 1.2 contains Tau Ceti's lemma (over a field) | U = k, f₁ = e_0, f₂ = e_1 into V = k^(ℕ) | Z = U, X = Y = V, kernels 0, α(Z) = k·e_0; u = swap of e_0 and e_1 gives u ∘ f₁ = f₂ | holds | scope and contract reworded |
| 1.2, the filed case | X = k^a, Y = k^a | `LinearEquiv.ofFinrankEq` gives e; α(Z) ⊆ X is finite-dimensional | follows | "In particular" |
| 5.6, its two uses of 1.2 | corners of dimension rmB on both sides; memories of dimension rP² | finite equal dimensions, so the "In particular" case | holds | none |
| 1.1 Check, the count | 𝔽₂² with 3 lines; 𝔽₂² with 2 lines; 𝔽₃² with 3 and 4 lines; K infinite | 𝔽₂²: 3 = #K + 1 lines cover 1 + 3·1 = 4 vectors. 2 lines cover {0, e_1, e_2} and miss e_1 + e_2. 𝔽₃²: 3 lines cover 1 + 3·2 = 7 < 9 vectors, and 4 = #K + 1 cover 1 + 4·2 = 9. K infinite: no finite cover | true and sharp | Check reworded |
| 1.1 under #I ≤ #K (Check only) | step j < n of the route | the #I proper subspaces f_i⁻¹(f_i(U_j)) cannot cover X when #I ≤ #K, by the count | the Check's claim holds; the statement keeps #I < #K | none to 1.1 |
| 1.1, Tau Ceti map form | X = k², W = k, f = first coordinate, g = second | L(1) = (1, 1); f ∘ L = g ∘ L = id is injective; k·(1, 1) is a complement of k·e_2 = ker f and of k·e_1 = ker g | case of 1.1 with #I = 2 and one target | named |
| Layer 1 opening, "for spaces of any dimension" | 1.1 with X = K^(ℕ); 1.2 with X = Y = k^(ℕ) | both statements apply; Checks of 1.1 and 1.2 use these spaces | true | reworded |
| 6.1, second item | families (t, v) and (u, v), t ≅ u | Part I §1.1: termwise isomorphic gives t × v ≅ u × v; dimensions dim t + dim v = dim u + dim v | is Part I §1.1 | cited |
| 2.3 Check | m = 0 with r = 0 and r = 1 | r = 0: dim J/𝔪J = 0 = r, no counterexample; r = 1: 0 ≠ 1 | the corrected wording is exact | "for r ≥ 1" |
| comparison table, Frames | Proposition 11.3, p. 54 | manuscript: "kernel of dimension O((d/P)N)" (OAI26TCD line 2718) | agrees | reworded |
| 3.1 and 3.4, *Needs:* lines | section check; needs of 2.4 and 3.2 | 2.4 ← 2.1, 2.3 and ZeroDimensionalIdeals Layer 2; 3.2 ← 2.1, 2.3, 3.1; 0 findings | no cycle | lines extended |
| Tau Ceti contract lines | the two CommonComplement theorems and the Extension theorem at the pin | `[DivisionRing K]`; V finite-dimensional, W arbitrary (CommonComplement); U finite-dimensional, V arbitrary (Extension) | the README says the same | reworded |

## Beyond the filed text

- 1.2 now has a more general form: X and Y isomorphic and α(Z) finite-dimensional. The filed form follows from it ("In particular"). A Check (the shift of k^(ℕ)) shows that the new hypothesis cannot be dropped.
- The 1.1 Check now records that #I ≤ #K suffices, with the count.
- 1.1 names Tau Ceti's map form `LinearMap.exists_injective_comp_of_surjective` beside the subspace form.
- 3.1 and 3.4 list the sections their Checks use.

## Doubts about the filed text

- The filed §14 says that Proposition 11.3 has "kernel O((d/P)N)". The manuscript bounds the dimension of the kernel. This is a plain slip of wording: the README's comparison table now says "kernel has dimension O((d/P)N)".

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §2(b) (free corners) | 2.3, its first Check | same (Check wording only) |
| §3 | 3.1 | same; the *Needs:* line lists 2.4 for its last Check |
| §5 (framing, agreement) | 3.4 | same; the *Needs:* line lists 2.4 and 3.2 for its first Check |
| §10(a) | 1.1 | same: the statement keeps "K infinite or #I < #K" (as "#I < #K, as holds whenever K is infinite"); the Check says #I ≤ #K suffices, and Tau Ceti's map form is named |
| §11, route step (1) | 1.2 | same, with a more general form added beside it (X ≅ Y, α(Z) finite-dimensional), from which the filed form ("dim X = dim Y is finite") follows and is stated as "In particular" |
| §13, route of (a) (the isomorphisms of products of tuples, "Part I §1, Facts") | 6.1 | same; the compatibility of ≅ with products is cited from RankTestsAndBlockApproximation §1.1, and the other isomorphisms are stated here |
| §14 | Scope and ownership, comparison table, row Frames | reworded: "kernel has dimension O((d/P)N)", as the manuscript says (see Doubts) |

## For the maintainer

- **Lean and other roadmaps.** No Lean name and no section id changed, and `Suggested.lean` is untouched.
  - No other roadmap or board package cites 1.1, 1.2 or 6.1 of this roadmap. The search covered the board packages and `roadmaps grep` over main and the open heads. The design packages TwistedBundlesAndHermitianPencilsPartIV and PartV cite 2.1, 3.1–3.5, 4.1–4.4, 6.4 and 6.5 only.
- **New form not in the formal development.** 1.2's general form is one more of the roadmap's own forms beyond OAI26lib: OAI26lib has `gauge` only for X and Y finite-dimensional of one dimension. Pass b's note for the human reviewers (scope) lists the other such forms. RT-RankTestsAndBlockApproximationPartII~1a/C02 offered the sharper bounds #I ≤ #K and #k ≥ 2d − 1 for 1.1, 5.3 and 6.4; this round did not adopt them, for the reason given in its section.
- **The two notes for the human reviewers** (scope and licence) are untouched, as the brief asks.
