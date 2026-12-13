# Review of ProductsOfSubspaces (pull request #5536 at db74e17)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The previous review had no finding; its small correction and both format notes are repaired, and the rewritten duality and kernel paragraphs of §2.2 were recomputed step by step and agree with Bachoc, Serra and Zémor at the cited places. The three Lean statements are unchanged and still elaborate. Three points remain for the human reviewers: the preprint [H], the linked formalization [L], and the linked PDF of [HLX].

## Previous findings

- C01 — repaired: "For each nonzero `K`-linear functional `ℓ` … Prove the duality statements for every such `ℓ`"; the field property now says "choose a new functional `ℓ` vanishing on `FᵢS` with `ℓ(y) = 1`".
- N01 — repaired: "An `i`-kernel is a member of this family of least dimension among those with boundary `λᵢ`", the family being the saturated finite-dimensional spaces and their duals.
- N02 — repaired: the docstring of `prime_degree` now states "nonzero `K`-subspaces `A` and `B` satisfy `min(d, dim A + dim B − 1) ≤ dim AB`" for prime `d = [L : K]`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.2 duality for every `ℓ` | `ℓ ≠ 0`, `x ≠ 0`; `X` finite-dimensional | `ℓ(xM) = ℓ(M) ≠ 0`, so nondegenerate; `X★S ⊆ X⊥` gives `∂X★ ≤ ∂X`; `y ∈ X★★ ⇔ yS ⊆ (XS)⊥⊥ = XS` | true for each `ℓ`; `sat`, `∂` do not mention `ℓ`; BSZ Lemmas 9, 10 | none |
| 2.2 the family; involution | `X` saturated finite-dimensional; `X = X₁★` | `X★★ = sat X = X`; `X₁★★★ = X₁★`; `∂X★ ≤ ∂X` both ways gives equality | true; BSZ Lemma 11 (lines 237–264) | none |
| 2.2 positive boundary | `∂X = 0`, `X` finite-dimensional; infinite-dimensional member | `XS = X`, `S ⊆ H(X)`, field, so `M·X = X`: `X ∈ {0, M}`; dual has the same boundary | true; BSZ lines 327–328 | none |
| 2.2 kernels independent of `ℓ` | `M` infinite over `K`; `M` finite | infinite-dimensional member `X₁★` has dual `X₁` finite-dimensional, same boundary, so never of least dimension; in finite degree duals are saturated finite-dimensional | true; BSZ lines 317–326 | none |
| 2.2 `Fᵢ ⊋ K` | `∂K` when `H(S) = K` | `∂K = dim S − 1 > λᵢ`, so `Fᵢ ≠ K`; `1 ∈ Fᵢ` | true; BSZ line 330 has `K` as the kernel for `dim S − 1` | none |
| 2.2 first kernel | 1-cell `X`, `0 ≠ x ∈ X` | `dim xF₁ ≤ dim X★`; criterion: `(X + xF₁)★★ ≠ M`, boundary `≥ λ₁`; submodularity: `∂(X ∩ xF₁) ≤ 2λ₁ − λ₁` | equals `λ₁`, minimality gives `xF₁ ⊆ X`; BSZ Proposition 16 | none |
| 2.2 field property | `y ∈ xFᵢS ∖ FᵢS`, `ℓ(FᵢS) = 0`, `ℓ(y) = 1` | `1 ∈ (FᵢS)⊥ = Fᵢ★`; `ℓ(xFᵢS) ∋ 1`, so `x ∉ Fᵢ★`; criterion with `X = Fᵢ`, `Y = Fᵢ★`, `Y★ = Fᵢ`: `Z ≠ M`; `Z★ = Fᵢ ∩ Fᵢ★ ⊊ Fᵢ`; `∂Z ≥ λᵢ`; `∂(Fᵢ ∩ Fᵢ★) ≤ 2λᵢ − λᵢ` | contradiction with minimality of `Fᵢ` and of the earlier `Fⱼ ⊋ Fᵢ`; BSZ Proposition 21 (lines 445–463) | none |
| 2.2 conclusion in `M` | `ST ≠ M` with small growth | `sat T ⊇ T ≠ 0`, `sat(T)S = TS ≠ M`; `0 < ∂sat T ≤ dim ST − dim T < dim S − 1` | true; the smallest kernel lies in the kernel of that boundary | none |
| `prime_degree` docstring | statement beside docstring | both read `min(d, dim A + dim B − 1) ≤ dim AB`, `d` prime, `A, B ≠ 0` | agree | none |

The rows for the untouched statements stand as in the previous review, of `dd27355`.

- Source locators checked against the text in the changed passages: 5 of 5 (BSZ §2 with Lemmas 9–12, §3, Theorem 15, Propositions 20–22, Proposition 21), all at arXiv v2.
- Seeded sample: of the six sampled sections only §2.2 has changed passages; they are the rows above. §§1.1, 1.2, 2.1, 3.1, 3.2 are unchanged.
- Lean: the diff changes one docstring and no statement; the file elaborates with `sorry` as the only warning (three declarations). One-tactic probes were not repeated, the statements being those probed at `dd27355`.
- Cross-roadmap supplier citations in the changed passages: none, so no table of supplier citations.
- Dependency check output: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside the folder: none. The automatic checks all passed on this head.
- The pull request's title and description: no sentence is contradicted by this head; the change since `dd27355` alters nothing they describe.
- Overlap check: read ConsecutiveCubeLayers, TameSzpiro, RadicalPairs, PrimeProductIntervals, FourierAnalyticAdditiveCombinatorics (as read at `dd27355`; the change adds no object and no layer); nothing shared.
- Source independence: changed passages only; 5 passages compared with 1 source (BSZ), none shared beyond formulas; largest share BSZ, 9 of 15 locators; no layer added, removed or reordered, so the contents were not compared again. HLX and H could not be read.
- Research link: §2.2 is the theorem of Hou, Leung and Xiang (2002) in the generality of Bachoc, Serra and Zémor (2018), who proved Hou's conjecture; §3.1 is the lower bound of Eliahou, Kervaire and Lecouvey (2008); §3.2 is used by Henriksson's preprint [H]. Rests on BSZ and EKL as read and on the README's references.

## Not verifiable

- [HLX] Lemma 2.1 and Theorem 2.4: the DOI resolves only to a paywalled page and the linked PDF is on a host that could not be shown to be an author's page; untouched by this change.
- [H] Lemma 4, pp. 2–3: the Zenodo record is on a host the sources service does not classify; untouched by this change.

## Source issues

- none

## For the human reviewers

- Scope: the only source for §3.2 is [H], a Zenodo preprint dated 12 December 2026 by the pull request's author, which the README says credits an AI model for the main contributions to its proof. §§2.2 and 3.1 rest on refereed papers.
- Licence: [L] is the author's own repository; its licence file at the cited commit is CC BY 4.0. `Suggested.lean` shares the names `kneser` and `gain` and the binders `h1`, `hgen` with its `Solution.lean`; the statements differ.
- Licence: the README links a PDF of [HLX] (now labelled "PDF", formerly "Author's copy") on a university-hosted file URL that names no author; whether it is an author's own posting could not be settled.
- Not tested: wording and arrangement were not compared with [HLX] or [H], whose texts could not be read.
