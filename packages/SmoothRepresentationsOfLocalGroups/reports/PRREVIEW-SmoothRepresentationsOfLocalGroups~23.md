# Review of SmoothRepresentationsOfLocalGroups (pull request #4856 at edc08cd)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 93 lines changed since `bfdff7d`: the two new sections SR.3.5 (auxiliary cuspidal data for classical groups) and SR.4.6 (spherical matrix coefficients and Whittaker vectors), the three list sentences and the two references. Two findings, both about a statement resting on a source that does not carry it: in SR.3.5 the existence of an auxiliary τ with irreducible induction is cited to a proof that only chooses such a τ, and in SR.4.6 the matrix-coefficient formula is not written and its one locator neither states it nor covers even residue characteristic. There are four small corrections and one format note; nothing is left for a human to decide.

## R01 (P2) — SR.3.5 (3): the existence of τ outside the excluded classes with I(τ, π_W) irreducible is proved by neither cited source, and the route gives only openness

This clause is what the consumer uses (GanGrossPrasadUnitaryGroups §2.4 needs an irreducible I(τ, π_W) to apply multiplicity one), and an implementer has no route to it. The section says (line 2656) that τ "can be chosen outside the finite set of (2) with I(τ, π_W) irreducible ([GGP09] Theorem 15.1, Corollary 15.2 and its proof, pp. 60–63)" and the route says existence "is the choice made in the proof of [GGP09] Corollary 15.2". That proof (GGP09 line 2233, p. 63) is one sentence that applies the theorem "with a choice" of such a τ; it does not show that one exists. The other locator, [Ber92] Ch. IV §1.2, Theorem 27, p. 86, gives openness in its Step 0 (Ber92 line 2985), which does carry over, but its proof that the open set is nonempty (Steps 1–5, pp. 86–87) uses that the inducing representation is cuspidal, hence unitary after a twist, so that the induced representation is completely reducible. Here the inducing representation is τ ⊠ π_W with π_W an arbitrary irreducible representation, twisted only along GL_E(Y); it need not be unitarisable, so *generic-irreducibility* does not apply either.

Nonemptiness is true but needs an input. From the geometric lemma, when [τ] is outside the classes of (2) for π_W and ψτ ≇ c(ψτ)^∨, the representation ψτ ⊠ π_W occurs exactly once in the Jacquet module of I(ψτ, π_W) along P; I checked that this multiplicity one alone does not give irreducibility (for GL_2 the two Jacquet characters of a reducible principal series each occur once). One also needs that induction from P and from the opposite parabolic are isomorphic for generic ψ, or that induction is an equivalence of Bernstein blocks when the normaliser of the inertial class lies in M. Neither is a target of this roadmap or in the *Needs:* line. The smallest repair: state nonemptiness as part of the target with its own route (multiplicity one from *geometric-lemma*, and whichever of the two inputs is chosen, stated here with its hypotheses and added to *Needs:*), and say of [GGP09] only that Corollary 15.2 uses this choice.

## R02 (P2) — SR.4.6: Macdonald's formula is named but not stated, and [Harris] §2.2 neither contains it nor covers p = 2

The first statement asks to prove that Γ_t on K₀ϖ^λK₀ "is given … by Macdonald's formula, a sum over the relative Weyl group that is a rational function of q and the Satake variables" (line 3342), for every unramified group and every p, with the one locator [Harris] §2.2, pp. 7–23, and the route adds that "Harris's unitary formulas are the case of the quasi-split unitary groups". An implementer cannot tell which identity to prove for a non-split unramified group (the c-function with its two root lengths is nowhere written), and the source does not help: Harris's Section 2 puts all even places in the excluded set S (Harris line 173, p. 4) and §2.2 assumes v ∉ S (line 368, p. 7); §2.2 computes the integral ζ(Ξ, ξ) (Propositions 2.4, 2.5, 2.10, Theorems 2.11, 2.12) through a quoted formula for Whittaker–Shintani functions (Theorem 2.8) and states no formula for the spherical matrix coefficient. The claim "for any p, including p = 2" therefore rests on nothing cited.

What the *Needs:* line does give, for every p, is Γ_t(ϖ^λ) = S(1_{K₀ϖ^λK₀})(t) / vol(K₀ϖ^λK₀): the integral of Γ_t over the double coset is the Hecke eigenvalue on the spherical line (*satake-isomorphism*, *spherical-parameter*); for GL_2 this is q^{1/2}(t₁ + t₂)/(q + 1), the value in the third Check. It is a Laurent polynomial in t, so no limit at singular t is needed. The smallest repair is to state the result in that form, with the Weyl-sum form for GL_n taken from *hall-littlewood* and *macdonald-formula*; if the Weyl-sum form for a general unramified group is wanted, write the formula out with its c-function and cite the paper that proves it, [Cas80] Theorem 4.2, p. 403 (in this README's references; it is stated over every nonarchimedean local field and for regular characters, Cas80 lines 35 and 496). Keep [Harris] for the unitary base-change parameters at the places it treats, and drop or correct the sentence on Harris's formulas.

## C01 — SR.3.5 (1) presupposes that GL_k(E) has an irreducible cuspidal representation

The argument of (1), "the twists τ ⊗ (χ ∘ det) of one of them … fall into infinitely many classes" (line 2646), is correct: central characters give χ^k = ψ^k, and in characteristic zero the characters of O_E^× of order dividing k are finite in number while all characters are infinitely many. It starts from one cuspidal τ, which for k ≥ 2 no item of the *Needs:* line provides; [GGP09] p. 61 simply takes one. Add the existence as a clause with its input (for instance the depth-zero construction through *compact-induction-criterion* from a cuspidal representation of GL_k of the residue field, whose existence is then part of the target), or cite the target that provides it.

## C02 — SR.4.6: the route covers the matrix coefficient only, and the Whittaker statement uses a target its *Needs:* line omits

The route paragraph says it is "the route of both statements" (line 3357) but describes only the K₀-integral that gives the spherical function. The Whittaker statement's content is that a K-fixed W° does not vanish at 1; [Zhang14] (3.3) and (3.26) normalise by W°(1) = 1 and do not prove it. It follows from the listed targets by another argument: W° is determined by its values at ϖ^λ, λ dominant, and applying the double-coset operators at 1 expresses W°(ϖ^λ) through the Hecke eigenvalue times W°(1) and values at smaller λ, so W°(1) = 0 forces W° = 0. Say so in the route, and add *whittaker-functionals* (uniqueness of the model) to *Needs:*.

## C03 — The description does not say that another open pull request adds a section with the id SR.5.4

The description says of this folder only that #5277 "adds CEGGPS at the end of the references, where this pull request adds GGP09, Harris and Zhang14". At its head #5277 also adds `### SR.5.4 Inertial types and their K-types` after SR.5.3, the place and id of this pull request's SR.5.4 (unitary principal series of GL_k). The second to merge renumbers its addition and its citations (here those of GanGrossPrasadUnitaryGroups §3.10 and the consumers sentence). A sentence to that effect beside the one on the references would be right.

## C04 — Untouched text: SR.6.1 names the Weil group under a namespace that does not exist

As in the previous review: after *crossed-cocycles* (line 4761) the subgroup lies inside "the pinned Weil group `TauCetiRoadmap.ClassFieldTheory.WeilGroup`"; the carrier at the Tau Ceti pin is `TauCeti.ClassFieldTheory.WeilGroup` (`TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean`). The change does not touch this sentence; it is for a separate pull request.

## N01 — TeX subscripts and superscripts outside code spans in the two new sections

`χ|_{O_E^×}` and `Ind_P^{G(W′)}` in SR.3.5 (lines 2648, 2655) and `ϖ^{−λ}`, `q^{−1/2}`, `q^{1/2}`, `q^{−1}` in SR.4.6 (lines 3344, 3369–3373) stand in running text; the README's convention puts braces only inside code spans.

## Previous findings

- none: the previous report (at `bfdff7d`) had no finding. Its one small correction, C01 (the Weil group namespace in SR.6.1), is not repaired, in text the change does not affect: it is C04 above.

## Verified sound

| statement | instances tried | values computed (source side / roadmap side) | result | change |
|---|---|---|---|---|
| SR.3.5 (1) infinitely many classes | k = 1, 2; E field, E split | τχ ~ τ forces χ^k unramified; `Hom(O_E^×/(O_E^×)^k, μ_k)` finite in char 0; characters of O_E^× infinite | holds given one τ | C01 |
| SR.3.5 (1) in characteristic p | k = p | (O_E^×)^p of infinite index: the coset group is infinite; excluded by the characteristic-zero hypothesis | hypothesis needed, present | none |
| SR.3.5 (2) finite set | W = 0, U(Y ⊕ Y^∨); split E | Weyl element sends block ρ to c(ρ)^∨; classes ⊂ blocks of supp(π_j) ∪ conjugate duals, at most 2·(number of blocks) | holds | none |
| SR.3.5 (3) openness | Ber92 Thm 27 Step 0 | surjectivity of H_K × Ψ → End(E^K) is open; uses no cuspidality | holds | none |
| SR.3.5 (3) nonemptiness | GL_2 (split E, k = 1, W = 0); SL_2 | GL_2: reducible iff ratio is ν^{±1}; SL_2: reducible at ν^{±1} and quadratic χ. Open set proper, nonempty; no cited proof | true, unsupported | R01 |
| SR.3.5 (3) multiplicity one insufficient | reducible principal series of GL_2 | Jacquet module χ₁⊗χ₂ ⊕ χ₂⊗χ₁, each once, yet length 2 | route needs a further input | R01 |
| SR.3.5 Check 1 | k = 1, E field | GL_E(Y) = E^×; classes ↔ characters of O_E^× | holds | none |
| SR.3.5 Check 2 | W = 0 | c(τ)^∨ is a Weyl conjugate of τ in U(Y ⊕ Y^∨) | holds | none |
| SR.4.6 Γ_t, GL_1 | λ = m | χ(ϖ)^m = t^m; volume 1 | holds | none |
| SR.4.6 volume, GL_2 | λ = (1,0); (m,0); q = 2 | q + 1 = 3; q^{m−1}(q+1); index [K₀ : K₀ ∩ ϖ^λK₀ϖ^{−λ}] | holds | none |
| SR.4.6 Γ_t, GL_2, λ = (1,0) | t = (q^{1/2}, q^{−1/2}); t = (1,1) | q^{1/2}(t₁+t₂)/(q+1); trivial rep: 1; singular: 2q^{−1/2}/(1+q^{−1}); the two Weyl terms sum to t₁+t₂ | holds | none |
| SR.4.6 Γ_t = S(1_λ)(t)/vol | GL_2, against *gln-generators* | S([K diag(ϖ,1) K]) = q^{1/2}(X₁+X₂); divided by q+1 equals the Check's value | holds, derivable from *Needs:* | R02 |
| SR.4.6 locator [Harris] §2.2 | Harris lines 173, 368, 988 | S contains all even places; §2.2 assumes v ∉ S; no spherical-function formula | does not support the statement | R02 |
| SR.4.6 Whittaker vector | GL_1; GL_2 | GL_1: W° = χ, W°(1) = 1. GL_2: W°(diag(ϖ^a, ϖ^b)) = 0 for a < b by ψ of conductor O_K | holds | C02 |
| Sample: *generic-irreducibility* | Ber92 | Lemma 35 on p. 69 (line 2403); Theorem 27 on p. 86 (line 2983), cuspidal ρ | locators correct | none |
| Sample: *unramified-characters* | Ber92 | Proposition 22 on p. 39 (line 1286); Definition 18 on p. 43 (line 1425) | locators correct | none |
| Sample: *finite-length* | Cas95 | Cor. 6.3.7 p. 59; Thm 6.3.10 p. 60; Cor. 7.2.3 p. 68 | locators correct | none |

The rows of the previous review for untouched statements stand as in the previous review, of `bfdff7d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SR.3.5 | ReductiveGroupsPartII RG2.0a.4 | yes (added by this pull request, at this head) | yes | Hermitian modules over a quadratic étale algebra, split case included; isotropic summands with dual complement; the unitary group scheme |
| SR.3.5 | this roadmap *cuspidal-support*, *bernstein-components*, *unramified-characters*, *generic-irreducibility*, *finite-length* | yes (lines 2237, 2310, 2173, 2289, 2222) | yes for (1)–(2) and openness; not for nonemptiness in (3) | R01 |
| SR.4.6 | ReductiveGroupsPartII RG2.3 | yes (main) | yes | hyperspecial parahoric with reductive integral model |
| SR.4.6 | ReductiveGroupsPartII RG2.4 | yes (main, RG2.4.4) | yes | Cartan decomposition at a special point, Iwasawa decomposition |
| SR.4.6 | this roadmap *satake-isomorphism*, *spherical-parameter*, *gln-generators*, *hall-littlewood*, *macdonald-formula* | yes (lines 2893, 2958, 2998, 3011, 3056) | yes for the eigenvalue form and GL_n; not for the general Weyl-sum form | R02; *macdonald-formula* is for GL_n(E) with residue cardinality q² |

- Source locators read at the text: 11 (GGP09 Theorem 15.1 p. 61 and Corollary 15.2 p. 63; Harris §2 assumptions p. 4 and §2.2 pp. 7–23; Zhang14 (3.3) p. 14 and (3.26) p. 19; Ber92 Lemma 35, Theorem 27, Proposition 22, Definition 18; Cas95 three locators; Cas80 Theorem 4.2 p. 403).
- Seeded sample: 3 of the 15 targets are cited by the changed sections and were checked (rows above); the other 12 lie in untouched text the change does not affect.
- Cross-roadmap citations resolved: 6 (ReductiveGroupsPartII RG2.0a.4 at this head, its consumers sentence naming SR.3.5, RG2.3 and RG2.4 on main; GanGrossPrasadUnitaryGroups §2.4 and §5.3 *Needs:* lines citing SR.3.5 and SR.4.6 at this head).
- Added list lines: the two Dependencies sentences, the consumers sentence and the references [Harris] and [Zhang14] are true and name only what the new sections use; SR.3.5 and SR.4.6 stand after the last unit of their layers, before the Examples, with the next free ids; no record line, no gap.
- Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged since `bfdff7d`): 12 `sorry` warnings, no error.
- Pull request text: the table row for this folder (§SR.3.5, §SR.4.6, §SR.5.4, §SR.5.5) and the sentence listing SR.3.5's irreducibility clause and SR.4.6 as resting on a cited source agree with the head; C03 is what it leaves out.
- Wording: the two statements, two routes and two Checks lists were set beside GGP09 pp. 60–63, Harris §2.2 and Zhang14 §3; no shared run beyond formulas.

Overlap check: read LocalFactorsOfTwistsAndTypes (#3027), SmoothRepresentationsOfLocalGroupsPartII (main), LocallyAnalyticRepresentationsOfLocalGroups (main); nothing shared with the two new sections. #5277 adds another SR.5.4 to this README (C03). The irreducibility of induction from a non-cuspidal representation and Macdonald's formula for a general unramified group were searched for by object in the roadmaps on main and at the open heads given; no other roadmap states either for p-adic groups.

Source independence: changed passages only; 6 passages compared with 3 sources (GGP09, Harris, Zhang14), none shared; largest share Ber92, as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: SR.5.5 is the Gelfand–Kazhdan restriction theorem that Gan, Gross and Prasad (2009, §15) use for Bessel models, and SR.3.5 is the choice of auxiliary cuspidal data in the same reduction; the layer rests on Emerton and Helm (2011). Rests on the README's Summary and References and on GGP09 pp. 60–63.

## Not verifiable

- The displayed formula of [Cas80] Theorem 4.2: the text extraction of the scan drops the displays; the theorem's heading, hypothesis (regular character) and page 403 were read.

## Source issues

- **Gap** in GGP09 at the proof of Corollary 15.2, p. 63: the source applies Theorem 15.1 with a supercuspidal τ meeting its conditions and making the induced representation irreducible, without showing one exists; it should give or cite the generic irreducibility used; affects the proof.
- **Misprint** in GGP09 at the proof of Theorem 15.1, p. 63: the source writes the restricted induced representation with π₀ as the second factor; it should be π_W, as in the line above it; affects nothing.

## For the human reviewers

- none
