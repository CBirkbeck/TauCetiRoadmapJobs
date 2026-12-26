# Review of LocalFieldsRamificationPartII (pull request #9170 at 9d95657)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 109 changed lines since `f4e66f8`. It covers the supplier addition §5.7 (clauses (a)–(e), its route and four Checks), the four added list entries (downstream consumers, `### From Mathlib`, `### From Tau Ceti`, the ClassicalAdicEtaleCohomology §5.3 contract) and the new declaration `valueGroup_eq_sup_zpowers_of_gauss`, against §§5.1 and 5.3, ClassicalAdicEtaleCohomology §5.3, the consumer ResolutionInPositiveCharacteristicPartIII, Kuhlmann–Kuhlmann–Vişan 2016 and the pinned libraries. The earlier finding is repaired: clause (e) now takes the weighted Gauss valuation from Tau Ceti's `Valuation.gauss` and states only the value group, which the pin lacks. Accepted; four small corrections and no format note, none blocking, and nothing for a human to decide.

## C01 — The Layer 5 Dependencies do not record what §5.7 needs

A reader of the Dependencies paragraph of Layer 5 (line 1469) is told that ClassicalAdicEtaleCohomology §5.3 is used by §5.5 alone: it reads "ClassicalAdicEtaleCohomology §5.3 (§5.5)". Clause (e) of §5.7 uses that section too, for the Gauss valuation of weight `1`, and §5.7 also needs §§5.1 and 5.3, Mathlib's `Valuation.extendToLocalization` and `MonoidWithZeroHom.valueGroup`, and Tau Ceti's `Valuation.gauss`, none of which the paragraph attributes to it. The supplier contracts now record all of this; the Dependencies paragraph does not.

A sentence appended at the end of that paragraph would do, for example: "§5.7 needs §§5.1 and 5.3, ClassicalAdicEtaleCohomology §5.3 (clause (e), weight `1`), Mathlib `Valuation.extendToLocalization` and `MonoidWithZeroHom.valueGroup`, and Tau Ceti `Valuation.gauss`."

## C02 — The `kkv16` entry of the References lacks the two locators that clause (e) cites

Clause (e) (line 1414) and the docstring of the new declaration cite Kuhlmann–Kuhlmann–Vişan 2016, definition (8), p. 6, and Corollary 2.2, p. 7. Both are right in the author's preprint pagination, which the entry uses: definition (8) is on the page headed 6, and Corollary 2.2, which says that (8) induces a valuation of `K(X_1, …, X_m)` extending `v` for a weight in any ordered abelian group containing the value group, is on the page headed 7. The References entry (line 2012) still ends "Lemma 2.1, p. 6; inequality (12), p. 8", so the list of what the roadmap takes from this paper is incomplete.

Appending "; definition (8), p. 6; Corollary 2.2, p. 7" at the end of that entry would complete it.

## C03 — Two other open pull requests also add a §5.7 to this README

#8690 (ValuationsOfOrderedFields) and #9181 (ResolutionInPositiveCharacteristicPartII) each add a §5.7 at the end of Layer 5. The second to merge renumbers its addition and its citations. The description already says so and gives the order in this folder (#8690, then this pull request, then #9181), so nothing is asked here beyond the renumbering at the rebase: if #8690 merges first, the section added here takes the next free id and the citations in ResolutionInPositiveCharacteristicPartIII §§1.2, 3.5, 3.6 and 4.1 follow it.

## C04 — Untouched text: README, §2.1, §§3.4–3.5 and the supplier contracts (lines 593, 1035–1039, 1067, 1925–1929, 1997) keep three supplier gaps inherited from main

These are `gap:source-side-fpqc-descent` and `gap:source-side-etale-descent`, under "What SchemeAndStackFoundations must provide" (EGA IV 17.7.5(iv) and 17.7.7), and `gap:char-p-galois-h2-vanishing`, under "What ProfiniteCohomology must provide". Both suppliers are on main. In a separate pull request, the repair would state each as a new section at the end of SchemeAndStackFoundations Layer 1 and of ProfiniteCohomology Layer 9 and cite it, or state it in this roadmap. This does not block, and this pull request leaves that text alone.

## Verified sound

Earlier findings at this head:

- R01 (clause (e) restated Tau Ceti's weighted Gauss valuation): repaired. Clause (e) now reads "is Tau Ceti's `Valuation.gauss u r`, multiplicative by `Polynomial.gaussValuation_mul`", extends it by Mathlib's `Valuation.extendToLocalization`, and asks only for the value group and the comparison at `r = 1`; the Lean target is the value-group statement, and `### From Tau Ceti` and the Needs line name the declarations.
- C01 (supplier lists): partly repaired. The `### From Mathlib` and `### From Tau Ceti` entries and the sentence on the ClassicalAdicEtaleCohomology §5.3 contract are there; the Layer 5 Dependencies are unchanged (C01 above).
- C02 (two adders of §5.7): stands as a fact (C03 above); the description states it.
- C03 (description on #9181): repaired. The description now says #9181 cites the section added here by its title and adds a section of its own with the next free id.
- C04 (inherited gaps): untouched text, repeated as C04.
- N01 (clashing symbols): repaired. The Checks use `ψ` for the power series and (e) uses `r` for the weight.
- N02 (KKV locators): partly repaired. Clause (e) cites them; the References entry does not (C02 above).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.7(a) `gr_v B` graded domain, symbols multiplicative | `ℤ` 7-adic; `k[x]` with trivial∘(x↦0); zero ring | `𝔽₇[τ]`, deg τ = v(7); `k[x]/(x) = k` in degree 1; zero ring carries no valuation (v(1)=1≠0) | holds | none |
| 5.7(b) independent symbols ⇒ independent elements; trdeg bound | k(t) t-adic; x with v(x)=0; valuation of Check 2 | sym t transcendental, so is t; sym(x)=0 is algebraic, hypothesis fails; 1 ≤ 2, converse fails (sym s = c·sym 1) | holds | none |
| 5.7(c) trdeg gr = rr Γ_v + trdeg κ_v | k(t) t-adic; trivial on k(s); lex on k(s,t); Check 2 | 1=1+0; 1=0+1; 2=2+0; 1=1+0 | holds | none |
| 5.7(d) coarsening does not lower trdeg gr | lex k(s,t) → rank one; φ to the trivial group; φ injective on Γ_v | 2 ≤ 1+1; rr+trdeg κ_v ≤ 0+trdeg K (Abhyankar); filtrations equal | holds | none |
| 5.7(e) value group of the extension = ⟨Γ_u, r⟩ | u trivial, r=γ<1; r=1; r=u(c); ℚ_p, r=\|p\|^{1/2} in a larger group | γ^ℤ = ⟨1,γ⟩; Γ_u; Γ_u; ⟨\|p\|^{1/2}⟩ ⊋ \|p\|^ℤ, values u(a)r^j, r=u_r(X) | holds | none |
| 5.7(e) r = 1 is ClassicalAdicEtaleCohomology §5.3 | V={u≤1}, f=1+pT, pT² over ℤ_p | u_1: 1, \|p\|; §5.3's Gauss valuation: 1, \|p\|; value group Γ, residue κ(T) | agree | none |
| route (e), `u_r(f(X)) = u_1(f(cX))` for r=u(c) | f = a+bX | left max(u(a), u(b)u(c)); right max(u(a), u(bc)); pinned lemma gives radius `v a * r` | holds | none |
| `valueGroup_eq_sup_zpowers_of_gauss` | elaborated type; `simp [hw]`, `aesop`, `rfl` on a copy | w any valuation of `RatFunc K` agreeing with `u.gauss ↑r` on `K[X]`; r : Γ₀ˣ; none of the three tactics closes it | matches (e); not padding | none |
| Check 1 (k(t) t-adic) | v(t)<1 | gr = k[τ,τ⁻¹]; rr 1, trdeg κ 0, trdeg gr 1 | true | none |
| Check 2 (ψ transcendental) | k(s,t) ↪ k((t)), s↦ψ | Γ=ℤ, κ=k; trdeg gr 1 < 2 | true | none |
| Check 3 (lex, rank two) | coarsening by the convex subgroup | ℤ², κ=k: 2+0; ℤ, κ=k(t): 1+1 | true | none |
| Check 4 (u trivial, r=γ<1) | f = a_{j₀}X^{j₀}+… | max_{a_j≠0} γ^j = γ^{j₀}; ring k[X]_(X), Γ=γ^ℤ, κ=k; r=1 trivial | true | none |
| KKV16 Corollary 2.2 as cited in (e) | read at kkv16 lines 227–232 and 311–314 | weight δ in any ordered group ⊇ vK; (8) is min_i(vd_i + \|i\|δ); induces a valuation of K(X_1..X_m) extending v | supports (e), m=1 | C02 |

- Source locators checked against the text: 3 (kkv16 definition (8), p. 6; Corollary 2.2, p. 7; Lemma 2.1, p. 6, with the entry's preprint pagination). The seeded sample lies outside the changed and affected passages.
- Library declarations opened at the pins: 10. Tau Ceti `Valuation.gauss`, `Polynomial.gaussValuation`, `Polynomial.gaussValuation_mul`, `Polynomial.gaussValuation_comp_C_mul_X`, `Valuation.supp_gauss` (`TauCeti/RingTheory/Polynomial/Gauss/Valuation/Basic.lean`); Mathlib `Valuation.extendToLocalization` (needs `S ≤ v.supp.primeCompl`), `MonoidWithZeroHom.valueGroup` (a `Subgroup Bˣ`, the closure of the value monoid), `Valuation.map` (along a `→*₀o`), `Valuation.IsTrivialOn`, `Algebra.trdeg`. No value group of a Gauss valuation is stated in Tau Ceti at the pin.
- Cross-roadmap citations resolved: ClassicalAdicEtaleCohomology §5.3 on main; ResolutionInPositiveCharacteristicPartIII §§1.2, 3.5, 3.6 (clauses (a)–(d)) and §4.1 (clause (e)) at this head.
- Added list lines: all four true, and each names only what §5.7 needs or which roadmap uses it; none states a result, a proof, an instruction or a gap. `Valuation.supp_gauss` is as the Tau Ceti entry says (`Ideal.map C v.supp` for `r ≠ 0`, over a commutative ring).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 163 roadmaps, 883 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f4e66f83ce6e`.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings only. The README at the merge base loses no layer, section or declaration (109 insertions, 0 deletions). No hidden characters, HTML or links in the diff; no change outside the four folders the pull request names.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7 | ClassicalAdicEtaleCohomology §5.3 | yes, on main (its Gauss-extension paragraph) | yes: the radius-1 Gauss valuation of `K(T)` for any valuation ring, Gauss's lemma, value group `Γ`, residue field `κ(T)` | used for `r = 1` only |

Downstream use: ResolutionInPositiveCharacteristicPartIII 1.2(a) (trdeg gr_v K = rr Γ_v + trdeg κ_v and the Abhyankar equality), 3 clauses: gr_v K and sym → §5.7(a); the formula → §5.7(c); the log reading → that roadmap's Conventions.

Downstream use: ResolutionInPositiveCharacteristicPartIII 4.1 (the cost as the largest weight with the weighted Gauss valuation ≤ 0 on generators), 2 clauses: the valuation of `K[X]` → Tau Ceti `Valuation.gauss`, as §5.7(e) cites it; its extension and value group → §5.7(e).

Overlap check: read DefectOfValuedFields (main and the heads of #9143, #9165, #9181), RamificationOfCompleteDiscretelyValuedFields and AdicCoefficientsAndComparisonsPartII; the Gauss valuation of weight 1 is owned by ClassicalAdicEtaleCohomology §5.3, the weighted Gauss valuation of `K[X]` by Tau Ceti (`Valuation.gauss`), and the graded ring of a valuation by §5.7 here, which ResolutionInPositiveCharacteristicPartIII, PartVII and #9181's further section cite.

Source independence: changed passages only; 5 passages compared with 1 source (clause (e), its route, the docstring, Check 4 and clause (c)'s route against kkv16 definition (8), Corollary 2.2 with its proof, and Lemma 2.1), none shared: the route of (e) is not KKV16's. The largest share is temkin17, about 54 of 129 locator mentions. The arrangement was not compared: no layer was added, removed or reordered.

Research link: the roadmap's tameness theorem and separable export are the inputs of Temkin's tame distillation (Temkin 2017, Theorem 2.6.6 and §3). §5.7(e) is Kuhlmann–Kuhlmann–Vişan 2016, Corollary 2.2, and §5.7 serves the refinement steps of ResolutionInPositiveCharacteristicPartIII. This rests on the README and on temkin17 and kkv16 as read.

Scope: mainstream mathematics — valuation theory. The headline tameness theorem is Temkin, Ann. of Math. 186 (2017), read on the cached print; §5.7(e) is Kuhlmann–Kuhlmann–Vişan, J. Algebra 464 (2016), Cor. 2.2 (Crossref); (a)–(d) are the classical graded algebra of a valuation. No cited author matches the pull request's author.

## Not verifiable

- A refereed locator for clauses (a)–(d): the section cites no source for them and derives them in its route from §§5.1 and 5.3, which I checked step by step; I opened no text on the graded algebra of a valuation.
- The page numbers of the Journal of Algebra print of kkv16: the text read is the authors' preprint, whose pagination the References entry says it uses.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
