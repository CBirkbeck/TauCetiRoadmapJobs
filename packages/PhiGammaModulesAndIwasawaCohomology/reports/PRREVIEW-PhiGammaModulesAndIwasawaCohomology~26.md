# Review of PhiGammaModulesAndIwasawaCohomology (pull request #6704 at cdbdb5a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `e6904e6`, and a check of the pull request's title and description against this head. The one changed sentence, in the route of §6.4 (2), now states the linearity of `θ∘φ^{−s}` correctly (linear over `B_F^+/φ^{s−1}(q)`, `σ^{−s}`-semilinear over `F_s`), and the count of the exponents that rests on it was recomputed and stands. The title and the description agree with the head: the section and roadmap counts, this roadmap's bullet, and its sentence on the differences from #3027 were each checked. Accepted; one small correction and three format notes, all carried from the previous review, none blocking, and one fact for the human reviewers.

## C01 — The heading of §6.0 changes its words and the old anchor is not kept

"6.0 Wach modules and filtered crystalline reduction" on `main` is "6.0 Wach modules" at this head (line 2493). Nothing links to the old anchor on `main` or in the folders this pull request changes, so nothing breaks today. A line `<a id="60-wach-modules-and-filtered-crystalline-reduction"></a>` before the heading would keep it. Carried from the previous review.

## N01 — The References entry for Berger-Wach-2004 does not list Lemme I.3.2 and Proposition III.1.2, which the route of §6.4 cites

## N02 — The reference key Berger-Wach-2004 names Wach, although Berger wrote the paper alone

With the Wach-1996 entry beside it, a reader may take the 2004 paper for joint work. A matter of taste.

## N03 — The Layer 6 bullet of the docstring of `Suggested.lean` names the existence, good-basis and Iwasawa-interface theorems but not the open-disc comparison and the crystallinity criterion

They need the same absent carriers (the Wach lattices and the étale module over `O_E⊗A_F`); one added clause would say why they are not stated.

## Previous findings

- C01 — repaired: "`θ∘φ^{−s}` embeds this `m`-dimensional `F_s`-space, linearly over `B_F^+/φ^{s−1}(q)` (so `σ^{−s}`-semilinearly over `F_s`, `σ` the Witt Frobenius of `F` extended by `σ(ζ_{p^s}) = ζ_{p^s}`)".
- C02 — not repaired: line 2493 reads "### 6.0 Wach modules" with no anchor line before it; it is C01 above.
- C03 — repaired: the description now says "except in thirteen roadmaps", has a sentence "In PhiGammaModulesAndIwasawaCohomology, §§6.5–6.6 are stated, like §6.4, for `F = W(k)[1/p]`…", and its bullet names the three corrected supplier citations.
- N01 — not repaired: the entry lists "Exemple I.3.3, Remarque I.3.1, Propositions II.1.1, II.2.1, II.3.1, III.2.1 and III.2.2 and §III.4"; N01 above.
- N02 — not repaired: the key is unchanged; N02 above.
- N03 — not repaired: "Layer 6's Wach existence, good-basis and Iwasawa-interface theorems need the embedded Wach lattices"; N03 above.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §6.4 route: linearity of `θ∘φ^{−s}` on `N(V)/φ^{s−1}(q)N(V)` | `aπ^n`, `a∈F`; `k=𝔽_p`; `F=ℚ_{p²}`, `s=1,2`; `p=2`, `s=1` | evaluation: `a(ζ−1)^n`; `θ∘φ^{−s}`: `σ^{−s}(a)(ζ−1)^n`. `k=𝔽_p`: equal. `ℚ_{p²}`: `s=1` gives `σ(a)`, `s=2` gives `a`. `p=2`: `ζ_2=−1`, `F_1=F`, map `σ^{−1}` | semilinear as the head says; `σ` extends since `F_s = F⊗ℚ_p(ζ_{p^s})` | none |
| §6.4 route: the count under a semilinear map | `χ^{−b}`-eigenspace of `Γ_s`; `λ∈F_s` | `f(λx)=σ^{−s}(λ)f(x)`, `σ` commutes with `Γ_F` on `F_s` (one moves `F`, the other `ζ`); image of an eigenspace is an `F_s`-subspace of the same dimension in the same eigenspace | `#{β=b} ≤ #{r=b}`, sums `m`, equality | none |
| §6.4 route: target eigenspaces (cited PadicPeriodRings §1.9) | `F̂_∞(b−r_j)^{Γ_s} = C(b−r_j)^{G_{F_s}}`, `K=F_s` | `F_s` when `r_j=b`, `0` otherwise | as cited | none |
| Description: counts | bullets against the diff from `main` | 5+3+2+9 = 19 sections; 3+9 = 12 roadmaps; 3 more with citations only; 15 folders changed; 2 `Suggested.lean` changed (DeformationAndDerivedPatchingAlgebra, VonNeumannAlgebras) | agree | none |
| Description: "except in thirteen roadmaps" | sentences "In X, …" | 13 roadmaps named, this one among them | agree | none |
| Description: this roadmap against #3027 | README at `5181fd7` beside this head | differences: overview "Layer 6"; line 911 §§R3.2–R3.4; `F` of §§6.5–6.6; route of §6.4 with its notation and Needs; §6.4b; §6.5 citations; analytic contract. Each is in the sentence | agree | none |

The rows of the previous review for the untouched statements stand as in that review, of `e6904e6`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.4 | PadicPeriodRings §§1.1–1.9 | yes, on `main` | yes: §1.9 states `H⁰(G_K, C_K(i)) = K` for `i = 0` and `0` otherwise, for the `K` of its Conventions | the changed sentence leads into this citation |

- Source locators checked this round: none new; the changed sentence adds no locator. Berger-Wach-2004 Remarque I.3.1 was read in the previous round.
- Cross-roadmap citations resolved: 1 (the row above), on `main`.
- Record: 8 layers at the merge base and at the head; none removed, retitled or renumbered.
- Automatic checks: all passed. Dependency check output: `depcheck: 39 roadmaps, 131 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PhiGammaModulesAndIwasawaCohomology/Suggested.lean` gives `declaration uses sorry` (line 65) as its only warning. The file is unchanged against `main`.
- The description quoted to this review is the whole description and equals the pull request's present text at this head.
- Other open changes to this roadmap: #3027 conflicts with this head in this README and adds §§6.4, 6.4b and 6.5 under the same ids; the description states that #3027 drops these files once this part merges and `main` is merged there. The marking of the core roadmaps merges cleanly.

Overlap check: read PadicHodgeTheory, SelmerIwasawaCohomology, AInfCohomology, WachLatticesOverTheCyclotomicTower. Berger's comparison after inverting `t` and the crystallinity criterion with one height bound are owned here (§§6.4, 6.6) and cited by WachLatticesOverTheCyclotomicTower 6.4 (6) and (8), which keeps the labelled criterion. PadicHodgeTheory consumes §§6.0–6.1 and 6.4a and owns none of these objects. SelmerIwasawaCohomology and AInfCohomology share nothing. Unchanged by this round's diff.

Source independence: changed passages only. 1 passage compared with 1 source (Berger-Wach-2004, Remarque I.3.1 and the proof of Proposition III.2.2), none shared: the source is in French and does not state the semilinearity. Largest share: KPX, 90 mentions of the key in the README. Contents not compared: the diff adds, removes or reorders no layer.

Research link: Layers 3–7 are the finiteness, duality and triangulation theorems of Kedlaya–Pottharst–Xiao. Layer 6's Wach modules (Wach 1996, Berger 2004) and their comparison with `D_cris` underlie the Iwasawa theory of modular forms of Lei–Loeffler–Zerbes (2010, 2011). This rests on the README's References and on Berger's and Wach's texts as read.

Scope: mainstream mathematics — the sections this pull request adds state theorems of Wach (Bulletin de la Société Mathématique de France 124, 1996, verified on the Numdam copy) and Berger (Compositio Mathematica 140, 2004; the author's manuscript was read, the venue is as the README gives it); neither author is the pull request's author.

The four tests: the field is p-adic Hodge theory (number theory); the added sections are published as above, and the roadmap's base on `main` is the theory of Kedlaya–Pottharst–Xiao; no cited manuscript or repository is the pull request author's; the sections are used by the Iwasawa theory of crystalline representations and rest on PadicPeriodRings on `main`.

## Not verifiable

- The venue of Berger-Wach-2004 is not printed on the author's manuscript that was read; it is taken from the README's References.
- The seeded sample was not re-read: none of its targets falls in the changed passage.

## Source issues

- none

## For the human reviewers

- §6.4, §6.4b and §6.5 are also added under the same ids by #3027, whose README for this roadmap differs from this head in about 60 lines. Whichever merges second must take this head's text for these sections.
