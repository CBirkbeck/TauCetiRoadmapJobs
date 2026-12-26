# Review of TropicalAndBerkovichArithmetic (pull request #9165 at 973b775)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 62 changed lines since `8afd7be`. The change is one supplier section, §0.33 (nonarchimedean contractive pushouts), appended at the end of Layer 0 for ResolutionInPositiveCharacteristicPartVI. Its opening claim, clauses (a)–(c), its proof route and its three Checks are all correct: each was recomputed on degenerate and separating instances (ℤ with its usual absolute value, ℚ_p ⊗_ℤ ℚ_q, ℚ_p ⊗_ℤ ℝ, the diagonal into K × K). §0.33 is stated in this roadmap's generality, has no other owner and covers every use the consumer makes of it. No finding; two small corrections (the supplier contracts do not yet list what §0.33 consumes, and in untouched text the pins and the Layer 0 record lag the current Tau Ceti) and one format note, none blocking; nothing is left for a human to decide.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by …”) meets the published, personal and fit tests for the added §0.33: submultiplicativity, (a) and (b) are openai/math `Analysis/Nonarchimedean/Tensor/Seminorm.lean` and `Tensor/Pushout.lean` at 25d68c0; (c) over a field base is `AR/BranchDistance.lean`, for ultrametric Banach rings Kedlaya–Liu Lemma 2.3.13. Field: mathematics; no cited author matches CBirkbeck.

## Previous findings

- The previous review of this folder (of another pull request, at `0390796`) left no open finding, so there is nothing to re-check.

## C01 — The supplier contracts do not list what §0.33 consumes from AdicSpacesPartII, Tau Ceti and Mathlib

The *Needs:* line of §0.33 (lines 794–797) rests on AdicSpacesPartII §R0.5, Tau Ceti `TauCeti.Huber.BanachModule.productSeminorm` and Mathlib `isUltrametricDist_iff_forall_norm_natCast_le_one`. But the AdicSpacesPartII entry of `## Exact supplier contracts` (line 2534) names only §§R0.7 and R0.18, next to §R1.3 on line 2533, and the `### From Tau Ceti` and `### From Mathlib` lists name neither declaration. A reader of the contracts therefore does not see that the roadmap now consumes them. A fix would be a sentence appended to line 2534 (“§R0.5, the product seminorm on tensor products, is used in §0.33.”) and one bullet each under `### From Tau Ceti` (the declaration and its file `TauCeti/RingTheory/Huber/BanachModule/ProductSeminorm.lean`) and `### From Mathlib` (the lemma and `Mathlib/Analysis/Normed/Field/Ultra.lean`).

## C02 — Untouched text: the supplier contracts and Layer 0 describe the libraries before the current pins

`## Exact supplier contracts` (line 2475) names Mathlib `1b1ccf4b…` and Tau Ceti `2fd255d9…`. `lake-manifest.json`, on main and at this head, pins Mathlib `9a422c5b…` and Tau Ceti `f98bd9c3…`. At that Tau Ceti pin, `TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.lean` declares `TauCeti.Spectrum`, the norm-dominated multiplicative seminorms on any seminormed ring. The same file has `instCompactSpace`, `instT2Space`, `comap` and `completionHomeomorph`. `BerkovichSpectrum/SpectralFormula.lean` proves `nonempty_iff_norm_one_ne_zero` (any commutative seminormed ring), and `BerkovichSpectrum/Units.lean` proves `isUnit_iff` for rings with summable geometric series. So §§0.1, 0.3 and 0.7–0.9, and parts of §§0.12–0.14, are realised at the pin. `Suggested.lean`'s `completion_comparison`, `compactSpace` and `nonempty` restate pinned results, and its docstring's “imported in the README from AdicSpacesPartIII” is out of date. For a separate pull request: update the pin line, name these declarations on `*In Tau Ceti:*` lines of those sections (keeping their statements), and drop the restatements from `Suggested.lean`.

## N01 — In §0.33 the same letters name maps and elements

`a : B → X` and `b : C → X` in (a) share their letters with the elements `b_i` and `b ⊗ c`. The coprojection `i` is also the summation index (`x∘i` beside `Σ_i b_i ⊗ c_i`). As a result, `|Σ_i a(b_i)b(c_i)|` in the route takes a second reading to parse. Other letters for the two maps (say `φ`, `ψ`) and for the index would remove this.

## Verified sound

| Statement (added by the change, or a use of it) | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| Opening: product seminorm submultiplicative, `|1⊗1|≤1` | A=B=C=ℤ usual; A=ℤ, B=ℚ_p, C=ℚ_q, p≠q | ℤ: `|n|_π=1` (n≠0), `|6|_π=1≤1·1`. ℚ_p⊗ℚ_q: `1⊗1=p^k⊗p^-k`, cost `p^-k→0`, so P=0 | Holds (max of products splits); — |
| (a) pushout among complete ultrametric targets | P=(ℤ, trivial) into X=ℚ_p; into X=ℝ | Into ℚ_p: `|n|_p≤1=|n|_triv`, contractive. Into ℝ: `|2|=2>|2|_π=1`, not contractive, so ultrametric X is used | Holds; — |
| (b) recognition, both directions | Diagonal K→K×K (K=ℚ_p); P′=P | Diagonal: `|(x,x)|=|x|`, isometric, not dense; π₁≠π₂ both factor (id, id). ⇒: canonical P→P′ contractive both ways, hence isometric | Holds; ⇒ follows from (a) by uniqueness; — |
| (c) first clause | ℤ example; ℚ_p⊗_ℤℚ_q | ℤ: usual `|·|` gives 2 at 2 > `|2|_π=1`, excluded; points ≤1 on ℤ kept. ℚ_p⊗ℚ_q: M(P)=∅; fibre product ∅ (`|·|_p≠|·|_q` on ℤ) | Holds; — |
| (c) second clause | B=ℚ_p, C=ℝ over ℤ; ℓ¹ ≥ product seminorm | `|n·1|_p≤1`. ℓ¹: `1⊗1=p^k⊗p^-k`, `p^-k·p^-k→0`; both spectra ∅; fibre product ∅ (`|·|_p` vs `|·|_∞`) | Holds; — |
| Route: x≤1 on ℤ ⇒ x ultrametric | Binomial bound | `x(a+b)^N ≤ (N+1)·max^N`; N-th roots → max. Mathlib lemma is for `NormedDivisionRing`, applied on the §0.15 fraction field as written | Holds; — |
| Check 1 | A=B=C=ℚ_p, z=p; A=B=C=ℤ usual | ℚ_p: `p⊗1` costs 1/p; any `Σa_ib_i=p` has max ≥ 1/p, so `|p|_π=|p|_p`. ℤ: `|n|_π=1`, ℓ¹ gives `|n|` | True; — |
| Check 2 | M(ℤ, trivial) vs ultrametric points of M(ℤ, usual) | x≤1 on ℤ ⇔ x ultrametric; `|2|_∞=2>1=|2|_π` | True; — |
| Check 3 | K=ℚ_p | As in row (b) | True; — |
| Consumer: ResolutionInPositiveCharacteristicPartVI 3.2 | B=R{X_σ} ultrametric, `‖1‖≤1`, noncomplete; A=C field; C→Ĉᵃ | (c) second clause applies; M(C), M(Ĉᵃ) singletons (§0.11); fibre product = M(R{X_σ}) | Covered; — |
| Consumer: ResolutionInPositiveCharacteristicPartVI 3.3 | Pushout of C, D over H | (b) ⇒ gives C⊗_H D → R isometric with dense image | Covered; — |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.33 | AdicSpacesPartII §R0.5 | yes, on main (heading `### R0.5`) | yes: the product seminorm `inf max_i |v_i|·|w_i|` over presentations; §R0.5 states it over a complete Tate base, and §0.33 takes the arbitrary commutative base from Tau Ceti `productSeminorm`, which it also cites | — |

Downstream use: ResolutionInPositiveCharacteristicPartVI 3.2's quotient map onto `M(R{X_σ})`, 5 clauses: pushout of noncomplete ultrametric `R{X_σ}` and `Ĉᵃ` over C → §0.33(a); surjectivity onto the fibre product → §0.33(c), second clause; M(C), M(Ĉᵃ) singletons → §0.11; compact source, Hausdorff target → §§0.7, 0.8; dense tensor image (3.3) → §0.33(b).

- Sources: §0.33 has no source line (its derivation is in its route); read for scope and wording: Kedlaya–Liu Definition 2.1.10 (p. 27) and Lemma 2.3.13 (p. 36), Scholze Propositions 2.4 (p. 8) and 3.2 (pp. 14–15), openai/math `Tensor/Pushout.lean` (`IsPushout`, `of_tensor`, `exists_dense_isometry`, `exists_pushout`), `Tensor/Seminorm.lean`, `AR/BranchDistance.lean` (`quotient_comap`) at 25d68c0.
- Library at the pins: Tau Ceti `productSeminorm` (`[CommRing A]`, ultrametric, no submultiplicativity lemma), `isNonarchimedean_productSeminorm`, `LinearMap.norm_apply_le_of_tmul`; Mathlib `isUltrametricDist_iff_forall_norm_natCast_le_one`; no ring seminorm or pushout on tensor products at either pin, so §0.33 duplicates nothing.
- Record: merge base vs head, 0 lines deleted, no layer or heading removed or retitled; §0.33 is the next free Layer 0 id (main's README never mentions 0.33), after §0.32 and before `### Examples`; no hidden characters; no change outside the pull request's own folders.
- Checks: the worker's checks all passed. Run here: dependency check `154 roadmaps, 804 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line; section check `0 finding(s) against 8afd7be9a1db`.
- Elaboration: `lake env lean` of `Suggested.lean` gives six `sorry` warnings and nothing else. The file is unchanged since the merge base and the change adds no Lean; the worker's signature list shows no dropped binder.
- Overlaps: #6810's copy of this README equals main's; no other adder of §0.33. The index of open pull requests holds a later head of this pull request, where this folder's README is identical to 973b775's.
- Seeded sample: none of the 15 sampled targets lies in, or is affected by, the changed text, so none was re-checked in this review of the change.
- Filed text: none found.

Overlap check: read ArakelovGeometryAndAbelianHeightsPartII, AdicSpacesPartV, ArithmeticDynamics (main) and NormalizedLinksAndModelFunctions (open), as listed; by object also AdicSpacesPartII, AdicEtaleGeometry, MotivesAndAlgebraicCyclesPartII and SpectralPointsOfPlacedTensors. Nothing shared: AdicSpacesPartII §R0.5 and AdicEtaleGeometry own the topological (Huber) completed tensor product, and MotivesAndAlgebraicCyclesPartII uses the ℓ¹ one through §0.16. The contractive ultrametric pushout of seminormed rings has §0.33 as its only owner.

Source independence: changed passages only; 6 passages (the opening paragraph, (a), (b), (c), the route of (c), the Checks) compared with 5 texts (openai/math `Tensor/Pushout.lean` and `Tensor/Seminorm.lean` docstrings, Scholze Propositions 2.4 and 3.2, Kedlaya–Liu Definition 2.1.10 and Lemma 2.3.13, AdicSpacesPartII §R0.5). Nothing is shared beyond the defining formula; the longest common run is three words (“the product seminorm”). No layer was added, removed or reordered, so the contents were not compared.

Research link: §0.33 is the ultrametric counterpart of §0.16 (Scholze, Berkovich Motives, 2025, Propositions 2.4 and 3.2). Kedlaya–Liu (2015), Definition 2.1.10 and Lemma 2.3.13, give the product-seminorm tensor product and the surjectivity of its spectrum, and ResolutionInPositiveCharacteristicPartVI 3.2 uses §0.33 for continuity of branch distances. Rests on the README and kedlaya-liu §§2.1–2.3.

## Filed text

Filed text: none found.

## Not verifiable

- The published venue of kedlaya-liu: only its arXiv v5 is cached, so the Scope line rests on decision 1, not on that venue.

## Source issues

- none

## For the human reviewers

- none
