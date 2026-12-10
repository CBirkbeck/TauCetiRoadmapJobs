# Review of SmoothRepresentationsOfLocalGroups (pull request #4856 at bfdff7d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 62 changed lines since `cc01c42`. The two added sections, SR.5.4 (unitary principal series of GL_k) and SR.5.5 (mirabolic restriction of cuspidal representations of GL_n), their Checks, their source locators and the three added list lines (the Layer SR.5 dependencies, the downstream consumers, the reference [GGP09]) were checked again at this head. The previous review's finding and its two remarks on the added text are repaired, and no finding remains. There is one small correction, in untouched text and for a separate pull request, no format note, and nothing for a human to decide.

## C01 — Untouched text: SR.6.1 names the Weil group under a namespace that does not exist

In SR.6.1, after *crossed-cocycles* (README line 4676), the discretised subgroup lies "inside the pinned Weil group `TauCetiRoadmap.ClassFieldTheory.WeilGroup`". No such declaration exists: ClassFieldTheory's `Suggested.lean` on main does not declare it, and at the Tau Ceti pin the carrier is `TauCeti.ClassFieldTheory.WeilGroup`, in `TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean`. Writing the Tau Ceti name would fix it. The change does not touch or affect this sentence, so it is for a separate pull request.

## Verified sound

Previous review (at c55486b), remark by remark:

- R01 (the route of SR.5.5 took "the top derivative is a line" as given): repaired. The route now reads "so the top derivative `τ^{(n)}` is nonzero and is the highest nonzero derivative of τ. By *highest-derivative-adapter* it is irreducible; it is a representation of the trivial group GL_0(F) … so it is a line", and *highest-derivative-adapter* is in the *Needs:* line (line 4591). The filtration gives `τ|_{P_n} ≅ (Φ⁺)^{n−1}Ψ⁺(τ^{(n)})` with τ ≠ 0, hence `τ^{(n)}` ≠ 0; an irreducible representation of the trivial group has dimension 1.
- C01 (SR.5.4 *Needs:* lacked RG2.4 and *first-adjointness*): repaired (lines 4562–4563, and the dependencies sentence at line 4620).
- C02 (untouched text, the Weil group namespace): not repaired, in text the change does not affect; it is C01 above.
- N01 (two TeX subscripts outside code spans): repaired; `π_{U,ψ}` and `τ|_{P_n}` are in code spans.

| statement | instances tried | values computed (source side / roadmap side) | result | change |
|---|---|---|---|---|
| SR.5.4 dim π_U = k!, T acts by `δ_B^{1/2}·wχ` | k = 1, 2, 3 | *principal-series-jacquet*: pieces wχ, w ∈ S_k; π_U = `δ_B^{1/2}` ⊗ r_B π; dimensions 1, 2, 6 | holds | none |
| SR.5.4 at diag(ϖ,1), k = 2 | χ = (χ₁, χ₂) unitary | `δ_B^{1/2}` = q^{−1/2}; eigenvalues q^{−1/2}χ₁(ϖ), q^{−1/2}χ₂(ϖ) | holds | none |
| SR.5.4 splitting only for distinct χ_i | χ = (1, 1, ε), ε ≠ 1 | 6 Weyl conjugates take 3 values, each twice: not regular, the splitting clause does not apply | holds | none |
| SR.5.4 irreducible, generic | χ_j = νχ_i, both unitary | abs. value of χ_jχ_i⁻¹(ϖ) is 1, of ν(ϖ) is q⁻¹: never linked; characteristic-0 converse of *modular-generic-segments* | holds | none |
| SR.5.4 tempered | exponents of r_B π | all wχ unitary, absolute value 1 ≤ 1 on the negative cone; *casselman-criterion* with ≤ | holds | none |
| SR.5.4 invariant inner product over K | K' = gGL_k(O)g⁻¹, g = b₀k₀ | B·K' = B·K·b₀⁻¹ = G; f₁·conj(f₂) transforms by δ_B, K-integral is the invariant functional (RG2.4 Iwasawa integration) | holds | none |
| SR.5.4 Whittaker line | k characters | EH Prop. 3.1.6 (EH line 727): top derivative of the induction is ⊗ of top derivatives, 1·…·1 = 1 | holds | none |
| SR.5.4 Check 1 | k = 1 | U = 1, δ_B = 1, π_U = π = χ₁, 1! = 1 | holds | none |
| SR.5.4 Check 2 | k = 2, χ₁ = χ₂ | Hom_G(π, i_Bχ) = End_G(π) = ℂ (dim 1) = Hom_T(r_Bπ, χ) by *first-adjointness*; χ ⊕ χ would give 2 | holds | none |
| SR.5.4 Check 3 | χ = ν^{1/2} ⊗ ν^{−1/2} | χ₁χ₂⁻¹ = ν: linked; i_Bχ has the trivial character and Steinberg as constituents | holds | none |
| SR.5.5 statement | n = 1, 2; Steinberg of GL_2 | n = 1: both sides ℂ. Steinberg: Kirillov model exceeds C_c^∞(F^×) by dimension 1, so cuspidality is needed | holds | none |
| SR.5.5 route | τ cuspidal, d = dim τ^{(n)} | τ^{(r)} = 0 for 0 < r < n (parabolic of type (n−r, r) proper); d ≥ 1 by the filtration; d = 1 by irreducibility over the trivial group | holds | none |
| SR.5.5 normalised against unnormalised top derivative | order n | the two differ by a character of GL_0(F) = 1, so they are equal as vector spaces | holds | none |
| SR.5.5 Check 2 | g = (a,x;0,1), h = diag(t,1) | hg = (1,tx;0,1)·diag(ta,1), so (gφ)(t) = ψ(tx)φ(ta); same formula as Tau Ceti's `Representation.kirillovAction` | holds | none |
| SR.5.5 Check 3 | irreducible i_Bχ of GL_2 | first derivative = π_N of dimension 2 = codimension of C_c^∞(F^×) in the Kirillov model | holds | none |
| Dependencies sentence (line 4620) | RG2.4 on main | ReductiveGroupsPartII RG2.4.4 states *iwasawa-decomposition* and *iwasawa-integration-and-unimodularity* | true | none |
| Consumers sentence (line 4972) | GanGrossPrasadUnitaryGroups at this head | §2.4 *Needs:* (line 332) cites §SR.5.5; §3.10 *Needs:* (line 760) cites §SR.5.4 | true | none |
| Reference [GGP09] (line 5476) | arXiv 0909.2999v1 | printed p. 63 carries the Gelfand–Kazhdan restriction (GGP09 line 2217); page markers equal printed pages | true | none |
| Sample: *schwartz-submodule* (cited by SR.5.5) | EH §3.1, p. 14 | EH lines 701–704: injectivity of `(Φ⁺)^{n−1}Ψ⁺(V^{(n)}) → V`, image J(V), directly before Lemma 3.1.5 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SR.5.4 | ReductiveGroupsPartII RG2.4 | yes (main, RG2.4.4) | yes | Iwasawa decomposition at a special point and the integration formula |
| SR.5.4 | this roadmap *principal-series-jacquet*, *modular-generic-segments*, *casselman-criterion* | yes (lines 1791, 3859, 2499) | yes | filtration and regular splitting; characteristic-0 converse; tempered with ≤ |
| SR.5.4 | this roadmap *mirabolic-derivatives*, *whittaker-functionals*, *twisted-coinvariants*, *first-adjointness* | yes (lines 3353, 1867, 3317, 1744) | yes | top derivative, carriers, normalised adjunction with `q^{±1/2}` in ℂ |
| SR.5.5 | this roadmap *mirabolic-derivatives*, *derivative-exactness*, *schwartz-submodule* | yes (lines 3353, 3402, 3416) | yes | ℂ is a Noetherian W(k)-algebra; exact sequence, J(V) |
| SR.5.5 | this roadmap *highest-derivative-adapter* | yes (line 4527) | yes | highest nonzero derivative of an irreducible complex representation is irreducible |
| SR.5.5 | this roadmap *cuspidal-representations*, *twisted-coinvariants* | yes (lines 1966, 3317) | yes | vanishing of proper Jacquet modules, carrier |

- Downstream use: GanGrossPrasadUnitaryGroups §2.4 with SR.5.5, 4 clauses: τ irreducible cuspidal of GL_k → *cuspidal-representations*; the last-row mirabolic → *mirabolic-derivatives*; nondegenerate ψ → *whittaker-functionals*; `τ|_{P_n}` ≅ `c-Ind ψ` → SR.5.5. §3.10 with SR.5.4, 3 clauses: unitary χ with distinct entries → SR.5.4; U-coinvariants a sum of k! characters → SR.5.4; Whittaker line → SR.5.4.
- Source locators read at the text: 4 (EH §3.1 p. 14 before Lemma 3.1.5; EH Prop. 3.1.6, p. 15, line 727; EH Thm 3.1.7, p. 15, line 742, which agrees with the cuspidal case; GGP09 §15, p. 63, line 2217). [BZ77] Corollary 2.13(c), p. 449, was read by the previous review and its citing sentence is unchanged. Every locator of the added sections was already in a README: BZ77 and EH in this one, GGP §15, pp. 62–63 in the consumer's on main.
- Of the 15 seeded targets one, *schwartz-submodule*, is cited by the change and was checked; the other 14 lie in untouched text the change does not affect.
- Library declarations opened at the pins: `TauCeti.ClassFieldTheory.WeilGroup` (`TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean`); `Representation.kirillovAction` and `Representation.compactKirillovFunctions` (`TauCeti/RepresentationTheory/Mirabolic/KirillovFunctions.lean`), function spaces over ℚ_p only, with no statement of SR.5.5. No principal-series or cuspidal-restriction statement at either pin.
- Cross-roadmap citations resolved: 5 (ReductiveGroupsPartII RG2.4 on main; GanGrossPrasadUnitaryGroups §§2.4 and 3.10 and its two consume paragraphs, lines 1508 and 1512, at this head).
- Dependency check: `depcheck: 31 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 12 `sorry` warnings, no error. The three dropped section binders are `[TopologicalSpace _]` on algebraic definitions that do not use the topology.
- Record: no heading, layer or Lean declaration removed; SR.5.4 and SR.5.5 are `###` units after SR.5.3 and before the layer's Examples; SR.5.1–SR.5.3 keep their ids. The description's sentence on this folder (local-jacquet-filtration and local-mirabolic become §§SR.5.4 and SR.5.5) and its table row agree with the head.

Overlap check: read LocalFactorsOfTwistsAndTypes (#3027), SmoothRepresentationsOfLocalGroupsPartII (main), ModpRepresentationsOfGL2OverLocalFields (main), AutomorphicLFunctionsAndLocalFactors (main), GL2AutomorphicRepresentationsAndTransfer (main). The open revision #3027 of this README adds SR.5.2a with *unitary-product-irreducibility*, which contains the irreducibility clause of SR.5.4; both are this roadmap's and the two heads do not conflict in this folder. GL2AutomorphicRepresentationsAndTransfer R16.2.8 states the GL_2 Kirillov comparison for supercuspidals with the central character; it consumes this roadmap, and SR.5.5 owns the GL_n statement. Nothing else shared.

Source independence: changed passages only; 6 passages (SR.5.4 statement and Checks, SR.5.5 statement, route and Checks, the two list sentences) compared with 3 sources (BZ77, EH, GGP09), none shared beyond formulas; largest share Ber92, 42 of about 320 bracketed citations; no layer added, removed or reordered, so contents not compared.

Research link: SR.5.5 is the Gelfand–Kazhdan restriction theorem that Gan, Gross and Prasad (2009, §15) use for Bessel models; the layer rests on Emerton and Helm (2011) on Whittaker models and derivatives of GL_n in families. Rests on the README's Summary and References and on GGP09 p. 63.

## Not verifiable

- none

## Source issues

- **Misprint** in GGP09 at the proof of Theorem 15.1, p. 63: the source writes the restricted induced representation with π₀ as the second factor; it should be π_W, as in the line above it; affects nothing.

## For the human reviewers

- none
