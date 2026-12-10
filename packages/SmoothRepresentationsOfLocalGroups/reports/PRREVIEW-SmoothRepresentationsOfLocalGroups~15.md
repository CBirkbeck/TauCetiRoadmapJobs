# Review of SmoothRepresentationsOfLocalGroups (pull request #4856 at c55486b)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 55 changed lines since `cc01c42`. The two added sections, SR.5.4 (unitary principal series of GL_k) and SR.5.5 (mirabolic restriction of cuspidal representations of GL_n), were checked clause by clause, together with their Checks, their three source locators and the two lines added to the consumer and reference lists. All of it is correct. One finding: the route of SR.5.5 takes the dimension-one statement for the top derivative of a cuspidal representation as given. That is the Gelfand–Kazhdan uniqueness step, and nothing in its *Needs:* line supplies it. There are two small corrections (one in untouched text) and one format note, and nothing is left for a human to decide.

## R01 (P2) — The route of SR.5.5 asserts that the top derivative of a cuspidal τ is a line, and no section it cites gives this

The proof plan of SR.5.5 cannot be followed as written. The step it presents as routine is the deep part of the theorem. In SR.5.5 (README line 4583) the route says that the derivatives `τ^{(r)}`, 0 < r < n, vanish for cuspidal τ, "and the top derivative `τ^{(n)}` is a line", and then reads off `τ|_{P_n} ≅ J(τ)`. The vanishing of the intermediate derivatives and the filtration of *derivative-exactness* only give `τ|_{P_n} ≅ (Φ⁺)^{n−1}Ψ⁺(τ^{(n)})`, which is d copies of `c-Ind_{U_n}^{P_n} ψ` with d = dim τ^{(n)} ≥ 1. That d = 1 is uniqueness of Whittaker functionals for τ. None of the cited units states it:
- *mirabolic-derivatives*, *derivative-exactness*, *schwartz-submodule* and *twisted-coinvariants* construct the functors, the filtration and J(V). For J(V), *schwartz-submodule* gives `End_{P_n}(J(V)) ≅ End(V^{(n)})`, which does not bound the dimension.
- The README's only uniqueness statement, *whittaker-functionals*, is for GL_2.
- The GL_n uniqueness theorem is AutomorphicLFunctionsAndLocalFactors AL.3.1.1. That roadmap consumes this one, so it cannot be cited here.

The step is supplied by an earlier target of this roadmap, *highest-derivative-adapter* (SR.5.3, line 4527). It proves that the highest nonzero derivative of an irreducible representation is irreducible and is obtained by endpoint shortening. For τ = Z([0,0]_τ) (*segment-representations*), shortening deletes the one-term segment, so the highest derivative has order n and is the rank-zero line. EH Theorem 3.1.7, p. 15, states the same for cuspidal τ (EH line 742), but no README cites that locator yet.

The smallest repair is to justify the clause and extend the *Needs:* line. For example: "and the top derivative `τ^{(n)}` is a line by *highest-derivative-adapter*, since shortening the one-term multisegment of τ leaves the empty one". Then add *highest-derivative-adapter* and *segment-representations* to the *Needs:* line of SR.5.5 (line 4586).

## C01 — The *Needs:* line of SR.5.4 omits two inputs that its statement and its second Check use

The unitarity clause specifies the inner product `∫_K f₁(k) conj(f₂(k)) dk`. This product is G-invariant on `i_B χ` because G = BK for every maximal compact K of GL_k(F): the Iwasawa decomposition for GL_k(O), transported to a conjugate `b₀GL_k(O)b₀⁻¹` with b₀ ∈ B. That decomposition is ReductiveGroupsPartII RG2.4, which the *Needs:* line (line 4561) and the Layer SR.5 dependencies do not name. The second Check (line 4568) also uses *first-adjointness*, which is not listed. The fix would be to add ReductiveGroupsPartII RG2.4 and *first-adjointness* to that line, and RG2.4 to the Layer SR.5 dependencies.

## C02 — Untouched text: SR.6.1 names the Weil group under a namespace that does not exist

In SR.6.1, after *crossed-cocycles* (README line 4671), the discretised subgroup lies "inside the pinned Weil group `TauCetiRoadmap.ClassFieldTheory.WeilGroup`". No such declaration exists. ClassFieldTheory's `Suggested.lean` on main does not declare it, and at the Tau Ceti pin the carrier is `TauCeti.ClassFieldTheory.WeilGroup`, in `TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean`. Writing the Tau Ceti name would fix it. This is untouched text that the change does not affect, so it is for a separate pull request.

## N01 — Two subscripts in the added text are TeX outside code spans

`π_{U,ψ}` in SR.5.4 (line 4555) and `τ|_{P_n}` in SR.5.5 (line 4579) stand outside code spans. Put them in code spans, as the neighbouring formulas are, or write them in Unicode.

## Verified sound

| statement | instances tried | values computed (source side / roadmap side) | result | change |
|---|---|---|---|---|
| SR.5.4 dim π_U = k!, T acts by `δ_B^{1/2}·wχ` | k = 1, 2, 3 | BZ77 Cor. 2.13(c): pieces wχ, w ∈ W(T,T) = S_k; π_U = `δ_B^{1/2}`⊗r_B π; dims 1, 2, 6 | holds | none |
| SR.5.4 at diag(ϖ,1), k = 2 | χ = (χ₁, χ₂) unitary | `δ_B^{1/2}` = q^{−1/2}; π_U characters q^{−1/2}χ₁(ϖ), q^{−1/2}χ₂(ϖ) at diag(ϖ,1) | holds | none |
| SR.5.4 semisimple iff χ_i distinct | χ = (1, 1, ε), ε ≠ 1 | 6 Weyl conjugates take 3 values twice: not regular, so the splitting of *principal-series-jacquet* is unavailable, as the hypothesis requires | holds | none |
| SR.5.4 irreducible and generic via unlinked one-term segments | χ_j = νχ_i with χ_i, χ_j unitary | χ_jχ_i⁻¹(ϖ) has absolute value 1, ν(ϖ) has q⁻¹; never linked; *modular-generic-segments* converse in characteristic 0 | holds | none |
| SR.5.4 unitarity, inner product over K | K' = gGL_k(O)g⁻¹ | g = b₀k₀ gives B·K' = BKb₀⁻¹ = G, so the K'-integral is G-invariant | holds | C01 (Needs) |
| SR.5.4 Whittaker line | product of k characters | EH Prop. 3.1.6 (EH line 727): top derivative of the induction is ⊗ of the factors' top derivatives, so dim 1 | holds | none |
| SR.5.4 Check 1 (k = 1) | GL_1 | U = 1, δ = 1, π_U = π_{U,ψ} = χ₁, dim 1 = 1! | holds | none |
| SR.5.4 Check 2 (χ₁ = χ₂) | GL_2 | Hom_G(π, i_Bχ) = End_G(π) = ℂ, so Hom_T(r_Bπ, χ) is 1-dim; χ⊕χ gives 2 | holds | C01 (first adjointness) |
| SR.5.4 Check 3 | χ = ν^{1/2}⊗ν^{−1/2} | = `δ_B^{1/2}`; i_B χ = Ind(δ_B): Steinberg sub, trivial quotient; agrees with *principal-series-constituents* Check | holds | none |
| SR.5.5 statement | n = 1, 2; St of GL_2 | n = 1: c-Ind = ℂ. St: Kirillov quotient 1-dim, cuspidality needed. GGP09 line 2217: R is the last-row mirabolic | holds | none |
| SR.5.5 route, "top derivative is a line" | τ cuspidal, d = dim τ^{(n)} | cited units give τ\|P ≅ (c-Ind ψ)^{⊕d}, d ≥ 1 only; d = 1 needs uniqueness (*highest-derivative-adapter*, EH Thm 3.1.7) | gap | R01 |
| SR.5.5 Check 2 (Kirillov) | g = (a,x;0,1), h = diag(t,1) | hg = (1,tx;0,1)·diag(ta,1), so φ ↦ ψ(tx)φ(ta) | holds | none |
| SR.5.5 Check 3 | irreducible i_Bχ of GL_2 | D¹ = π_N has dim 2 = codim of C_c^∞(F^×) in the Kirillov model | holds | none |
| Consumers line (line 4967) | GanGrossPrasadUnitaryGroups §§2.4, 3.10 | §2.4 *Needs:* line 332 cites SR.5.5; §3.10 *Needs:* line 760 cites SR.5.4 | true | none |
| [GGP09] reference (line 5471) | title, version | arXiv 0909.2999v1 title page matches; printed pp. 62–63 = file pages 62–63 | true | none |
| Sample: *essentially-aig* | EH Lemma 3.2.3, p. 18 | EH line 905: End_G(V) = K for essentially AIG V; the route through Lemma 3.2.2(3) matches | holds | none |
| Sample: *segment-representations* | EH §4.3, p. 30 | EH lines 1487–1511: St_Δ, π(S), Q(S) = unique quotient, "precedes" as in the README | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SR.5.4 | this roadmap *principal-series-jacquet* | yes (line 1791) | yes | filtration and regular splitting, quasi-split G |
| SR.5.4 | this roadmap *modular-generic-segments* | yes (line 3859) | yes | characteristic-0 converse: unlinked products irreducible and generic |
| SR.5.4 | this roadmap *casselman-criterion* | yes (line 2499) | yes | tempered by ≤ on exponents |
| SR.5.4 | this roadmap *mirabolic-derivatives* | yes (line 3353) | yes | EH Prop. 3.1.6 Check, D^n = Whittaker coinvariants |
| SR.5.4 | this roadmap *whittaker-functionals*, *twisted-coinvariants* | yes | yes | carriers |
| SR.5.5 | this roadmap *mirabolic-derivatives*, *derivative-exactness*, *schwartz-submodule* | yes | partly | functors, filtration, J(V); not dim τ^{(n)} = 1 (R01) |
| SR.5.5 | this roadmap *cuspidal-representations*, *twisted-coinvariants* | yes | yes | Jacquet vanishing, carrier |

- Downstream use: GanGrossPrasadUnitaryGroups §2.4 uses SR.5.5. It has 4 clauses: τ irreducible cuspidal of GL_k(E) → *cuspidal-representations*; the last-row mirabolic → *mirabolic-derivatives*; nondegenerate ψ → *whittaker-functionals*; τ\|P ≅ c-Ind ψ → SR.5.5, which needs R01's citation for the multiplicity.
- Source locators read at the text: 4 for the change (BZ77 Cor. 2.13(c), p. 449, line 342; EH Prop. 3.1.6, p. 15, line 727; GGP09 Thm 15.1 hypotheses, p. 61, line 2152; GGP09 the quoted Gelfand–Kazhdan result, p. 63, line 2217). Also EH Thm 3.1.7 (line 742) and 2 sampled targets (EH lines 905 and 1484).
- The other 13 seeded targets lie in untouched text that the change does not affect, so a review of the change leaves them alone. None is cited by SR.5.4 or SR.5.5.
- Library declarations opened at the pins: `TauCeti.ClassFieldTheory.WeilGroup` (`TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean`). Searching pinned Mathlib and Tau Ceti for mirabolic, Kirillov, principal series and Whittaker finds no statement of SR.5.4 or SR.5.5.
- Cross-roadmap citations resolved: 6. These are GanGrossPrasadUnitaryGroups §§2.4 and 3.10 and its two consume lines (1508, 1512), AutomorphicLFunctionsAndLocalFactors AL.3.1.1, and LocalFactorsOfTwistsAndTypes §1.1. The sources the change gives were already in a README: BZ77 and EH in this one, `ggp §15, pp. 62–63` in the consumer's contract on main.
- Dependency check: `depcheck: 33 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 12 `sorry` warnings, no errors. Three section binders reported as dropped are `[TopologicalSpace _]` on `Points`, `AbsolutelyIrreducible` and `IsGeneric`, algebraic definitions that do not use the topology, so this is no defect.
- Placement: SR.5.4 and SR.5.5 are `###` units after SR.5.3, before the layer's Examples. No existing unit is renumbered, and no Lean declaration was added or removed.
- Overlap check: read LocalFactorsOfTwistsAndTypes (main and #3027), SmoothRepresentationsOfLocalGroupsPartII (main, #4628, #4629), AutomorphicLFunctionsAndLocalFactors (#3027), FiniteReductiveGroups (#3027) and ModpRepresentationsOfGL2OverLocalFields (main). Shared objects:
  - Irreducibility and temperedness of unitary principal series of GL_k. LocalFactorsOfTwistsAndTypes §1.1 states them for every product of unitary square-integrable representations. That roadmap consumes this one, so SR.5.4, the earlier roadmap's case of its own *modular-generic-segments*, is no second owner.
  - The open revision #3027 of this README adds SR.5.2a. Its *unitary-product-irreducibility* contains SR.5.4's irreducibility clause; the two heads do not conflict in this folder.
  - Uniqueness of Whittaker functionals for GL_n is owned by AutomorphicLFunctionsAndLocalFactors AL.3.1.1, which consumes this roadmap (R01's repair cites this roadmap's own target).
  - FiniteReductiveGroups §2.4 concerns GL_n over finite fields: nothing shared.
- Source independence: changed passages only. Five passages (SR.5.4 statement and Checks, SR.5.5 statement, route and Checks, the consumers sentence) were compared with 3 sources (BZ77, EH, GGP09), and none shares any wording beyond formulas. The largest share is Ber92, 42 of about 320 bracketed source citations. The diff adds, removes or reorders no layer, so contents were not compared.
- Research link: SR.5.5 is the Gelfand–Kazhdan restriction theorem that Gan, Gross and Prasad (2009, §15, Theorem 15.1) use to reduce multiplicity one for Bessel models. Its layer rests on Emerton and Helm (2011) and Helm (2012, 2016) on Whittaker models and the integral Bernstein centre of GL_n. This rests on the README Summary and References and on GGP09 p. 63.

## Not verifiable

- none: every locator the changed text uses was read in a legal copy (Numdam, arXiv).

## Source issues

- **Misprint** in GGP09 at the proof of Theorem 15.1, p. 63: the source writes the restricted representation in the induction-in-stages step with π₀ as the second factor; it should be π_W, as in the Mackey filtration on p. 61 and the line above it; affects nothing.

## For the human reviewers

- none
