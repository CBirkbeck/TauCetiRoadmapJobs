# Review of TropicalAndBerkovichArithmetic (pull request #9165 at 3bb30fc)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 62 changed lines since `8afd7be`. The change is one supplier section, §0.33 (nonarchimedean contractive pushouts), appended at the end of Layer 0 for ResolutionInPositiveCharacteristicPartVI; the folder is identical to the one the previous review read. The opening claim, clauses (a)–(c), the proof route and the three Checks were recomputed on degenerate and separating instances (ℤ with its usual absolute value, ℚ_p ⊗_ℤ ℚ_q, ℚ_p ⊗_ℤ ℝ, the diagonal into K × K) and hold. No finding; two small corrections and one format note, all carried over from the previous review and none blocking; nothing is left for a human to decide.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by …”) meets the published, personal and fit tests for the added §0.33: submultiplicativity, (a) and (b) are openai/math `Analysis/Nonarchimedean/Tensor/Seminorm.lean` and `Tensor/Pushout.lean` at 25d68c0; (c) over a field base is `AR/BranchDistance.lean`, for ultrametric Banach rings Kedlaya–Liu Lemma 2.3.13. Field: mathematics; no cited author matches CBirkbeck.

## Previous findings

- The previous review of this folder (at `973b775`) had no finding. Its two small corrections and its format note are not repaired: the folder has not changed since that head. They are repeated below as C01, C02 and N01.

## C01 — The supplier contracts do not list what §0.33 consumes from AdicSpacesPartII, Tau Ceti and Mathlib

The *Needs:* line of §0.33 (lines 794–797) rests on AdicSpacesPartII §R0.5, Tau Ceti `TauCeti.Huber.BanachModule.productSeminorm` and Mathlib `isUltrametricDist_iff_forall_norm_natCast_le_one`. The AdicSpacesPartII entries of `## Exact supplier contracts` (lines 2533–2534) name only §§R1.3, R0.7 and R0.18, and the `### From Tau Ceti` and `### From Mathlib` lists name neither declaration, so a reader of the contracts does not see that the roadmap now consumes them. A fix would be a sentence appended to line 2534 (“§R0.5, the product seminorm on tensor products, is used in §0.33.”) and one bullet each under `### From Tau Ceti` (the declaration, in `TauCeti/RingTheory/Huber/BanachModule/ProductSeminorm.lean`) and `### From Mathlib` (the lemma, in `Mathlib/Analysis/Normed/Field/Ultra.lean`).

## C02 — Untouched text: the supplier contracts and Layer 0 describe the libraries before the current pins

`## Exact supplier contracts` (line 2475) names Mathlib `1b1ccf4b…` and Tau Ceti `2fd255d9…`; `lake-manifest.json` pins Mathlib `9a422c5b…` and Tau Ceti `f98bd9c3…`. At that Tau Ceti pin `TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.lean` declares `TauCeti.Spectrum` on any seminormed ring with `instCompactSpace`, `instT2Space`, `comap` and `completionHomeomorph`; `BerkovichSpectrum/SpectralFormula.lean` proves `nonempty_iff_norm_one_ne_zero` and `BerkovichSpectrum/Units.lean` proves `isUnit_iff`. So §§0.1, 0.3 and 0.7–0.9, and parts of §§0.12–0.14, are realised at the pin; `Suggested.lean`'s `completion_comparison`, `compactSpace` and `nonempty` restate pinned results, and its docstring's “imported in the README from AdicSpacesPartIII” is out of date. For a separate pull request: update the pin line, name these declarations on `*In Tau Ceti:*` lines of those sections (keeping their statements), and drop the restatements from `Suggested.lean`.

## N01 — In §0.33 the same letters name maps and elements

`a : B → X` and `b : C → X` in (a) share their letters with the elements `b_i` and `b ⊗ c`, and the coprojection `i` is also the summation index (`x∘i` beside `Σ_i b_i ⊗ c_i`), so `|Σ_i a(b_i)b(c_i)|` in the route takes a second reading. Other letters for the two maps (say `φ`, `ψ`) and for the index would remove this.

## Verified sound

| Statement (added by the change, or a use of it) | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| Opening: product seminorm submultiplicative, `|1⊗1|≤1` | A=B=C=ℤ usual; A=ℤ, B=ℚ_p, C=ℚ_q, p≠q | ℤ: `|n|_π=1` for n≠0 (some term nonzero, each ≥1), `|6|_π=1≤1·1`. ℚ_p⊗ℚ_q: `1⊗1=p^k⊗p^-k`, cost `p^-k→0`, P=0 | Holds; — |
| (a) pushout among complete ultrametric targets | P=(ℤ, trivial) into X=ℚ_p; into X=ℝ | ℚ_p: `|n|_p≤1=|n|_π`, contractive. ℝ: `|2|=2>|2|_π=1`, so the ultrametric target is used. `i`, `j` contractive: `|b⊗1|≤|b|·|1|` | Holds; — |
| (b) recognition, both directions | Diagonal K→K×K (K=ℚ_p); P′=P | Diagonal: `|(x,x)|=|x|` isometric, not dense; π₁≠π₂ both factor (id, id). ⇒: P→P′, P′→P contractive inverses, hence isometric | Holds; — |
| (c) first clause | ℤ example; ℚ_p⊗_ℤℚ_q | ℤ: usual value 2 at 2 > `|2|_π=1`, excluded; seminorms ≤1 on ℤ kept. ℚ_p⊗ℚ_q: M(P)=∅ and fibre product ∅ (`|p|_p≠|p|_q`) | Holds; — |
| (c) second clause | B=ℚ_p, C=ℝ over ℤ | `|n·1|_p≤1`; ℓ¹: `1⊗1=p^k⊗p^-k`, `p^-k·p^-k→0`; both spectra ∅; fibre product ∅. `inf max ≤ inf Σ` gives the inclusion | Holds; — |
| Route: x≤1 on ℤ ⇒ x ultrametric | Binomial bound | `x(a+b)^N ≤ (N+1)·max^N`, N-th roots → max; Mathlib lemma is for `NormedDivisionRing`, applied on the §0.15 fraction field as written | Holds; — |
| Route: §0.16 applied to noncomplete A, B, C | §0.12 | §0.16 is for Banach rings; §0.12 gives M(completion)=M(A), and §0.12 is on the Needs line | Covered; — |
| Check 1 | A=B=C ultrametric; A=B=C=ℤ usual | Ultrametric: `Σb_ic_i=a` gives `|a|≤max|b_i||c_i|`, and `a⊗1` costs ≤`|a|`. ℤ: `|n|_π=1`, ℓ¹ gives `|n|` | True; — |
| Check 2 | M(ℤ, trivial) vs ultrametric points of M(ℤ, usual) | x≤1 on ℤ ⇔ x ultrametric; `|2|_∞=2>1=|2|_π` | True; — |
| Check 3 | K=ℚ_p | As in row (b) | True; — |
| Consumer: ResolutionInPositiveCharacteristicPartVI 3.2 | B=R{X_σ} ultrametric, `‖1‖≤1`, noncomplete | (c) second clause applies; M(C) a single point (§0.11); fibre product = M(R{X_σ}) | Covered; — |
| Consumer: ResolutionInPositiveCharacteristicPartVI 3.3 | Pushout over H | (b) ⇒ gives the tensor map isometric with dense image | Covered; — |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.33 | AdicSpacesPartII §R0.5 | yes, on main and at this head (heading `### R0.5`) | yes: the completed tensor product defined through the product seminorm; §R0.5 is over a complete Tate base, and §0.33 takes the arbitrary commutative base from Tau Ceti `productSeminorm` (`[CommRing A]`), cited beside it | — |

Downstream use: ResolutionInPositiveCharacteristicPartVI 3.2's quotient map onto `M(R{X_σ})`, 5 clauses: pushout of noncomplete ultrametric `R{X_σ}` and `Ĉᵃ` over C → §0.33(a); surjectivity onto the fibre product → §0.33(c), second clause; M(C), M(Ĉᵃ) singletons → §0.11; compact source, Hausdorff target → §§0.7, 0.8; dense tensor image (3.3) → §0.33(b).

- Sources: §0.33 has no source line; its derivation is in its route and was checked step by step from §§0.12, 0.15, 0.16 (read at lines 246, 305, 344). No new source locator in the change.
- Library at the pins (Mathlib `9a422c5b`, Tau Ceti `f98bd9c3`): `TauCeti.Huber.BanachModule.productSeminorm` in `TauCeti/RingTheory/Huber/BanachModule/ProductSeminorm.lean` (an `AddGroupSeminorm` over `[CommRing A]`; no submultiplicativity lemma, no pushout); `isUltrametricDist_iff_forall_norm_natCast_le_one` in `Mathlib/Analysis/Normed/Field/Ultra.lean`. Nothing at either pin states §0.33.
- Duplication: AdicSpacesPartII §R0.23, added by this pull request, treats the product seminorm of vector spaces over a nonarchimedean field (cross norm, isometry, norm); it states no ring structure or pushout, so it does not overlap §0.33. A search of all roadmaps for a contractive pushout with the product seminorm finds only this pull request.
- Record: merge base vs head, 62 insertions, 0 deletions; no layer or heading removed or retitled; §0.33 follows §0.32 and precedes `### Examples`; the README at the merge base never mentions 0.33; no hidden characters or HTML comments; no change outside the pull request's own folders. The change adds no list line.
- Checks: the worker's checks all passed. Run here: dependency check `depcheck: 164 roadmaps, 894 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line; section check `sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` of `Suggested.lean` gives six `sorry` warnings and nothing else; the file is unchanged since the merge base and the change adds no Lean.
- Pull request text: its sentence on this folder (“new sections at the end of a layer; nothing else in those folders changes”) agrees with the head. Seeded sample: none of the 15 sampled targets lies in or is affected by the changed text.
- Filed text: none found.

Overlap check: read ArakelovGeometryAndAbelianHeightsPartII, AdicSpacesPartV, ArithmeticDynamics (main) and NormalizedLinksAndModelFunctions (open), as listed, and by object AdicSpacesPartII; nothing shared: AdicSpacesPartII §§R0.5 and R0.23 own the product seminorm on modules and vector spaces, and the contractive ultrametric pushout of seminormed rings has §0.33 as its only owner. The other open pull request that changes this roadmap merges cleanly with this one, and no other adds §0.33.

Source independence: changed passages only; 6 passages (the opening paragraph, (a), (b), (c), the route of (c), the Checks) compared with AdicSpacesPartII §§R0.5 and R0.23 and Scholze Propositions 2.4 and 3.2 as §0.16 reports them, and, by the previous review at the same text, with the openai/math `Tensor/Pushout.lean` and `Tensor/Seminorm.lean` docstrings and Kedlaya–Liu Definition 2.1.10 and Lemma 2.3.13; nothing shared beyond the defining formula. No layer was added, removed or reordered, so the contents were not compared.

Research link: §0.33 is the ultrametric counterpart of §0.16 (Scholze, Berkovich Motives, 2025, Propositions 2.4 and 3.2). Kedlaya–Liu (2015), Definition 2.1.10 and Lemma 2.3.13, give the product-seminorm tensor product and the surjectivity of its spectrum, and ResolutionInPositiveCharacteristicPartVI 3.2 uses §0.33 for continuity of branch distances. Rests on the README and kedlaya-liu §§2.1–2.3.

## Filed text

Filed text: none found.

## Not verifiable

- The published venue of kedlaya-liu: only its arXiv version is cached, so the Scope line rests on decision 1, not on that venue.
- The openai/math files named on the Scope line were not reopened in this round; the line is carried from the previous review of the same text.

## Source issues

- none

## For the human reviewers

- none
