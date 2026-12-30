# Review of VectorBundlesAndIsocrystals (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 103 changed lines since `5ec944d`. The folder's change against the merge base is the same 246 README lines as before; everything that changed since the previous review came in with the merge of `main` (the completed ring of §0.2 with its new Check, the definition of nonpositive curvature, and the generated progress and status files), and both mathematical passages are correct as they stand. The description now names the three moves the previous review found unstated. No small correction; two format notes on text the pull request does not touch are carried over. Nothing is left for a human beyond the final approval.

## N01 — Untouched text: `README.md`, Layer 5, *Bounded period targets of BC maps* (line 1649): "the content is that one N serves every `Λ`" undersells the statement

Carried from the previous review; the pull request does not change this passage, so it is for a separate pull request. Uniformity over the elements of a single `W(Λ)` is already the point at `Λ = C`. "one N serves every element of every `W(Λ)`" would say what is meant.

## N02 — Untouched text: `README.md`, Layer 5, *Countable inverse systems of BC objects* (line 1633): "the left heart", while LocallyAnalyticDistributions §0.0 constructs two

Carried from the previous review; the pull request does not change this passage, so it is for a separate pull request. §0.0 builds a nonseparated and a Hausdorff left heart; all terms here are Fréchet and `ker δ_Λ` is closed, so the statement holds in both. "in either left heart" would remove the choice.

## Previous findings

The previous report had no finding (R); its small correction and two format notes are accounted for here.

- C01 — repaired: the description's entry now reads "*Independence of the ample line bundle* moves from the end of the block that is now §3.1 to the end of §3.3 … *Local purity without global pure models* and *Pure modules in short exact sequences* move from §6.4 to the end of §6.5".
- N01 — not repaired: line 1649 still reads "the content is that one N serves every `Λ`". Written again as N01, as untouched text.
- N02 — not repaired: line 1633 still reads "In the left heart of nonarchimedean locally convex `ℚ_p`-spaces". Written again as N02, as untouched text.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §0.2, the ring completed: `W_𝒪_E(R⁺)[1/π, 1/[ϖ]]` = expansions with bounded `x_n`, finitely many negative powers of `π`; every Gauss norm finite | `[ϖ]^(−k)π^(−m)Σπ^n[y_n]`, `y_n ∈ R⁺`; bounded set `B ⊂ R` | coefficients `ϖ^(−k)y_(n+m)` bounded; `B ⊂ ϖ^(−k−1)R⁺` since `ϖR° ⊂ R⁺`; `sup_n |π|^n C^ρ < ∞` | true; independent of `R⁺`, `ϖ` | none (text of `main`) |
| §0.2, "equivalently, complete the expansions whose terms tend to zero at `s`; the bounded ones are dense" | tail `Σ_{n>N} π^n[x_n]` at both endpoints, `r < s` | at `s`: `→ 0` by hypothesis; at `r`: `|π|^n|x_n|^r ≤ max(|π|^n, |π|^n|x_n|^s) → 0` | truncations converge in both norms | none |
| §0.2 new Check: `x = Σ_{n≥0} π^n[ϖ^(−n)]`, `|ϖ|^s = |π|`, `|ϖ|` multiplicative | terms at `s` and at `r`; distance to bounded `y`, `|y_n| ≤ C` | at `s`: `|π|^n|ϖ|^(−ns) = 1` each; at `r`: `|π|^(n(1−r/s)) ≤ 1`, `= 1` at `n=0`. If `|x−y|_s = δ < 1`: `|x_n| ≤ max_{i≤n}(|z_i|,|y_i|) ≤ max(δ^(1/s)|ϖ|^(−n), C) < |ϖ|^(−n)` for large n | true: both norms 1, distance ≥ 1 | none |
| Layer 5, nonpositive curvature: injection into `Λ↦M⊗B⁺_dR(Λ)`, M finitely generated; "an arbitrary VS with a `B⁺_dR` action would be no condition" | any W with `w↦1⊗w`; `W = V₁`; `W = (BdR⁺)^d` | `w↦1⊗w` into `B⁺_dR(Λ)⊗_{ℚ_p}W(Λ)` is injective (`ℚ_p` a field) for every W; `V₁ = ` space of `M = B⁺_dR/t`; `M = (B⁺_dR)^d` gives negative ⇒ nonpositive | consistent; affine and negative both nonpositive | none (text of `main`) |
| Description, entry for this roadmap: the three further moves | positions at merge base and head | base: *Independence…* at 763 before *Robba topology*; head 909, last unit of §3.3. Base: *Local purity…*, *Pure modules in short exact sequences* at 1821, 1829 under *Ring/sheaf comparisons*; head 1910, 1918, end of §6.5; the three opening sentences now in line 1847 | agrees | none |
| Description: "0 → 8, 1 → 3, 2 → 4, 3 → 3, 4 → 3, 6 → 7 … §§5.1–5.2"; "§§2.2, 2.3 and 4.2 need §5.1" | headings and *Needs:* lines at head | Layer 3: 3.1–3.3; Layer 6: 6.1–6.7; Layer 5: 5.1, 5.2 numbered; §5.1 on the *Needs:* lines at 519, 559, 999 | agrees | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.2 | PadicHodgeTheory §7.5 | yes, *Relative analytic periods and chartwise curves* | yes | *Needs:* line unchanged |
| 0.2 | AdicSpacesPartIII §§R3.1–R3.5 | yes, R3.1–R3.5 (sheaf and acyclicity, Kiehl, quasi-Stein, bundles on sheafy Tate affinoids) | yes | unchanged |
| 0.2 | AdicSpacesPartII §§R0.3–R0.5 | yes, completed tensor products and uniformization | yes | unchanged |
| 0.2 | PerfectoidSpaces Layers P1–P3 | yes, three layer headings | yes | unchanged |
| 0.2 | SchemeAndStackFoundations §§2.2 and 2.5 | yes, Čech spectral sequences; vanishing | yes | unchanged |
| Layer 5, *Curvature* | PadicHodgeTheory §§0.2–0.5 and 2.2 | yes, all five headings | yes | unchanged |

- Changed passages: `README.md` 9 lines (§0.2: one paragraph, one new Check; *Curvature*: one paragraph, one API bullet, one locator line), all from two changes already on `main`; `PROGRESS.md` and `STATUS.md` are generated. `Suggested.lean` is unchanged. Against the merge base the folder differs in `README.md` only (138 insertions, 108 deletions), as at `5ec944d`.
- Source locators checked against the text: 2 (CN author copy, Definition 3.5, p. 13, and Definition 4.4(i), p. 21: modules killed by a power of t, base-changed). None of the fifteen sampled sections lies in a changed passage.
- Record: 7 layers at the merge base and at the head, none removed or retitled.
- Automatic checks: all passed. Dependency check: `depcheck: 166 roadmaps, 1151 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry` at line 81. The file is unchanged, so the one-tactic probe was not rerun.
- Changes outside the folder: all lie in roadmap folders the pull request lists as its own, or are its fingerprint-change record; `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontaine, RelativeFarguesFontainePartII, CstConjectureForDaggerVarieties and PadicHodgeTheory; nothing shared: the change since the previous review adds no object. One other open pull request changes this roadmap and merges cleanly with this head.

Source independence: changed passages only. 2 passages compared with 1 source (CN author copy, Definitions 3.5 and 4.4(i)), none shared; the §0.2 passage is the roadmap's own formulation. Largest share FS, 43 of 156 linked locators, as before. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 are the vector-bundle, Banach–Colmez and family foundations of Fargues–Scholze's geometrization of local Langlands (2021, Ch. II) and of Fargues–Fontaine's classification (Astérisque 406, 2018); Layer 5's classical category is that of Colmez–Nizioł. This rests on the README's summary and references and on FS Ch. II.

Scope: mainstream mathematics — Fargues–Fontaine, Astérisque 406 (SMF, 2018; publisher's page); Caraiani–Scholze, Annals of Math. 186 (2017; journal page); Colmez–Nizioł, Duke Math. J. 174 (2025; arXiv journal reference); Fargues–Scholze, accepted preprint. No cited author is the pull request's author; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the fingerprint report could not be made for this head, so the record's classifications were not checked.
- The description's counts for the whole pull request (thirty-nine layers, 2470 sections in 86 roadmaps) and its entries for other roadmaps: outside this folder's review.
- KL §§5.1–5.3 at its locator for the §0.2 passage: not opened this round; the equivalence of the two descriptions of the completed ring and the new Check were computed directly (the table above).

## Source issues

- **Gap** in CN-author at Definition 3.5, printed page 13: the source says nonpositive curvature is an injection into a `B⁺_dR`-Module, glossed as a Vector Space with a `B⁺_dR` action; it should be the base change of a `B⁺_dR`-module as in Definition 4.4(i), since every W embeds in one with such an action; affects nothing.

## For the human reviewers

- none
