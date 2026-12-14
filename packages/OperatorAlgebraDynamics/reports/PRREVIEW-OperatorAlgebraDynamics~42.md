# Review of OperatorAlgebraDynamics (pull request #6303 at ca3a4ca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 329 changed lines since `c5d46a6`. The change
adds the étale definition to D6 and the sections §D6.FullGroups and §D6.AmenableActions, and
updates the overview, the Conventions, Scope, consumers and supplier contracts to match. Every
statement, proof route and Check in that text was recomputed and holds. That includes the
non-Hausdorff example, the comparison with D6's groupoid amenability and the equivalence on
`C₀(X)`. Every supplier citation resolves on main. The dependency check is clean, and
`Suggested.lean` (unchanged) elaborates with `sorry` warnings only. Accepted with three small
corrections and no format notes: the new sections cite no source, one Scope sentence can be read
as excluding what §D6.FullGroups adds, and the description's list of open points omits this
folder's new targets. Nothing is left for a human to decide.

## C01 — The two new D6 sections and the new étale paragraph of D6 cite no source

The rest of D6 places a locator at each claim (Sims, Renault, Takeishi), but the added text has
none. A reader who wants to know whether the notion called "amenable" in §D6.AmenableActions is
the literature's has to work that out alone. The four displayed conditions are not
Anantharaman-Delaroche's definition. They rewrite the quasi-central approximation property (QAP)
of Buss–Echterhoff–Willett, *Amenability and weak containment for actions of locally compact
groups on C\*-algebras* (arXiv:2003.03469), Remark 4.2. That remark asks for `⟨ζ_i,α̃_gζ_i⟩_A→1`
strictly, uniformly on compact sets, where the README asks for `⟨ζ_i,ζ_i⟩_A a→a` together with
the fourth condition. The two forms are equivalent: expand `‖(ζ−α̃_gζ)a‖₂²` in one direction, and
write `⟨ζ,α̃_gζ⟩a−a=⟨ζ,(α̃_gζ−ζ)a⟩+(⟨ζ,ζ⟩a−a)` in the other. The equivalence of the QAP with
amenability is a theorem of Ozawa–Suzuki, recorded as Buss–Echterhoff–Willett, Theorem 1.6.

A citation at each place would settle this:
- Sims (the notes already cited), Definition 2.4.1 and Lemma 2.4.2, p. 12, for the étale
  definition and the openness of `G⁰`;
- Sims, Lemma 2.3.2, p. 11, for "`G⁰` closed exactly when G is Hausdorff", whose Definition
  2.3.1 assumes, like §D6.FullGroups, a Hausdorff unit space;
- Nekrashevych, *Simple groups of dynamical origin* (arXiv:1511.08241), Definition 2.3, for the
  full group as a set of bisections rather than of homeomorphisms;
- Buss–Echterhoff–Willett, Remark 4.2 and Theorem 1.6, with a sentence that the definition is the
  QAP in an equivalent form.

The new works would also need References entries.

## C02 — The new Scope sentence can be read as putting the full groups of §D6.FullGroups outside the roadmap

In Scope and ownership, lines 4037–4040, the sentence reads: "Non-Hausdorff groupoids, beyond the
étale groupoids with locally compact Hausdorff unit space of §D6.FullGroups, their bisections and
the topological full groups of the ample ones, groupoid primitive-ideal classification and
interacting continuum gases are outside this roadmap". Read as a list, "their bisections and the
topological full groups of the ample ones" is one of the excluded items, which contradicts
§D6.FullGroups. A wording that admits one reading only: "Non-Hausdorff groupoids are outside this
roadmap, except for the étale ones with locally compact Hausdorff unit space, their bisections
and the topological full groups of the ample ones (§D6.FullGroups); so are groupoid
primitive-ideal classification and interacting continuum gases."

## C03 — The description does not list the targets this folder gains

The description says that the theorems the new definitions rely on "are stated as targets, listed
under the open points". The first open point lists such targets for four other roadmaps but none
for OperatorAlgebraDynamics. Yet the change adds eleven "Prove that" targets here: one in D6's
étale paragraph, six in §D6.FullGroups and four in §D6.AmenableActions. Among them are "ample
exactly when `G⁰` is totally disconnected", "`σ↦θ_σ` is injective exactly when G is effective"
and "the action on `C₀(X)` is amenable exactly when the action on X is topologically amenable".
A reader of the description cannot tell that this folder gains theorems as well as definitions.
Add to the first open point: "OperatorAlgebraDynamics D6 (the unit space of an étale groupoid is
open, and closed when G is Hausdorff), §D6.FullGroups (Hausdorffness, ampleness, the directed
union, the kernel of `σ↦θ_σ`, the full group of a transformation groupoid) and
§D6.AmenableActions (the comparison with D6's groupoid amenability, permanence, actions of
amenable groups, the equivalence on `C₀(X)`)".

## Verified sound

The previous review of this folder had no open finding, so none needed checking for repair.

### Adversarial table

| # | Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|---|
| 1 | D6: étale; `G⁰` open, closed; range fibres discrete (changed) | pair groupoid of 3 points; full shift with subspace topology (D6 Check) | diagonal clopen, singletons are bisections; subspace topology: unit `(0^∞,0,0^∞)` is a limit of non-units, so not étale, consistent | holds | none |
| 2 | `G⁰` closed ⇔ G Hausdorff (§D6.FullGroups) | `X∪{γ}`, `X={0}∪{1/n}`; pair groupoid | γ lies in the closure of `G⁰` and cannot be separated from 0; diagonal closed, Hausdorff | holds | C01 locator |
| 3 | product of compact open bisections is compact open | `X_γX_γ`; `σ_πσ_ρ` | `γγ=0`, `(1/n)(1/n)=1/n`, so `X_γX_γ=X`; `(π(y),y)(ρ(x),x)` at `y=ρ(x)` equals `(πρ(x),x)` | holds | none |
| 4 | ample ⇔ `G⁰` totally disconnected | `ℤ⋉𝕋`; full-shift groupoid; `X={0}∪{1/n}` | 𝕋 has only ∅, 𝕋 compact open: not ample; Cantor set: ample; basis `{γ}∪{1/n≥N}` | holds | none |
| 5 | `[[G]]` = directed union of `[[G\|_K]]` | pair groupoid of ℕ | `[[G\|_K]]=Sym(K)`, K finite; union = finitary permutations, countable; all graphs: 2^ℵ₀ open full bisections, excluded | holds | none |
| 6 | `σ↦θ_σ` homomorphism; kernel; injective ⇔ effective | one-unit H; pair groupoid; `X∪{γ}` | Mathlib `f*g=g.trans f` gives `θ_(στ)=θ_σ∘θ_τ`; kernel H; injective; `V⊔{1/n:n<N}=X_γ` | holds | none |
| 7 | `[[Γ\|X]]` subgroup, own full group | `ℤ/2` on four points by `(1 2)(3 4)` | four elements; `(1 2)(3 4)·(1 2)=(3 4)`; Γ of order 2 not full | holds | none |
| 8 | `[[Γ⋉X]]` onto `[[Γ\|X]]_c`; kernel ⇔ `int Fix(g)=∅` | same action; `ℤ/2` trivially on a point | 4 full bisections ↦ 4 permutations, injective; point: `Fix(g)` open, kernel `≅ℤ/2` | holds | none |
| 9 | topological amenability = D6's for `Γ⋉X` | arrow `(g,x)`; Γ on Γ | `(g,x)(h,h⁻¹x)=(gh,h⁻¹x)↦gh`: left translation; `m(x)=δ_x` gives difference 0 | holds | none |
| 10 | ℓ¹ topology = pointwise topology on `Prob(Γ)` | `δ_n` in `ℓ¹(ℤ)` | `δ_n→0` pointwise, `0∉Prob`; on Prob, tails `<ε` give `‖m_i−m‖₁<3ε` | holds | none |
| 11 | module facts for `L²(G,A)`, `α̃_g` | substitution `s=gt` | `⟨α̃_gξ,α̃_gη⟩=α_g∫ξ(t)*η(t)dμ(t)`; `⟨aξ,η⟩=⟨ξ,a*η⟩`; `α̃_g(aξb)=α_g(a)α̃_gξα_g(b)` | holds | none |
| 12 | definition of an amenable action; independence of μ | against the QAP of Buss–Echterhoff–Willett, Remark 4.2 | equivalent both ways (C01); `‖c^(−1/2)ζ‖²` for `cμ` equals `‖ζ‖²` for μ | holds | C01 |
| 13 | amenable G ⇒ every action amenable | `ζ=ηe` | `(ζ−α̃_gζ)a=(η−λ_gη)ea+λ_gη(ea−α_g(e)a)`; `‖a−α_g(e)a‖=‖α_(g⁻¹)(a)−eα_(g⁻¹)(a)‖` | holds | none |
| 14 | `C₀(X)` amenable ⇔ topologically amenable | both directions | `Σ_h m_i(x)(h)=1`; `Σ\|\|u\|²−\|v\|²\|≤2‖u−v‖₂`; converse `ε+ε+ε=3ε` | holds | none |
| 15 | Check: translation action on `c₀(Γ)` | `Γ=ℤ`, `g=1`, `F={−n..n}` against `{0..n}` | `F△gF={−n,n+1}`, value `→0`; for `{0..n}` the value `\|a(0)\|` stays, so F must exhaust Γ, as stated | holds | none |
| 16 | Check: ℤ on compact X | `g=1`, `n=3` | `F_3△(1+F_3)={0,4}`, `2/4=2\|g\|/(n+1)` | holds | none |
| 17 | Check: `A=ℂ`, net `ζ_i=0` | `F₂` | conditions 1, 3, 4 hold, `⟨0,0⟩a=0≠a` | holds | none |
| 18 | Scope sentence (changed) | its two readings | one keeps the full groups of non-Hausdorff ample groupoids in scope, the other excludes them, against §D6.FullGroups | ambiguous | C02 |
| 19 | Saddle flow (sampled, untouched) | `(1,1)`, `(−1,−1)`, `(1,−2)` | `xy=1` twice, orbits `{u>0}`, `{u<0}`; `(1,−2)` has orbit `{(u,−2/u):u>0}` | holds | none |
| 20 | D5.Fields (sampled, untouched) | Williams, Theorem E.17 | separable H, second-countable LC X, finite μ; printed p. 405, matching the source's own back-reference | holds | none |
| 21 | Concrete Cuntz families (sampled, untouched) | `n=2`, `b_3` | `S_0*b_3=0`, `S_1*b_3=b_1`, sum of projections gives `b_3`; shift family `S_1*S_0≠0` | holds | none |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §D6.FullGroups | LieGroupoidsPoisson §G0.0 | yes, main, "G0.0 Topological groupoids" | yes: continuous structure maps, no Hausdorff hypothesis, restriction to a subset of objects | `s∘u=id` makes the unit map an embedding, so identifying `G⁰` with identity arrows is a homeomorphism |
| §D6.FullGroups | VonNeumannAlgebras §11.15 | yes, main, "11.15 Measured equivalence relations and full groups" | yes: the full group `[R]` modulo null sets | cited as a different object, not as a need |
| §D6.AmenableActions | AmenableGroups §2.4 | yes, main | yes: a discrete group is amenable iff there is an invariant finitely additive probability on its subsets | used by the third Check |
| §D6.AmenableActions | AmenableGroups §3.5 | yes, main | yes: `F₂` is paradoxical and not amenable (`TauCeti.not_amenable_freeGroup`) | used by the third Check |
| §§D6.FullGroups, D6.AmenableActions | D2, D5, D6 of this roadmap | yes | D2: P₁, P₂ and the standard `L²(G,A)`; D5: arrows `(g,x):x→gx`; D6: effectiveness, groupoid amenability | conventions agree |

- Downstream use: for an effective action of a countable Γ on a second-countable LC Hausdorff
  totally disconnected X, `σ↦θ_σ` gives `[[Γ⋉X]]≅[[Γ|X]]_c`. Five clauses: `Γ⋉X` → D5; ample
  and `[[·]]` → §D6.FullGroups; `[[Γ|X]]_c` → §D6.FullGroups; `θ` → §D6.FullGroups with Mathlib
  `Homeomorph`'s group; effective → D6.
- Source locators checked: 1 in the changed region and the seeded sample (Williams Theorem E.17,
  p. 405). The change adds no locator. Sims 2017 Definitions 2.3.1, 2.4.1 and Lemmas 2.3.2, 2.4.2
  were read against the new text; Buss–Echterhoff–Willett Definition 4.1, Remark 4.2 and Theorem
  1.6, and Nekrashevych Definitions 2.1–2.3, were read on arXiv.
- Library declarations opened at the pins: 12, all present. They are `IsLocalHomeomorph`
  (Topology/IsLocalHomeomorph.lean:165), `TotallyDisconnectedSpace`
  (Topology/Connected/TotallyDisconnected.lean:54), the `ZeroDimensionalSpace` instance for T2,
  totally disconnected, weakly locally compact spaces (Topology/Separation/Regular.lean:907),
  `isTopologicalBasis_isClopen` (Topology/InductiveDimension/Classes.lean:130), `IsClopen`
  (Topology/Defs/Basic.lean:111), and `Homeomorph` with its group, where `mul f g = g.trans f`
  (Topology/Homeomorph/Defs.lean:43, 170). The rest are `lp` (Analysis/Normed/Lp/lpSpace.lean:378),
  `ZeroAtInftyContinuousMap` (Topology/ContinuousMap/ZeroAtInfty.lean:45),
  `exists_continuous_one_zero_of_isCompact` (Topology/UrysohnsLemma.lean:405),
  `CStarAlgebra.approximateUnit` (Analysis/CStarAlgebra/ApproximateUnit.lean:217), and Tau Ceti's
  `TauCeti.CStarAction` (Analysis/CStarAlgebra/Action/Basic.lean:41) and `TauCeti.Amenable`
  (GroupTheory/Amenable/Basic.lean:216).
- Cross-roadmap citations resolved: 4 (LieGroupoidsPoisson §G0.0, VonNeumannAlgebras §11.15,
  AmenableGroups §§2.4 and 3.5), all on main at c50442c.
- Record: the README at the merge base and at the head have the same headings except for the two
  added sections. No layer, item or id is removed or renumbered; the 13 deleted lines are reworded
  sentences and are all reviewed above.
- Dependency check: `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`. No UPWARD, CYCLE or
  `moved:` line.
- Gate re-run at this head: every counter 0 except the check for changes outside the folder,
  which lists only the other roadmap folders this pull request revises. `Suggested.lean` is unchanged since the merge
  base. `lake env lean` exits 0 with 18 `declaration uses sorry` warnings and nothing else. The
  change adds no Lean name and no headline theorem, so the previous signature comparison and
  one-tactic probe stand.
- Ownership: searched on main and in the open pull requests for topological full groups, ample
  groupoids, topological amenability, amenable actions on C\*-algebras and the QAP. No other owner
  was found. The "amenable actions" of ClassicalErgodicTheory are actions of amenable groups, a
  different notion.

Overlap check: read OperatorKTheory, VonNeumannAlgebras, AmenableTracesOnCStarAlgebras and
HilbertModules. Nothing is shared: VonNeumannAlgebras §11.15 owns the measured full group `[R]`,
which §D6.FullGroups names as a different object; none of the four mentions bisections,
topological full groups or topological amenability.

Source independence: changed passages only. Six passages were compared with three sources:
sims-groupoids2017 (Definitions 2.3.1, 2.4.1, Lemmas 2.3.2, 2.4.2), Buss–Echterhoff–Willett
(Definition 4.1, Remark 4.2) and Nekrashevych (Definitions 2.1, 2.3). The routes and wording
differ, and nothing is shared beyond forced formulas. The largest share of locators is
williams-cpcsa-draft31, about 34 of about 80. Contents were not compared, since no layer was
added, removed or reordered.

Research link: D5–D6 state the groupoid equivalence and étale ideal theory of Muhly–Williams
(2008), Sims–Williams (2012) and Takeishi (2014), the README's sources. The new sections define
Nekrashevych's (2019) topological full groups and the amenable actions Buss–Echterhoff–Willett
(2022) characterise. This rests on the README and the arXiv texts read.

## Not verifiable

- The seeded "Concrete Cuntz families" target cites Cuntz 1977, §1, which is recorded as
  uncertified and was not read; it was checked by computation only (row 21).

Automatic checks set aside as false positives: the check for changes outside the folder, run on
this folder alone, reported the ten other roadmap folders this pull request revises. Each of them
has its own review.

## Source issues

- none

## For the human reviewers

- none
