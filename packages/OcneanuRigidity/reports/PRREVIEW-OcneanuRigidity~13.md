# Review of OcneanuRigidity (pull request #6785 at 48ba5df)

**Verdict:** accepted

**Summary.** An incremental re-review of the 34 lines changed since `3b600d7`: accepted. The three small corrections and the format note of the previous review are repaired, and the question it asked is answered in the text: §9.2 now says that its consumer uses the twist-free proof of [EGNO] Proposition 9.15.4(i) and not the chosen-twist variant. The added sentences and locators were checked against the sources and hold. There are two format notes, none blocking; nothing is left for a human to decide.

## N01 — [EGNO] calls the map of 9.2's new paragraph the Drinfeld morphism

The fourth paragraph of 9.2 (TauCetiRoadmap/OcneanuRigidity/README.md, line 1127) speaks of the "Drinfeld-isomorphism proof" of [EGNO] Proposition 9.15.4(i). The source's name for `u_X : X → X**` is the Drinfeld morphism (Definition 8.9.4); it is an isomorphism in a braided fusion category, so nothing is false. Would "the proof by the Drinfeld morphism `u`" serve a reader who searches the book for the term?

## N02 — "not ungraded coefficient vector spaces" does not say what it excludes

In the third paragraph of 9.2 (line 1118), "The coefficients are the two objects of Z(id), not ungraded coefficient vector spaces" uses a term the roadmap defines nowhere. If the point is that the coefficients carry their half-braidings (so that the complex is that of 3.1 with coefficients, not the complex of 3.1 with trivial coefficients tensored with a vector space), say that.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.2 | BraidedFusionAndModularData §0.1 | yes, on main ("Centralizer structure") | yes | the transparent centre and its simple classes; now written with its sign on the *Needs:* line |
| 9.2 | PivotalSpherical Layer 10 | yes, on main ("balanced, ribbon and the centre") | yes | the layer's record holds `TauCeti.BalancedCategory`; its spherical-implies-ribbon theorem is not used, as the contracts now say |

## Previous findings

The previous report had no finding (R); its other remarks, for the record:

- C01 — repaired: "For `C` separable fusion and braided over `k` of characteristic other than 2 with a balanced structure `θ`"; and "The free-action statement alone requires fusion, not separability".
- C02 — repaired: "From Tau Ceti" lists `TauCeti.frobeniusPerronDim`, `TauCeti.one_le_frobeniusPerronDim`, `TauCeti.BalancedCategory`; "From other roadmaps" lists PivotalSpherical Layer 10 and BraidedFusionAndModularData §0.1; the scope names the transparent centre's owner.
- C03 — repaired: the description says "BraidedFusionAndModularData §0.1 and PivotalSpherical Layer 10 are new suppliers; the scope no longer excludes counting tensor functors and assigns it to §9.2".
- N01 — repaired: "*Needs:* … BraidedFusionAndModularData §0.1; PivotalSpherical Layer 10".
- Question (which fermion condition the consumer has) — answered: the consumer's §5.2 uses [EGNO] Proposition 9.15.4(i) over ℂ and "does not consume §9.2's chosen-balanced-twist variant".

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other | Result / change |
| --- | --- | --- | --- | --- |
| 9.2: "ker δ²=im δ¹=0" | README's indexing `δⁿ: Cⁿ → Cⁿ⁺¹` (README line 115: `δ⁰ = 0`, `δ¹ = id`, `δ² = 0` for `𝟭 Vec`); sVec | `H² = 0` gives `ker δ² = im δ¹`; `C¹ = Nat(f ⊗ id, id) = 0` gives `im δ¹ = 0` | sVec: `C¹ = Hom(f,𝟙) ⊕ Hom(𝟙,f) = 0`, so 2-cocycles are 0 | true; indexing agrees with the Conventions |
| 9.2: vanishing holds over algebraically closed `k` with nonzero global dimension | [GHS] Remark 3.19 (GHS line 1039) | source: Lemma 3.17 and Corollary 3.18 persist when `dim C ≠ 0` | README 4.1: `C` separable, i.e. global dimension nonzero | same hypothesis; printed p. 26 |
| 9.2: free action needs fusion only | route: `θ_X` scalar invertible on simple `X`, char ≠ 2; `Rep(S₃)`, Ising | `θ_(f⊗X) = −θ_X`, so `f⊗X ≅ X` forces `2θ_X = 0` | no use of `H² = 0` or global dimension in this step | true; separability enters only at 4.1 |
| 9.2: consumer uses [EGNO] Proposition 9.15.4(i) without a twist | EGNO line 16044–16052; consumer §§5.2, 5.3 | source: `sVec ⊂ C′`, `χ` its generator, `Y` simple, then `χ⊗Y ≇ Y`, by the trace of `u` with `u|χ = −1` | consumer §5.2 cites the same proposition, p. 318, over ℂ; §5.3 needs OcneanuRigidity §§3.1, 4.1, 9.1–9.2 | agrees on both sides |
| Supplier contracts: new Tau Ceti entries | pinned files opened | `frobeniusPerronDim`, `one_le_frobeniusPerronDim` in `TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean` | `BalancedCategory` with `twist_tensor` in `TauCeti/CategoryTheory/Monoidal/Braided/Balanced/Basic.lean` | names and files as the README gives them |

The rows of the previous review for untouched statements stand as in that review, of `3b600d7`.

- Source locators checked against the text: 6 in 9.2, the sampled target that falls in the changed passages ([ENO] Theorem 2.31, ENO2005 line 415; [ENO] §9.1, line 1942; [GHS] Definition 3.3; Corollary 3.18, GHS line 1026, printed p. 25; Remark 3.19, line 1039, printed p. 26; [EGNO] Proposition 9.15.4(i), EGNO line 16044, printed p. 318); 0 wrong. The other sampled targets lie in untouched text.
- Library declarations opened at the pin: 3 (row above).
- Cross-roadmap citations resolved: 2 suppliers on main (table above); 2 mentions of the consumer AccessibleTensorTowersAndCompactReconstruction §§5.2, 5.3 read at this head, both accurate; they stand outside the *Needs:* paragraph and make no supplier edge.
- Dependency check: `depcheck: 140 roadmaps, 691 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against a69dec289df2 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` at the pins gives 5 `sorry` warnings and nothing else; the file is unchanged against the base. All automatic checks passed at this head.
- Fingerprint record: Layer 9, 9.1 and the [EGNO] reference entry are recorded editorial and are: 9.1's statement is untouched, the layer gains only its Dependencies sentence (9.2 is a new unit and inherits no completion), the reference gains a locator. Record: no layer, heading or item lost against the merge base; `core = true` present.
- Pull request text: the paragraph on this folder agrees with the head (new suppliers, the removed exclusion, the consumer not using the chosen-twist variant; eighteen fingerprint transitions).
- Filed text: none found.

Overlap check: read PresentationsOfMonoidalCategories, PivotalSpherical, BraidedFusionAndModularData; nothing shared: the transparent centre is BraidedFusionAndModularData §0.1's and is cited, the balanced structure is PivotalSpherical Layer 10's and is cited. One other open pull request of the same author changes this roadmap and merges cleanly with this head.

Source independence: changed passages only; 4 added passages of 9.2 and the reference entry compared with 2 sources ([GHS] Remark 3.19; [EGNO] Proposition 9.15.4 and its proof), none shared beyond standard terms; largest share GHS, as in the previous review; no layer added, removed or reordered.

Research link: 9.2 states the finiteness of tensor functors of Etingof–Nikshych–Ostrik (2005, Theorem 2.31) and uses the coefficient vanishing of Gainutdinov–Haferkamp–Schweigert (2023, Corollary 3.18); it is consumed by the compact reconstruction of Galindo–Rowell–Ruan (arXiv:2611.27972) as planned in AccessibleTensorTowersAndCompactReconstruction §5.3. Rests on the README's sources and that consumer's README.

Scope: mainstream mathematics — the changed target states Etingof–Nikshych–Ostrik, Ann. of Math. 162 (2005), Theorem 2.31, and uses Gainutdinov–Haferkamp–Schweigert, Adv. Math. 414 (2023), 108853 (venue from its DOI record); no cited author matches the pull request's author; the fermion statement is a repair the previous review asked for, derived in the text.

## Filed text

Filed text: none found.

## Not verifiable

- The chosen-twist free action of 9.2 has no source line of its own; it was checked by recomputing the derivation the text gives.
- BarrBeck §§1, 4: settled as uncertified, cited by locator only; untouched by this change.

## Source issues

- none

## For the human reviewers

- none
