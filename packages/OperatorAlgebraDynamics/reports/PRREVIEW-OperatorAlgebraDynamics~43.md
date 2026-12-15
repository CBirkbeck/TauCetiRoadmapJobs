# Review of OperatorAlgebraDynamics (pull request #6303 at 98088af)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 329 changed lines since `c5d46a6`. The change
adds the étale definition to D6 and the sections §D6.FullGroups and §D6.AmenableActions, with
matching edits to the overview, Conventions, Scope, Examples, Dependencies and supplier
contracts. Every statement, proof route and Check of that text was recomputed and holds, every
supplier citation resolves on main, the dependency check is clean and `Suggested.lean`
(unchanged) elaborates with `sorry` warnings only. Accepted with three small corrections and no
format notes: the new text cites no source, one Scope sentence has two readings, and the
description's first open point omits this folder's new targets. Nothing is left for a human to
decide.

## C01 — The new étale paragraph of D6 and the two new D6 sections cite no source

The rest of D6 gives a locator at each claim; the added text gives none, so a reader cannot tell
whether "amenable" in §D6.AmenableActions is the literature's notion. It is, but in a rewritten
form. The four displayed conditions are the quasi-central approximation property of
Buss–Echterhoff–Willett, *Amenability and weak containment for actions of locally compact groups
on C\*-algebras* (arXiv:2003.03469), Remark 4.2, which asks for `⟨ζ_i,α̃_gζ_i⟩_A→1` strictly,
uniformly on compact sets, in place of the README's second and fourth conditions. The two forms
are equivalent: expanding `‖(ζ−α̃_gζ)a‖₂²` gives one direction, and
`⟨ζ,α̃_gζ⟩a−a=⟨ζ,(α̃_gζ−ζ)a⟩+(⟨ζ,ζ⟩a−a)` the other. Their Theorem 1.6 (with Ozawa–Suzuki)
records that this property is equivalent to amenability of the action.

Locators that would serve, each read at its place:
- Sims (the notes D6 already cites), Definition 2.4.1 and Lemma 2.4.2, p. 12, for the étale
  definition and the openness of `G⁰`;
- Sims, Lemma 2.3.2, p. 11, for "`G⁰` is closed exactly when G is Hausdorff"; its Definition
  2.3.1, p. 10, assumes a Hausdorff unit space, as §D6.FullGroups does;
- Nekrashevych, *Simple groups of dynamical origin* (arXiv:1511.08241), Definition 2.3, for the
  full group as a set of bisections, with the remark after it on the definition by
  homeomorphisms;
- Buss–Echterhoff–Willett, Remark 4.2 and Theorem 1.6, with a sentence that the definition is
  that property in an equivalent form.

The two new works would also need entries in References.

## C02 — The new Scope sentence can be read as excluding the full groups that §D6.FullGroups adds

In Scope and ownership (lines 4037–4040): "Non-Hausdorff groupoids, beyond the étale groupoids
with locally compact Hausdorff unit space of §D6.FullGroups, their bisections and the topological
full groups of the ample ones, groupoid primitive-ideal classification and interacting continuum
gases are outside this roadmap". Read as a list, "their bisections and the topological full
groups of the ample ones" is an excluded item, against §D6.FullGroups. One reading only:
"Non-Hausdorff groupoids are outside this roadmap, except for the étale ones with locally compact
Hausdorff unit space, their bisections and the topological full groups of the ample ones
(§D6.FullGroups); so are groupoid primitive-ideal classification and interacting continuum
gases."

## C03 — The description does not list the targets this folder gains

The description says that theorems a definition needs "are stated as targets, listed under the
open points". The first open point lists such targets for four roadmaps, and a later one lists
further targets of MathematicalBilliards, but none names OperatorAlgebraDynamics, which gains
eleven "Prove that" targets: one in D6's étale paragraph, six in §D6.FullGroups and four in
§D6.AmenableActions. Add to the first open point: "OperatorAlgebraDynamics D6 (the unit space of
an étale groupoid is open and closed, the range fibres discrete), §D6.FullGroups (Hausdorffness,
ampleness, the directed union, the kernel of `σ↦θ_σ`, the full group of a transformation
groupoid) and §D6.AmenableActions (the comparison with D6's groupoid amenability, permanence,
actions of amenable groups, the equivalence on `C₀(X)`)".

## Verified sound

The folder's text at this head is the text the earlier review read; that review had no finding,
so none needed checking for repair. Its three small corrections are not taken up and are C01–C03
above, each verified again.

### Adversarial table

| # | Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|---|
| 1 | D6: étale; `G⁰` open and closed; range fibres discrete | section u of a local homeomorphism s; pair groupoid of 3 points | `u(W)=(s\|_U)⁻¹(W)` for `W=u⁻¹(U)∩s(U)`, open; `G⁰={γ:s(γ)=γ}` closed in Hausdorff G; diagonal clopen | holds | C01 locator |
| 2 | `G⁰` closed ⇔ G Hausdorff | `X∪{γ}` with `X={0}∪{1/n}`; γ≠η, common source | γ in closure of `G⁰`, not separated from 0; nbhds A, B with `AB⁻¹` off `G⁰`, `ξξ⁻¹` unit so `A∩B=∅` | holds | C01 locator |
| 3 | product of compact open bisections is one | `X_γX_γ`; `σ_πσ_ρ` | `γγ=0`, `(1/n)(1/n)=1/n`: `X_γX_γ=X`; `(π(y),y)(ρ(x),x)` at `y=ρ(x)` is `(πρ(x),x)` | holds | none |
| 4 | ample ⇔ `G⁰` totally disconnected | `ℤ⋉𝕋`; `X∪{γ}` | 𝕋: compact opens ∅, 𝕋 only, not ample; basis `{γ}∪{1/n≥N}` and singletons, ample | holds | none |
| 5 | `σ=τ⊔(G⁰∖K)`; `[[G]]` directed union | pair groupoid of ℕ; general σ with `σ∖G⁰⊆C` | take `K⊇s(C)∪r(C)`: arrows of σ over `G⁰∖K` are units, `r(σ∩s⁻¹K)=K`; ℕ: finitary permutations, countable, against 2^ℵ₀ | holds | none |
| 6 | `σ↦θ_σ` homomorphism; kernel; injective ⇔ effective | one-unit H; `X∪{γ}`; pair groupoid | `θ_(στ)=θ_σ∘θ_τ` matches Mathlib `f*g=f∘g`; kernel H; `V⊔{1/n:n<N}=X_γ` in kernel; pair groupoid injective | holds | none |
| 7 | `[[Γ\|X]]` subgroup, own full group; Γ not full | `ℤ/2` on 4 points by `(1 2)(3 4)` | 4 elements `(ℤ/2)²`; Γ has 2 | holds | none |
| 8 | `[[Γ⋉X]]` onto `[[Γ\|X]]_c`; kernel ⇔ `int Fix(g)=∅` | same action; `ℤ/2` trivially on a point | 4 full bisections ↦ 4 permutations; point: `{g}×Fix(g)` open, kernel `ℤ/2` | holds | none |
| 9 | topological amenability is D6's for `Γ⋉X` | arrow `(g,x)`, fibre `(h,h⁻¹x)↦h` | `(g,x)(h,h⁻¹x)=(gh,h⁻¹x)↦gh`; `γ_*m^x−m^(gx)=g·m(x)−m(gx)` | holds | none |
| 10 | ℓ¹ and pointwise topologies agree on `Prob(Γ)` | `δ_n` in `ℓ¹(ℤ)`; `m_i→m` pointwise in Prob | `δ_n→0∉Prob`; finite F with tail of m `<ε` gives `‖m_i−m‖₁<3ε` eventually | holds | none |
| 11 | `L²(G,A)`: adjoint of left multiplication, `α̃_g` | substitution `s↦gs` | `⟨α̃_gξ,α̃_gη⟩=α_g(∫ξ(s)*η(s)dμ)`; `⟨aξ,η⟩=⟨ξ,a*η⟩`; `α̃_g(aξb)=α_g(a)α̃_gξα_g(b)` | holds | none |
| 12 | amenable action: definition, independence of μ | Buss–Echterhoff–Willett Remark 4.2 | equivalent both ways (C01); `‖c^(−1/2)ζ‖²` for `cμ` equals `‖ζ‖²` for μ | holds | C01 |
| 13 | amenable G ⇒ every action amenable | `ζ=ηe` | `⟨ζ,ζ⟩=e²`; `(ζ−α̃_gζ)a=(η−λ_gη)ea+λ_gη(ea−α_g(e)a)`; `‖a−α_g(e)a‖=‖α_(g⁻¹)a−eα_(g⁻¹)a‖`; orbit continuity is a field of `TauCeti.CStarAction` | holds | none |
| 14 | `C₀(X)` amenable ⇔ X topologically amenable | both directions | `Σ_hm_i(x)(h)=1`, `m_i≥0` from `‖ζ‖₂≤1`; `u−v=(ζ−α̃_gζ)(·)(gx)`; converse: ε (square roots) + ε + ε (two tails) = 3ε | holds | none |
| 15 | Check: translation on `c₀(Γ)` | `Γ=ℤ`, `g=1`, `F={−n..n}` | `α_g(δ_(g⁻¹h))=δ_h`; `F△gF={−n,n+1}`, `sup\|a\|→0`; `g·δ_x=δ_(gx)` | holds | none |
| 16 | Check: ℤ on compact X | `g=1`, `n=3` | `(1+F_3)△F_3={0,4}`, `2/4=2\|g\|/(n+1)` | holds | none |
| 17 | Checks: `A=ℂ`; unital A | `ζ_i=0`; `ζ_i=η_i1` | `⟨0,0⟩a=0≠a`; `‖(ζ_i−α̃_gζ_i)a‖₂=‖η_i−λ_gη_i‖₂‖a‖` | holds | none |
| 18 | Scope sentence (changed) | its two readings | one excludes the full groups of non-Hausdorff ample groupoids, against §D6.FullGroups | ambiguous | C02 |
| 19 | Saddle flow (sampled, untouched) | `(1,1)`, `(−1,−1)`, `(1,−2)`; `{x>0,\|xy\|<ε}` | `xy=1` twice, orbits `u>0`, `u<0`; set is saturated, open, misses origin; Williams Example 3.32, pp. 96–97 | holds | none |
| 20 | D5.Fields (sampled, untouched) | Williams Theorem E.17 | separable H, second-countable LCH X, finite Borel μ; p. 405 by the source's own back-reference | holds | none |
| 21 | Concrete Cuntz families (sampled, untouched) | `n=2`, `b_3`; shift family | `S_0*b_3=0`, `S_1*b_3=b_1`, `S_1b_1=b_3`; `S_1*S_0=S_1*≠0` | holds | none |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §D6.FullGroups | LieGroupoidsPoisson §G0.0 | yes, main | yes: continuous source, target, unit, inverse, multiplication; restriction to a subset of objects; no Hausdorff hypothesis | `s∘u=id` makes the unit map an embedding |
| §D6.FullGroups | VonNeumannAlgebras §11.15 | yes, main | yes: the full group `[R]` modulo null sets | named as a different object, not a need |
| §D6.AmenableActions | AmenableGroups §2.4 | yes, main | yes: discrete G amenable iff a left-invariant finitely additive probability on all subsets | third Check |
| §D6.AmenableActions | AmenableGroups §3.5 | yes, main | yes: the free group on two generators, not amenable | third Check |
| §§D6.FullGroups, D6.AmenableActions | D2, D5, D6 of this roadmap | yes | D2: P₁, P₂, standard `L²(G,A)`; D5: arrows `(g,x):x→gx`, reductions; D6: effectiveness, groupoid amenability | conventions agree (rows 6, 9) |

- Downstream use: for an effective action of a countable Γ on a second-countable locally compact
  Hausdorff totally disconnected X, `σ↦θ_σ` is an isomorphism `[[Γ⋉X]]≅[[Γ|X]]_c`. Five clauses:
  `Γ⋉X` → D5; ample and `[[·]]` → §D6.FullGroups; `[[Γ|X]]_c` → §D6.FullGroups; `θ` →
  §D6.FullGroups with Mathlib's group on `Homeomorph`; effective → D6.
- Source locators checked against the text: 2 in the seeded sample (williams-cpcsa-draft31 line
  6178, Example 3.32, pp. 96–97; line 23776, Theorem E.17, p. 405). The change adds none. Read for
  C01: sims-groupoids2017 lines 456, 464, 529, 532; Buss–Echterhoff–Willett Definition 4.1,
  Remark 4.2, Theorem 1.6 and Nekrashevych Definitions 2.1–2.3 on arXiv.
- Library declarations opened at the pins: 11. Mathlib `IsLocalHomeomorph`
  (Topology/IsLocalHomeomorph.lean), the `ZeroDimensionalSpace` instance for T2 totally
  disconnected weakly locally compact spaces (Topology/Separation/Regular.lean),
  `isTopologicalBasis_isClopen` (Topology/InductiveDimension/Classes.lean), the group on
  `Homeomorph` (Topology/Homeomorph/Defs.lean), `exists_continuous_one_zero_of_isCompact`
  (Topology/UrysohnsLemma.lean; it gives compact support and values in `[0,1]`),
  `CStarAlgebra.approximateUnit` (Analysis/CStarAlgebra/ApproximateUnit.lean), `lp`,
  `ZeroAtInftyContinuousMap`; Tau Ceti `TauCeti.CStarAction` with its field `continuous_orbit`
  (Analysis/CStarAlgebra/Action/Basic.lean), `TauCeti.amenable_iff_exists_invariantContent`
  (GroupTheory/Amenable/Content.lean), `TauCeti.not_amenable_freeGroup`
  (GroupTheory/Amenable/FreeGroup.lean).
- Cross-roadmap citations resolved: 4, on main; the three supplier READMEs in this branch equal
  main's.
- Record: against the README at the merge base the head adds two headings and removes none; the
  13 deleted lines are reworded sentences, all read above. No layer, item or id is removed or
  renumbered.
- Dependency check: `depcheck: 27 roadmaps, 118 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:`
  line.
- Automatic checks: all passed at this head. `Suggested.lean` is unchanged since the merge base;
  `lake env lean` exits 0 with 18 `declaration uses sorry` warnings and nothing else. The change
  adds no Lean name and no headline theorem (it adds definitions with targets that support them),
  so no signature or one-tactic probe was needed.
- Ownership: topological full groups, ample groupoids, topological amenability and amenable
  actions on C\*-algebras have no other owner on main or in the open pull requests searched. The
  other open pull request touching this folder merges cleanly with this one.

Overlap check: read OperatorKTheory, VonNeumannAlgebras, AmenableTracesOnCStarAlgebras and
HilbertModules; nothing shared. VonNeumannAlgebras §11.15 owns the measured full group `[R]`,
which §D6.FullGroups names as a different object.

Source independence: changed passages only; 6 passages compared with 3 sources
(sims-groupoids2017 Definitions 2.3.1, 2.4.1, Lemmas 2.3.2, 2.4.2; Buss–Echterhoff–Willett
Definition 4.1, Remark 4.2; Nekrashevych Definitions 2.1, 2.3), none shared beyond forced
formulas; largest share williams-cpcsa-draft31, about 34 of about 80 locators; contents not
compared, no layer being added, removed or reordered.

Research link: D5–D6 state the groupoid equivalence and étale ideal theory of Muhly–Williams
(2008), Sims–Williams (2012) and Takeishi (2014), the README's sources. The new sections define
the topological full groups of Nekrashevych (arXiv 2015) and the amenable actions that
Buss–Echterhoff–Willett (arXiv 2020) characterise. Rests on the README and the arXiv texts read.

## Not verifiable

- The seeded "Concrete Cuntz families" target cites Cuntz 1977, §1, recorded as uncertified and
  not readable; the target was checked by computation only (row 21).

## Source issues

- none

## For the human reviewers

- none
