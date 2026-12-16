# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4856 at 86a2d65)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 119 lines changed since `05a3627`: needs changes, with one finding. The change removes the three declared supplier gaps by stating their content in this roadmap (§§9.7, 10.4, 11.10, 11.11); §§9.7, 11.10 and 11.11 agree with their sources and suppliers, but §10.4 now says it proves base change for unitary groups of central division algebras itself, while its route rests on inputs that no cited section provides and no cited source proves the statement. Four small corrections and two format notes do not block; nothing is left for a human to decide beyond the final approval.

## R01 (P2) — §10.4 now owns base change for unitary groups of central division algebras, but the inputs of its route have no provider and no cited source proves the statement

An implementer of §10.4 cannot tell what the first step of its route may use. On `main` that step was a contract on a supplier; at this head the section says "This section proves the base change for `B` a division algebra, the assembly at every rank `n` and unramifiedness at all good places itself" (line 437). The route for that step is one sentence: base change "through the point-counting formula for the proper `S_K`, its stabilization against the twisted trace formula of `Res_{𝒦/ℚ} G_𝒦`, and purity to rule out cancellation", and for a division algebra "the transfer to `GL_n(𝔸_F)` also needs the global Jacquet–Langlands correspondence". The *Needs:* line (line 439) lists AutomorphicGaloisRepresentationsPartII AG2.3 and AG2.5, EndoscopicTransferAndUnitaryTraceComparison §§6.8 and 6.9, and §§8.1 and 8.4 of this roadmap: none of the four inputs named in the route. The statement's locators do not cover the case either, as the README itself says: [CS17] §5.6 (p. 749, CS17 lines 4091–4093) refers to Shin's appendix, and [Shin-BCU] Theorem 1.1 is for a hermitian form on an `n`-dimensional `F`-space, that is B = F (Shin-BCU lines 13–16).

What I checked for providers. EndoscopicTransferAndUnitaryTraceComparison §6.18 (stabilization of the elliptic terms) and §§6.19–6.22 (the twisted trace formula and its two sides) exist and are not cited here. Its §6.23 and §6.27 state the division-algebra comparison and the passage to `GL_n` only for the datum of Harris–Taylor type (signature `(1, n−1)` at one place, `[F⁺:ℚ]` even, `D` split away from one pair of places), which §10.4 rightly calls a special case; its §6.25 needs `G(𝔸_f) ≅ G_n(𝔸_f)`; its §10.13 states the Frobenius–Hecke point count only for that same auxiliary datum; its §§4.7a and 4.8 are the local Jacquet–Langlands correspondence. I found no roadmap on `main` that states the global Jacquet–Langlands correspondence between `B^×` and `GL_n` over `F` for general `n` (GL2AutomorphicRepresentationsAndTransfer has rank two), and none that states the point-counting formula for the Shimura variety of a general Case 1 datum.

The smallest change: give each of the four inputs a provider in the route and in the *Needs:* line. Cite the sections that exist (the stabilization and the twisted trace formula of EndoscopicTransferAndUnitaryTraceComparison, a section for the purity of the cohomology of the smooth proper `S_K`), and state the two that nobody owns, the global Jacquet–Langlands transfer for `B^×` and the Frobenius–Hecke trace formula for `S_K` of a Case 1 datum of arbitrary signature, as targets with their hypotheses and a source, in this roadmap or as new sections at the end of the supplier's layer in this pull request. A source that proves the division-algebra case should replace "for B = F" as the locator of the first bullet.

## C01 — Another open pull request adds sections with the same numbers and the same subjects, and the description does not say so

Pull request #4629 at its head also adds, to this README, §9.7 «Local–global compatibility for the labelled discrete parameters», §11.10 «Shin's stable trace identity for a unitary group times an auxiliary torus» and §11.11 «Galois representations of the `θ`-stable parameters of the unitary groups `Res_{F⁺/ℚ}U(V)`», and a §10.7 for the division-algebra base change that this head puts in §10.4. The description says of #4629 only that it "conflicts with this one in three of them" and that "The second to merge is rebased on the other". A rebase that renumbers would leave two statements of each of the three results in one roadmap.

A sentence that would be right: "#4629 also states these three results in this README, under the same numbers §§9.7, 11.10 and 11.11 and a §10.7; the second to merge keeps the first's sections and drops its own."

## C02 — The description still does not say that `Suggested.lean` loses its two definitions

The description says: "§8.8 names the Tau Ceti declarations that prove its two theorems, and `Suggested.lean` no longer restates them." Against `main` the file loses four declarations: the two theorems and the predicates `IsStrongGenericAt` and `IsCompletelySplitStrongGenericPrime` they were stated on. Adding "and drops its two predicates, for which the README uses Tau Ceti's `MonoidHom.IsStronglyGenericPrime` and `MonoidHom.IsCompletelySplitStronglyGenericPrime`; the file declares nothing" would tell a reader where they went. The sentence that follows it ("§§9.7, 10.4, 11.10 and 11.11 settle three of its gaps … it declares no supplier gap") agrees with this head.

## C03 — The *Needs:* line of §11.11 omits two sections its statement and route use

The statement of §11.11 takes `Π^n⃗` "as in §9.3(1)" and its route "assembles them with the `ϖ`-twists as §9.7 does" (lines 636–638), but the *Needs:* line (line 640) lists neither §9.3 nor §9.7. The cuspidal representations "in terms of which `Π` is built" come from the classification of the discrete spectrum that §9.3 cites (EndoscopicTransferAndUnitaryTraceComparison §5.1), so without §9.3 that step has no provider on the line. Add §§9.3 and 9.7 to it.

## C04 — §§11.10 and 11.11 use endoscopic data and `ζ̃_n⃗` without similitude factor, which the cited sections define only with it

§11.11 puts `Π = ζ̃_{n⃗,*}(Π^n⃗)` "with `ζ̃_n⃗` normalized by `ϖ`" and cites EndoscopicTransferAndUnitaryTraceComparison §§1.8 and 6.6. Those sections define the groups `G_n⃗`, their endoscopic data and `ζ̃` for `F = F⁺F₀` with `F₀` imaginary quadratic, with the similitude coordinate, and with `ϖ` a character of `F₀` (§1.8 opens "Let `F = F^+F₀` be a CM field with `F^+` totally real and `F₀` imaginary quadratic"). Here `F` contains no imaginary quadratic field and `ϖ` is a character of `F`. The reader can guess the definition from [CS17] p. 745 (the block embedding with `ϖ^{ε(N−n_i)}` on the `i`-th block), but nothing states it. One sentence in §11.10 that defines the representatives and `ζ̃_n⃗` in this setting would do, for instance that `ζ̃_{n⃗,*}(Π₁ ⊗ Π₂)` is the normalized induction of `Π₁·(ϖ∘det)^{ε(N−n₁)} ⊗ Π₂·(ϖ∘det)^{ε(N−n₂)}`.

## N01 — Locators still give line numbers of a text extraction

72 locators carry line numbers that a reader of the published papers cannot resolve ("CS17 lines 3950–3977" in §9.4, "LTXZZ lines 10598–10602" in §11.9, "CS17 lines 4091–4093" in §10.4). The new §§9.7, 11.10 and 11.11 have none. Each has its theorem, remark or printed page beside it, so the line numbers can be dropped.

## N02 — The same supplier layer is cited in two forms

The *Needs:* line of §11.4 writes "AlgebraicModularFormsAndSerreWeights Layer 5, §5.10"; its route, the Layer 11 dependencies and the supplier contract write "R15.5, §5.10".

## Previous findings

The previous report (at `05a3627`) had no finding; its remarks at this head:

- C01 — repaired, with a new problem: no `gap:` token and no "must provide" contract remains; §§9.7, 11.10, 11.11 and 10.4 state the three contracts here. The repair of the division-algebra contract leaves §10.4's route without providers (R01).
- C02 — not repaired: the description still reads "`Suggested.lean` no longer restates them" and does not mention the two definitions; written again as C02.
- N01 — not repaired: 72 line-number locators remain; the removed contracts took some with them; written again as N01.
- N02 — not repaired: line 534 "Layer 5, §5.10", lines 532, 662 and 825 "R15.5, §5.10"; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §9.7, `WD(r_{Π^{S′},ℓ}|_w)^{F-ss} ≅ ι_ℓ⁻¹rec(Π⁰_w|det|^{(1−n)/2})` | twist bookkeeping; `n = 2`, `Π⁰_w` trivial, `q = 7`; wrong model: generic member | `Π⁰_i = Π_i|det|^{(1−n)/2}ϖ^ε`, so `r_i ⊗ ε_i ↔ rec(Π⁰_i)`; trivial: Frobenius `1, 7`, `N = 0` both sides; Steinberg would give `N ≠ 0` | sound; agrees with §9.4's Check `(X−7)(X−1)` and CS17 Remark 5.5.6, Theorem 5.5.4 |
| §10.4, base change and `r_{π,ℓ}` for a division algebra `B` | `n = 1`; `B = F`; Harris–Taylor datum; general Case 1 | `n = 1`: `B = F`, torus, Shin-BCU applies. `B = F`: Shin-BCU Theorem 1.1. Harris–Taylor: supplier §§6.23, 6.27. General: no source, four route inputs uncited | R01 |
| §10.4, "each `G^{(a)}` is the similitude group of a Case 1 datum with the same `B` and signatures" | `a` trivial; `n` even | `a ∈ ker¹` twists the hermitian form only, locally trivially at every place including `∞`, so `B`, `V ≅ B` and signatures unchanged; `n` even: `ker¹ = 1` | sound |
| §11.10(1), trace on the torus-invariant part `= Σ_H ι(G, H) ST^H_e(φ^H)` | factor `|ker¹(ℚ, G)|`; `ϖ` exists; `[F⁺:ℚ]` | supplier §8.21 has `|ker¹(ℚ,G)|`; here `G = Res U(V)`, hermitian Hasse principle gives 1; LTXZZ p. 367 prints no factor. `ϖ`: supplier §6.30(a), `R ⊂ Σ⁺_bad ⊂ Σ⁺`. `F⁺ ≠ ℚ` gives `≥ 2` | sound; as LTXZZ p. 367 |
| §11.10(2), association at the primes of `Σ` | "some" against "sufficiently small" subgroup | LTXZZ p. 367: some open compact `K_Σ`; Shin-BCU p. 4 claim: `K_S` sufficiently small. README: "sufficiently small" | sound; README follows Shin-BCU |
| §11.11, `r_{Π,ℓ}` with Frobenius polynomial `∏(X − q_v^{(N−1)/2}x_j)` | `N = 1`; `N = 2`, `n⃗ = (1,1)`; conjugate self-duality of `ϖ` | `N = 1`: `X − x`. `(1,1)`: `χ_iϖ|·|^{−1/2}` has exponents `((δ−1)/2, (−δ−1)/2)`, integers for `δ` odd; Frobenius `q^{1/2}x_j`. `ϖϖ^c = η∘N = 1` | sound |
| Description, sentence on this folder | declarations removed against `main`; gaps at head | description: two theorems; diff: two theorems, two definitions. "declares no supplier gap": 0 `gap:` tokens at head | C02 |

The rows for statements the change does not touch stand as in the previous review, of `05a3627`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.6 | EndoscopicTransferAndUnitaryTraceComparison §§10.20, 10.21, 10.26, 10.30 | yes | yes: §10.20 rank-one reciprocity and the constituent sum for normalized induction; §10.21 `σ_ss` of a supercuspidal of `GL_m` is irreducible of dimension `m`; §§10.26, 10.30 as for §9.7 | |
| §9.6 | SmoothRepresentationsOfLocalGroups SR.3.1 «Cuspidal support», SR.5.2 «Modular generic segments» | yes | yes: every irreducible is a subquotient of the induction of a cuspidal datum, unique up to conjugacy; a product of pairwise unlinked generic segments is irreducible and generic, characteristic zero included | |
| §9.7 | AutomorphicGaloisRepresentationsPartII AG2.3 «The Caraiani–Scholze discrete normalization» | yes, §AG2.3.14 | yes: `r_{Π^S,ℓ} = ⊕ r_i ⊗ ε_i`, and it leaves the Remark 5.5.6 comparison apart | |
| §9.7 | EndoscopicTransferAndUnitaryTraceComparison §§10.26, 10.30 | yes | yes: parameter of `L(δ₁,…,δ_t)` is the sum over its blocks; equals the classical correspondence | |
| §10.4 | AutomorphicGaloisRepresentationsPartII AG2.3 «Arbitrary regular conjugate-self-dual existence», AG2.5 | yes, §§AG2.3.1, AG2.5.3 | yes, for the second step | the first step has no citation: R01 |
| §10.4 | EndoscopicTransferAndUnitaryTraceComparison §§6.8, 6.9 | yes | yes: unramified transfer identities; base change at places split in `F₀` | unchanged citation |
| §11.5 | AutomorphicGaloisRepresentationsPartII AG2.3 «The Caraiani–Scholze discrete normalization», AG2.7 «Residual representation of `π`» | yes, §§AG2.3.14, AG2.7.2 | yes: `r_{Π^S,ℓ}` of rank `N`, unramified off `S ∪ {ℓ}`, with the Hecke polynomial at split `v`; its semisimplified reduction has the reduced polynomials | in the setting with `𝒦` and the similitude factor, which is §11.5's own |
| §11.5 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: Brauer–Nesbitt for semisimple representations; Chebotarev densities for a continuous representation unramified outside a finite set | |
| §11.5 | IntegralHeckeAndGaloisDeterminants §1.2 | yes | yes: a semisimple representation over an algebraically closed field is recovered from its determinant, that is from its characteristic polynomials | |
| §11.5 | EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.30 | yes (§6.30 added by this pull request) | yes: §6.3 the character `ϖ` and `Ram_ℚ(ϖ)`; §6.30(c) a `ϖ` of any odd weight with `Ram_ℚ(ϖ) = S₀`, hence unramified above a given `q ∉ S` | |
| §11.6 | IgusaVarietiesAndTorsionConcentration §§4.5, 5.5 | yes | yes: concentration in degree `d_b` at a class of minimal `d_b`; a lift of a decomposed generic reduction is a sum of characters with non-cyclotomic ratios | |
| §11.6 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes, as for §11.5 | |
| §11.6 | BunGAndNewtonStrata §§1.25, 1.26 | yes | yes: `B(G, {μ})` has a unique maximum; the μ-ordinary class is unique and exists for quasi-split `G` | |
| §11.9 | IgusaVarietiesAndTorsionConcentration §§1.3–1.8, 3.14, 3.17, 4.4, 4.5, 5.1, 5.5, 7.2 | yes, all thirteen headings | yes: §§3.17, 4.5 for compact PEL data of type (A) with hyperspecial level, §4.4 for compact Hodge type, §7.2 the predicate and its `K` | §5.1 writes the rank as `2n`; only its statement that `𝔪 ↦ 𝔪^∨` preserves `α_i ≠ q_vα_j` is used |
| §11.9 | EndoscopicTransferAndUnitaryTraceComparison §§6.30, 13.1 | yes | yes: §13.1 standard definite and one-place-indefinite hermitian spaces over a CM extension; §6.30(a) as for §11.10 | |
| §11.9 | AutomorphicGaloisRepresentationsPartII AG2.7 «Genericity transfer and projective qualification» | yes, §AG2.7.10 | yes: the nonratio predicate is invariant under permutation, nonzero scaling, inversion and field extension | |
| §11.9 | PELModuli §§M0.2, M0.6–M0.8, M2.8, M4.8, M4.9 | yes | yes: type A data and their similitude groups; M2.8 smooth and representable at a good prime for neat level; M4.8–M4.9 as for §11.10 | |
| §11.9 | PerfectoidShimuraVarieties §§2.2, 3.5 | yes | yes: perfectoid tower and `π_HT` for a datum of Hodge type, `K^p` small; `G̃` is of Hodge type | |
| §11.9 | BunGAndNewtonStrata §§1.30, 1.32 | yes | yes: products and unramified restriction of scalars, with `J_b`; for `GL_n` and the minuscule `μ` only the ordinary class has quasi-split `J_b` | |
| §11.9 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes, as for §11.5 | |
| §11.10 | EndoscopicTransferAndUnitaryTraceComparison §6.30 | yes, added by this pull request | yes: part (a), any CM extension, unramified off the places above `R` | |
| §11.10 | EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.25, 8.21 | yes | for simple PEL algebras and with similitude factor; §11.10 says it extends them | stated as an extension, not as supplied |
| §11.10 | PELModuli §§M0.2, M0.6–M0.8, M4.8, M4.9 | yes (M4.9 defines the torus-invariant cohomology) | yes | |
| §11.10 | IgusaVarietiesAndTorsionConcentration §§1.3–1.8 | yes | yes: Mantovan's Igusa varieties, their cohomology complexes and the alternating class with its `S`-unramified part | |
| §11.11 | AutomorphicGaloisRepresentationsPartII AG2.3 «Arbitrary regular conjugate-self-dual existence», AG2.5 «Caraiani’s full away-prime compatibility» | yes | yes: any CM field, every rank, every `v ∤ ℓ` | |
| §11.11 | EndoscopicTransferAndUnitaryTraceComparison §§1.8, 6.6, 6.30, 10.26, 10.30 | yes | §§1.8, 6.6 only for `F = F⁺F₀` with similitude factor | C04 |
| §§9.6, 11.9 | this roadmap §§9.7, 11.10, 11.11 | yes | yes | |

- Change read: README lines 13, 15, 360–370, 386, 437–439, 479, 538, 554, 611–640, 662, 689, 694, 740, 746, 749–755; `Suggested.lean` unchanged; three headings added, none removed or renamed; no layer added, removed or reordered.
- Source locators checked against the text: CS17 Theorem 5.5.4 (p. 744, CS17 lines 3851–3883), Corollary 5.5.5 and Remark 5.5.6 (pp. 745–746, lines 3899–3966), §5.6 (p. 749, lines 4059–4093); LTXZZ proof of Proposition D.1.3 (pp. 366–368, LTXZZ lines 10594–10685); Shin-BCU Theorem 1.1 (pp. 1–2) and the claim in its proof (p. 4, Shin-BCU lines 184–196). Of the seeded sample, §9.4 and §10.1 lie beside changed passages and their locators agree; the other targets are untouched.
- Cross-roadmap citations resolved: 26 rows above, against the suppliers at this head (EndoscopicTransferAndUnitaryTraceComparison is changed by this pull request; SmoothRepresentationsOfLocalGroups is changed by it too; the other suppliers are read at this head, which has merged `main`).
- Dependency check: `depcheck: 38 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head (one note on the bare `import Mathlib`, not a remark). Elaboration: `lake env lean` on `Suggested.lean` gives no message; the file declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Headlines: unchanged; none of the Layer 9–11 headlines is statable at the pins, as the module docstring says.
- Description against the head: the sentence on §§9.7, 10.4, 11.10, 11.11 and "declares no supplier gap" agrees with the head (no `gap:` token); C01 and C02 are what it leaves out.

Overlap check: read IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicGaloisRepresentationsPartII; one object shared. The Remark 5.5.6 comparison: AutomorphicGaloisRepresentationsPartII §AG2.7.15 exports it for a supercuspidal Igusa summand whose parameter is supplied as input, and this roadmap's §9.7 proves it for every labelled parameter of the spectral expansion, as its Scope says; owner of the general form: this roadmap. No open pull request drops an id this README cites. #4629 changes this README, conflicts with it, and adds §§9.7, 11.10, 11.11 with the same subjects (C01). AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 is added by this pull request and by #3027 and is not cited by this README: the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 4 passages compared with 3 sources (§9.7 with CS17 Remark 5.5.6 and the proof of Corollary 5.5.5; §11.10 with LTXZZ pp. 366–367; §11.10(2) with the claim on Shin-BCU p. 4; the new sentences of §10.4 with CS17 §5.6), none shared beyond the four words "without the similitude factor"; largest share of locators CS17, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties; §11.9 is the genericity input of Liu–Tian–Xiao–Zhang–Zhu 2022 for Rankin–Selberg motives. Rests on the README's references and on CS17 as read.

## Questions for the author

- Is the intended source for the division-algebra case of §10.4 the appendix of Clozel and Labesse to Labesse's Astérisque volume? Shin-BCU p. 2 (line 65) names its Theorem A.4.2 and Proposition A.4.3 as the same purity argument "for a simpler Shimura variety"; I did not read that text, so I cannot say whether it covers every Case 1 datum.
- In §11.10(1) the proof of Shin's formula for the datum over `F × F` is taken from one sentence of LTXZZ p. 367. Does the route mean to rerun the counting of EndoscopicTransferAndUnitaryTraceComparison Layers 7–8 for this datum, or only its §8.21? I could not tell from the *Needs:* line which of those sections must hold for a non-simple algebra.

## Not verifiable

- The Clozel–Labesse appendix and Morel's Lemma 8.4.1(i), on which the claim of Shin-BCU p. 4 rests: not in the sources held; not opened.
- The head of #5417 was not opened; that it merges cleanly with this README rests on the computed list of open pull requests.
- The description's counts over the whole pull request (174 gaps, 106 units, 27 suppliers) concern other folders and were not checked here.
- PELModuli §§M0.2, M0.6–M0.8 and M4.8 and IgusaVarietiesAndTorsionConcentration §§1.3–1.7 were resolved by heading only this round.

## Source issues

- **Gap** in CS17 at §5.6, p. 749: the source says stable base change for automorphic representations of the division-algebra unitary group is established in Shin's appendix; it should cite a result covering division algebras, since that appendix treats hermitian forms on `F`-spaces; affects the proof.
- **Misprint** in LTXZZ at the proof of Proposition D.1.3, p. 367: the source says the association claim is in the proof of Proposition 1.4 of Shin's appendix; it should be the claim in the proof of Theorem 1.1 there; affects nothing.
- **Gap** in LTXZZ at the proof of Proposition D.1.3, p. 367: the source says the characteristic function of some open compact subgroup at the bad primes has associated functions; it should require the subgroup sufficiently small, as Shin's claim does; affects the proof.
- **Misprint** in CS17 at §5.5, paragraph after Remark 5.5.6, p. 746: the source says the `r`-part is a summand of base change at `p`; it should be base change away from `S`, as the same line continues; affects nothing.

## For the human reviewers

- none
