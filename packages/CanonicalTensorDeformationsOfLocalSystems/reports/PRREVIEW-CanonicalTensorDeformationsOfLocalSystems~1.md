# Review of CanonicalTensorDeformationsOfLocalSystems (pull request #6771 at 7bfbea6)

**Verdict:** needs changes

**Summary.** Needs changes: two findings. The existence of the projective hypercover with its étale-surjective open (§3.1), on which all of Layer 3 rests, is stated with no locator and none of the inputs of its construction, although three of them have owners on main; and the folder carries two note files that the README delegates part of its specification to. The mathematics that was checked against Godfard, Simpson and Wu–Zhang (the DD′ lemma with its sign and factor, the zigzag, the normalized decomposition, the degree bound, the descent lemmas) is stated correctly. Six small corrections and two format notes, none blocking; two points are left for the human reviewers.

## R01 (P2) — §3.1 asks for the projective hypercover of a smooth proper Deligne–Mumford stack without a locator and without the inputs its construction uses

Everything in Layer 3 starts from a smooth projective `Z → X` whose étale locus `Z′` surjects onto `X`, completed to `(Z,R,K)`. Section 3.1 says only "construct the projective simplicial hypercover" and its needs line (line 243) lists SchemeAndStackFoundations §§1.18–1.19, "native étale descent" and ResolutionOfSingularitiesCharacteristicZero §5.5, so an implementer has neither the statement to aim at nor the route.

The statement is Simpson, arXiv:1010.3363v1, Theorem 5.4 (existence of `Z`) and Theorem 5.8 (the completion), with Lemma 5.7 for projectivity of `Z×ₓZ`. The proof of Theorem 5.4 (Simpson2011 lines 736–779) uses: the coarse moduli space `Xᶜ` of the stack; resolution of singularities of a proper algebraic space, the closure of a graph in `P × Xᶜ`; a Chow lemma for a proper algebraic space with a quasi-projective open; the extension of `U → X` over a root stack (its Proposition 4.4); and the Kawamata covering lemma (its Lemma 4.3). The completion uses a resolution of the projective `R₁ = Z×ₓZ` that is again projective and an isomorphism over `R′`. Of these, main owns the coarse space (SchemeAndStackFoundations §1.23, Keel–Mori), a Chow lemma (SchemeAndStackFoundations §4.12) and Kawamata covers (ToroidalSemistableReduction §7.1), none cited here. The cited §5.5 states resolution for reduced finite-type schemes and says in its own text that projectivity needs a further interface, so it gives neither the algebraic-space case nor a projective `R`. Properness and smoothness of a stack are not in §§1.18–1.19 either (§1.19 defines algebraic and Deligne–Mumford stacks).

Smallest change: state the two existence results in §3.1 with their hypotheses (smooth, proper, finite type over ℂ) and the locators Theorem 5.4, Lemma 5.7 and Theorem 5.8; add to the needs line the sections that supply the coarse space, the Chow lemma, Kawamata covers and properness and smoothness of stacks; and state as targets of this section what no supplier states (the root-stack extension, resolution for the proper algebraic space or a reduction to schemes, projectivity of the resolved `R` and `K`).

## R02 (P2) — The folder holds two note files, and the README sends the reader to them for part of the specification

A roadmap folder holds the README, `Suggested.lean` and `metadata.toml`; the README is the specification and its references are the sources. `HARMONIC_METRIC_CONTINUITY_SOURCE_CHECK.md` and `LOCAL_SYSTEM_DDPRIME_OPERATOR_SPEC.md` are neither, yet the README relies on them: "The source notes expand the proof contracts" (line 30), the link in §0.2 (lines 109–113) for "these eight analytic targets" and the metric-change formulas, and the link in §1.1 (lines 149–150) for "the required geometric, domain and signed algebraic steps". Both notes also record how they were prepared, which a roadmap does not.

Smallest change: move into §0.2 and §1.1 the statements that are only in the notes (the three change-of-metric formulas for `H = Kf`, the scalar normalization `Δu = −2 rank(E)⁻¹ tr(∇*ψ)`, the identity `D* = i[Λ, D−2D′]`, the degreewise Green operator with `Δ_D G = 1 − P`), delete the two files and the three sentences that point to them. The slips found in Wu–Zhang are listed under Source issues below and need no file of their own.

## C01 — The only Lean declaration is linear algebra on its hypotheses, and the module docstring does not say which headline theorems cannot be stated

`ddprime_green_representative` quantifies over an arbitrary complex vector space and five arbitrary linear maps; none of the roadmap's objects occurs in it. It follows from its hypotheses by substituting `hstar`, evaluating `hDsq` at `Λ (G α)` and simplifying (five tactic lines closed it on a copy of the file), so it asks an implementer for nothing. If it is kept as a sanity check of the sign and the factor 2 in `β = 2iΛGα`, mark it as one in its docstring; or move it to §1.1 as a Check.

The headline theorems are the unique decomposition `∇ = D + η` (§2.1), the polynomial family `∇_h` of degree at most `d` (§2.2), their descent to stacks (§3.2) and the DD′ lemma (§1.1). None is statable at the pins: `D′` needs a harmonic metric, and the pinned libraries have no Hermitian bundle metric with its formal adjoint on bundle-valued forms and no flat-bundle carrier to state it on. The docstring would say this theorem by theorem; at present it names carriers but no theorem.

## C02 — The sections give no theorem numbers, and where a locator is given it is a label of the TeX source

A reader holding the arXiv PDFs cannot find `finiteindex`, `fiex`, `unibranch` (line 278) or `zigzag`, `equivalences`, `morphisms`, `semisimplification`, `equationeta`, `semisimplificationstacks` (lines 327–329); §§1.1, 1.2, 2.1, 2.2 and 3.1 cite nothing at the claim. The printed numbers, each checked against the text: DD′ lemma, Simpson 1992 Lemma 2.1 and Godfard Lemma 3.1; the zigzag, Simpson 1992 Lemma 2.2 and Godfard Lemma 3.3 and Proposition 3.6; the twisted differential and completion, Godfard Definition 3.8 and Theorem 3.12 (Simpson 1992 Lemmas 3.3–3.4); the description of `H⁰`, Godfard Proposition 3.13; the isomorphisms of categories, Corollary 3.14; the decomposition, Corollary 3.15; `η_h` and the degree bound, Corollary 3.16 with its equation (1); stacks, Proposition 3.18; descent, Simpson 2011 Lemmas 5.9, 5.11, 5.12 and Remark 5.10; the finite-index condition, Condition 8.1, Lemma 8.2, Theorem 8.4; harmonic structures on the stack, Theorem 9.7; existence of harmonic metrics, Wu–Zhang Theorem 2.1 with Propositions 2.1–2.2 and Lemmas 2.1–2.2.

## C03 — "Extension length d" in §2.2 is not defined, and the two natural readings differ by one

In Godfard, Corollary 3.16, `d` is the least number of extensions needed to build `(E,∇)` from semisimple flat bundles, so a splitting has `d+1` blocks `E₀,…,E_d` and the block indices `η₀,d,h` of line 211 run from 0 to `d`. Read as the number of graded pieces, "length d" would make the bound `d−1` the sharp one and the indices of line 211 out of range. The bound "at most d" is true under both readings; define `d` as the number of extensions where it first appears.

## C04 — The finite-index semisimplicity used in §3.2 is in the pinned Tau Ceti, so the citation of a section that only an open revision defines is not needed

InductionRestriction on main stops at §5.3; §5.4 exists only at the head of the open revision the description names. For a finite-dimensional complex representation both directions are declarations at the pin: `Representation.isSemisimpleRepresentation_of_comp_subtype` (`TauCeti/RepresentationTheory/Subrepresentation/RelativeMaschke.lean`, any subgroup of index invertible in the field) and `Representation.isSemisimpleRepresentation_comp_subtype_of_normal_le` (`TauCeti/RepresentationTheory/Semisimple/Restriction.lean`, restriction to a subgroup containing a normal one of finite index). Citing them in lines 18–19 and 276 would make this roadmap independent of that revision's order of merging.

## C05 — §0.2 states existence of harmonic metrics on compact Kähler manifolds only, while its own route proves it on compact Riemannian manifolds

Wu–Zhang, Theorem 2.1, is for a connection on a bundle over a compact Riemannian manifold, and the equation `∇_H*ψ_H = 0` uses no complex structure; the Kähler hypothesis enters only with `D′`, `D″` and the Bochner step. Stating the existence and converse at the Riemannian generality (flat, semisimple, compact Riemannian base) and keeping "compact Kähler" for the paragraph that begins at line 115 loses nothing and gives the library the general theorem.

## C06 — The description's list of reused suppliers omits two that the README uses

"Reuse SmoothBundlesConnections' …, ComplexKahlerGeometry's … and SchemeAndStackFoundations' stack carriers" leaves out ResolutionOfSingularitiesCharacteristicZero §5.5 (needs line of §3.1). The sentence would add it, and whatever suppliers R01 brings in.

## N01 — Process words in the README

"in the same PR" (line 289), "same-PR family-of-connections clarification" (line 304), "independently read" (line 131), "a read existence route" (lines 111–112): say instead what SmoothBundlesConnections B5.0 states and cite it.

## N02 — Names and sections

`IsKahler` (line 36) is `TauCeti.SmoothTwoForm.IsKahler`; the README has no section of exact supplier contracts, where the sections named in the nine needs lines would be listed once; the Lean module docstring is titled "suggested algebraic interface" rather than "target signatures".

## Questions for the author

- §0.1 takes direct sums of flat bundles from SmoothBundlesConnections B3.3 and B4.1. Those sections state dual, tensor, exterior and Hom connections and pullback; I did not find direct sums stated in them. Is another section meant?
- Corlette 1988 is a "source contract" of §0.2. Which statement of it is used that Wu–Zhang Theorem 2.1 does not give? I could not read it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 composition filtration, triangular form | rank 0, rank 1, semisimple module | rank 0: empty filtration; semisimple: length 1, no off-diagonal form | sound | question on sums |
| 0.2 harmonic metric, `D′ = ∂_H + θ†`, `D″ = ∂̄_H + θ` | unitary case `ψ_H = 0`; Simpson 1992 §1; Wu–Zhang (2.19) | `ψ=0` gives `D′=∂`, `D″=∂̄`; path equation `∇*ψ = ε log f` matches (2.19) | sound | C05 |
| 1.1 Kähler identities | trivial unitary line | `[Λ,∂] = i∂̄*`, `[Λ,∂̄] = −i∂*`; `D* = i[Λ,D″−D′] = i[Λ,D−2D′]` | sound | none |
| 1.1 `α = 2i DD′ΛGα` | degrees 0, 1, general | `DD*Gα = i(DΛ(D−2D′)Gα − D(D−2D′)ΛGα) = 2iDD′ΛGα`; degrees 0, 1: `ΛGα=0`, `α=0` | sound | none |
| 1.1 zigzag | scalar case | reduces to ∂∂̄ zigzag; Godfard Lemma 3.3 same three statements | sound | C02 |
| 1.2 twisted differential | `j=0`, `j=1` | `j=0`: `Df+ξf−fη`; `j=1`: `Df+ξ∧f+f∧η`; agrees with Godfard Def. 3.8 | sound | C02 |
| 2.1 unique decomposition | semisimple ∇; two-step extension | semisimple: `η=0`; two-step: `η` the `D`- and `D′`-closed representative (Godfard §3.5) | sound | C02 |
| 2.2 `η_h`, degree ≤ d | `d=0`, `d=1`, `h=0,1` | `d=0`: `η_h=0`; `d=1`: `η_h=hη`, degree 1; `η₁=η`, `η₀=0` | sound | C03 |
| 2.2 Check | Heisenberg form | `dη=−dx∧dy E₁₃`, `η∧η=dx∧dy E₁₃`; curvature of `hη` is `(h²−h)dx∧dy E₁₃` | true | none |
| 3.1 hypercover and descent | Simpson 2011 Thm 5.4, 5.8, Lemmas 5.9–5.12, Remark 5.10 | statements match; existence route has six inputs, three owned on main, none cited | inputs missing | R01 |
| 3.2 finite index, semisimplicity | Condition 8.1, Lemma 8.2, Thm 8.4 | unibranched hypothesis kept as README says; ℂ: index invertible | sound | C04 |
| 4.1 continuity of transport in `h` | constant path, `h=0,1` | constant path: identity for all `h`; linear ODE with polynomial coefficients in `h` | sound | N01 |
| `ddprime_green_representative` | arbitrary `A`; `A=0` | closed by `subst`, one evaluation of `hDsq`, `simp`; `A=0` trivial | true, no content | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SmoothBundlesConnections B3.3 | yes | yes, except direct sums | question |
| 0.1 | SmoothBundlesConnections B4.1 | yes | yes (curvature, pullback) | |
| 0.1 | SmoothBundlesConnections B5.2 | yes | yes (flat dictionary, morphisms, inverse) | |
| 0.1 | ComplexKahlerGeometry §4.4 | yes | yes | |
| 0.2 | SmoothBundlesConnections B2.2, B3.3, B4.1 | yes | yes | |
| 0.2 | ComplexKahlerGeometry §§5.4, 5.7, 5.10, 6.1 | yes | yes (Sobolev scale, Laplace-type estimates and Green operators, Dolbeault Hodge, Kähler identities) | |
| 1.1 | ComplexKahlerGeometry §§5.7, 5.10 | yes | yes | |
| 3.1 | SchemeAndStackFoundations §§1.18–1.19 | yes | stacks and DM stacks yes; proper, smooth, coarse space no | R01 |
| 3.1 | ResolutionOfSingularitiesCharacteristicZero §5.5 | yes | schemes only, projectivity not stated | R01 |
| 3.2 | InductionRestriction §5.4 | only at the head of the open revision the description names | yes | C04; the folder is RepresentationTheory/InductionRestriction |
| 4.1 | SmoothBundlesConnections B5.0 | yes | yes, by the bullet this pull request adds | |

- Source locators checked against the text: 27 (Godfard 11, Simpson 2011 10, Simpson 1992 3, Wu–Zhang 3).
- Library declarations opened at the pin: 5 (`TauCeti.SmoothTwoForm.IsKahler`, the three `Representation.isSemisimpleRepresentation_*` declarations named in C04, `isSemisimpleRepresentation_comp_subtype_iff`).
- Cross-roadmap citations resolved: 11 rows above; GeometricBraidedFunctorsAndSemisimplicity (open) cites this roadmap's §§0.1, 2.1–2.2, 3.1–3.2, 4.1 and owns none of its objects.
- Dependency check: `depcheck: 39 roadmaps, 146 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning; `#check` of its one declaration agrees with the file, no section binder lost.
- Downstream use: unique decomposition `∇=D+η` (Godfard Cor. 3.15; taken from the Summary and the consumer's needs lines), 7 clauses: compact Kähler → ComplexKahlerGeometry §6.1; flat connection on a smooth bundle → SmoothBundlesConnections B3.3, B4.1; semisimple → Conventions, §0.1; `D′` → §0.2; iterated extension → §1.2; `D′η=0` → §2.1; uniqueness and functoriality → §2.1.
- Downstream use: polynomial family (Cor. 3.16), 5 clauses: `H¹_{D′}(End E)` → §1.1; `[η_h]=h[η]` → §2.2; flatness → §2.2; `d` → §2.2, undefined (C03); degree ≤ d → §2.2.
- Downstream use: stack version with continuous transport (Prop. 3.18; consumer §§3.1–3.2, 4.1), 5 clauses: smooth proper DM stack → SchemeAndStackFoundations §1.19, properness and smoothness uncited (R01); hypercover → §3.1, inputs missing (R01); descent → §3.1; semisimple endpoint → §3.2; continuity in `h` → §4.1, SmoothBundlesConnections B5.0.

Overlap check: read GeometricBraidedFunctorsAndSemisimplicity (open), MixedHodgeModulesAndIrregularHodgeTheory, ComplexKahlerGeometry, SmoothBundlesConnections; nothing shared (harmonic metrics on flat bundles over compact Kähler manifolds, the DD′ zigzag and the hypercover descent are stated nowhere else; tame harmonic metrics on curves in MixedHodgeModulesAndIrregularHodgeTheory are a different object).

Source independence: 9 passages compared with 4 sources, none shared; largest share Wu–Zhang, 3 of 10 locators; contents compared with Godfard §3 (the source of Layers 1–3): Layer 1 ↔ §§3.1–3.2, Layer 2 ↔ §3.3, Layer 3 ↔ §3.4, an order the needs lines of §§1.2, 2.1, 2.2 and 3.2 force; Layers 0 and 4 and §3.1 have no counterpart there: independent. Corlette 1988 could not be read.

Research link: Layers 1–3 are Simpson's formality of the dg-category of semisimple local systems (1992, §§2–3) and its extension to stacks (2011), in the form Godfard (2025, §3) uses to prove semisimplicity of braid and mapping class group representations of braided and modular fusion categories; README Summary and Godfard §3.

## Not verifiable

- Corlette 1988 (J. Differential Geom. 28): no legal copy found (the publisher's landing page offers no file); cited in §0.2 without a locator.
- Ownership against open pull requests was checked through the search of their heads, not by reading every open folder.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in Wu–Zhang arXiv:2304.10800v1 at equation (2.42), p. 9: the source says the rescaled difference quotient equals `l` whenever `x ≤ y`; it should be equal to `l` for `x = y` and at least `l` for `x < y`; affects nothing.
- **Gap** in Wu–Zhang arXiv:2304.10800v1 at the proof of Lemma 2.2, p. 9: the source says a smooth function is 1 up to an eigenvalue and 0 immediately above it; it should be a smooth cutoff that changes inside the gap to the next eigenvalue; affects nothing.

## For the human reviewers

- Scope: the application the roadmap is built for is Godfard, arXiv:2507.06318v2 (2025), a preprint; its inputs (Simpson 1992, Simpson 2011, Corlette 1988) are refereed.
- Not tested: Corlette 1988 could not be read; §0.2 names it as a source contract without a locator.
