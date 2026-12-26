# Review of ModularFunctorsAndAnomalyReconstruction (pull request #6794 at bbe1e28)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings. The four findings of the previous review are repaired in the text (the `D^(−g)` normalisation with its torus Check, the nondegeneracy hypothesis with `Rep(ℤ/2)` and `sVec` as controls, the semion cited from ConcreteFusionCategories), but the repair of the centre comparison now closes a circle: §3.5 needs TuraevViroCentreComparison §0.2, which at its open head is defined as the specialisation of §§3.1–3.4 of this roadmap, so neither roadmap can merge first and the isomorphism §3.5 asks for is between a functor and itself. Second, §0.0 asks for three laws of the inertia index that WrappedFukayaCategoriesDictionary §9.4 already states. There are seven small corrections (mostly source locators that point at the wrong numbered item) and three format notes, none blocking. For the human reviewers: the journal venues of three of the four primary sources could again not be confirmed on a publisher's page.

## R01 (P1) — §3.5 and TuraevViroCentreComparison §0.2 need each other, and the comparison §3.5 asks for is the identity

While §3.5 stands, this roadmap cannot merge before TuraevViroCentreComparison and that roadmap cannot merge before this one; an implementer of §3.5 is also asked to construct an isomorphism that has no content.

§3.5 (line 437) has "*Needs:* §3.4; TauCetiRoadmap.TuraevViroCentreComparison §0.2", and the contracts section has "From TuraevViroCentreComparison". At the head of the open pull request that adds TuraevViroCentreComparison (pull request 6718, README §0.2), that section reads: use the surgery functor of ModularFunctorsAndAnomalyReconstruction §§2.3, 3.1–3.4, specialise the modular category to `Z(C)` and the rank to `D`, prove `κ = 1`, and apply the descent; "This constructs the specified τ_Z without a second surgery functor". Its Needs line cites "ModularFunctorsAndAnomalyReconstruction §§2.2–2.3, 3.1–3.4" and its scope says this roadmap owns the surgery functor and the descent. So the "anomaly-free centre surgery functor of TuraevViroCentreComparison §0.2" is, by definition, the descended functor of §3.4 at `Z(C)`: the "monoidal natural isomorphism" of §3.5 is the identity, and the sentence of §3.4 (line 413) "an independently supplied centre functor" is not true of that head. The section-level graph is acyclic (§3.5 sits after §3.4), but the roadmap-level one is not: each README cites a roadmap that is not on main.

The smallest change that breaks the circle on this side: withdraw the citation. Drop TuraevViroCentreComparison from the Needs line of §3.5 and remove the subsection "From TuraevViroCentreComparison"; state in §3.5 only what this roadmap proves in its own words (for a modular category with `κ = 1`, the descended functor of §3.4 is a symmetric monoidal functor on the ordinary coupon-decorated graph-bordism category, compatible with sewing, and closed values are `τ`), change "independently supplied" in §3.4, and name TuraevViroCentreComparison in "Scope and ownership" as the consumer that specialises §§3.1–3.4 to centres. The second finding of the previous review suggested the citation as one of two options; with the other roadmap now consuming this one, the other option is the one that works.

## R02 (P2) — §0.0 asks to prove invariance, direct-sum additivity and sign reversal of the inertia index, which WrappedFukayaCategoriesDictionary §9.4 already states

§0.0 (lines 74–78) says "Prove the rational-to-real scalar-extension comparison …, invariance under symplectic isomorphisms, direct-sum additivity and reversal `τ_(−ω)(λ₁,λ₂,λ₃)=−τ_ω(λ₁,λ₂,λ₃)`", and then "consume the supplier's alternating, equal-entry vanishing and four-term identity". The first bullet of WrappedFukayaCategoriesDictionary §9.4 (on main) is: `τ` is invariant under linear symplectic isomorphisms, additive under direct sums, and changes sign with `σ`. The three laws would have two owners, and the contracts paragraph "Section 0.0 owns only the comparison, rational extension, normalized group cocycle and weighted-cobordism specialization" already says they are not this roadmap's.

Move the three laws into the "consume" sentence, and keep as targets here the rational-to-real comparison, the cocycle `c(f,g)=τ(L,fL,fgL)`, the central extension and the cobordism weights.

## C01 — Four Source lines cite Andersen–Petersen items that are about something else

Read against arXiv:1602.04907v2: Definition 9.0.1 is the definition of quasi-isomorphism and Theorem 9.0.1 the independence of the `q_i` up to quasi-isomorphism, whose proof contains exactly the equations of §4.2 (`γ(i) = 1/(α(i)α(i*)f_i)` and `(α(i)α(i*))² f_i f_(i*) = 1`). Theorem 5.3.1 is the main theorem (the functor satisfies Walker's axioms). Definitions 1.0.1–1.0.2 are the label characters of §4.5. So:

- §3.2 (line 383) cites "Definition 9.0.1 and Theorem 9.0.1" for the cobordism maps and the factor `D^(1−g)∏d_(a_h)`; these are in §7.2.2 (the pairing, the map `j` and the map `η`).
- §4.2 (line 476) cites "Theorem 5.3.1 and its scalar-root proof"; it is Definition 9.0.1 and Theorem 9.0.1 with its proof.
- §1.2 (line 218) cites Theorem 5.3.1 for the sewing quasi-isomorphism; it is Definition 9.0.1.
- §2.1 (line 262) cites Definitions 1.0.1–1.0.2 for the categorical input; the source's input is its §2 (which refers to Turaev, Chapter II) and the isomorphisms `q_i` are its equation (1).

The References entry lists the same numbers and needs §7.2.2 added.

## C02 — Three Andersen–Ueno locators are off by one item

In §5.4 (lines 615 and 634) the coordinate formula for `S(λ)` is Theorem 1.2 of the source; Theorem 3.1 there is the statement that the basic data under A and B determine the functor. In §0.1 (line 153) the composition law with its signature term is Definition 2.5, outside the cited "Definitions 2.1–2.4". In §5.1 (line 569) the statement that genus-zero spaces, F and the `S(λ)` determine the functor is Definition 3.1 with Lemma 3.1; the source gives no proof of Lemma 3.1 and refers to Walker's notes, so it is worth saying in §5.1 that the route through the Lego–Teichmüller complex is this roadmap's own.

## C03 — The symbol μ in §0.1 and §2.5, and "the W-model convention" of §0.0, are not defined

§0.0 defines `τ`; the composition law of §0.1 (line 137) and the transition map of §2.5 (line 327) use `μ`, and §0.0 (line 84) promises "the equality with the W-model convention used below" without saying what that convention is. A reader cannot tell whether a sign is hidden between `τ` and `μ`. For the Maslov index of Gilmer–Masbaum §2 (the signature of `(a₁+a₂)⊙(b₁+b₂)=a₂·b₁` on `(λ₁+λ₂)∩λ₃`) there is none on the two triples I computed, with `ω(e₀,e₁)=1`: on `(ℝe₀, ℝe₁, ℝ(e₀+e₁))` both give `−1`, on `(ℝe₀, ℝ(e₀+e₁), ℝe₁)` both give `+1`. Say in §0.0 that `μ` denotes that index and that the target is `μ = τ`, or write `τ` throughout.

## C04 — Nothing in §0.0 uses CotangentLagrangian §2.3

The Needs line of §0.0 (line 115) and the contracts paragraph cite CotangentLagrangian §2.3 "for symplectic orthogonals, Lagrangian subspaces and transport". That section is about smooth maps whose tangent images are isotropic, coisotropic or Lagrangian in a manifold with a nondegenerate two-form; §0.0 only uses Lagrangian subspaces of a symplectic vector space, which is Tau Ceti's `TauCeti.SymplecticForm.IsLagrangian` (in `TauCeti/Geometry/Symplectic/Lagrangian/Basic.lean`), already named by WrappedFukayaCategoriesDictionary §9.4. The edge makes §0.0 wait for a section it does not use; name the declaration and drop the edge.

## C05 — §0.2 never asks for the proof that `q*⁻¹(n*L)` is Lagrangian

§0.2 (line 162) says "the new Lagrangian is q*⁻¹(n*L)". GeometricTopology §1.7.3, as this pull request writes it, says the consumer "constructs q*⁻¹(n*L), proves its Lagrangian property from its duality suppliers". No sentence of §0.2 states that target, and its Needs line names no duality supplier. Add "prove that it is Lagrangian" (for sewing two points of one component the seam class is the new generator; the Check's sphere-to-torus case is the test) and cite what it rests on.

## C06 — `metadata.toml` has no `core = true`

The file holds `topic = "math.QA"` only. The roadmap builds topology and tensor-category algebra, and its `math.QA` suppliers on main (PivotalSpherical, BraidedFusionAndModularData, ConcreteFusionCategories) carry the key; without it no self-directed work reaches this roadmap.

## C07 — The description says the open suppliers merge first, which the head makes impossible for one of them

"Depends on the open supplier roadmaps named above" and "The declared open suppliers still merge first" name TuraevViroCentreComparison, whose head cites this roadmap (R01). After the repair of R01 the text would read: depends on ReshetikhinTuraevSurgeryInvariants only; TuraevViroCentreComparison is a consumer. In §3.5 "the descended functor of §3.3" should read §3.4.

## N01 — Form of two Needs lines

In §2.3 (line 300) "GeometricTopology §§9.1; GeometricTopology §1.1 supplies collars" has a double sign before one section, a remark inside the Needs paragraph and the roadmap named without the prefix the other lines use; "TauCetiRoadmap.GeometricTopology §§1.1 and 9.1" says the same.

## N02 — A Check that pins the sign of the Wall comparison

"signature(W)=τ_Σ(λ₁,λ₂,λ₃), with no extra minus sign" (Gilmer–Masbaum (15)) has no Check; the wrong orientation of `W` or the reversed cyclic order gives the opposite sign. A two-line witness: on the torus with meridians `a`, `b`, `a+b` and `a·b=1`, `q = st − tu − us` has determinant `1/4` and trace `0`, so `τ = −1`.

## N03 — Wording, and names

"Weight-zero surgery on a +1-framed unknot has weight +1" (line 122) would read better as: surgery on `S³` of weight 0 along a link `L` has weight `σ(L)`, here `+1` (Gilmer–Masbaum Lemma 2.2). None of the eleven names of `Suggested.lean` occurs in the README.

## Questions for the author

- §5.2 normalises the annihilating form by `S_(0,i)/S_(0,0)`, a torus quantity, and §5.3 then asks to prove that `C` and the `c_i` are determined by genus-zero data. Rescaling the form in label `i` by a unit multiplies the curve operator and the row of `C` by it and divides `c_i` by it, so the product `c_i·Z(γ,i)` is unchanged; is that invariant statement what §5.3 means, or is `S_(0,i)/S_(0,0)` to be identified with a genus-zero quantity first? I did not follow the source's §7 to the end to decide.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions κ, τ(S³) | semion `d=(1,1)`, `θ=(1,i)`; Vec | Δ₊=1+i, Δ₋=1−i, product 2=D², κ=(1+i)/√2; Vec κ=1 | agrees with AP (13): Δ^σ D^(−σ−m−1)=D^(−m−1)κ^(−σ), Δ=Δ₋ | none |
| 0.0 inertia laws | supplier §9.4 bullet 1 | invariance, additivity, sign with σ all stated there | owned twice | R02 |
| 0.0 gluing weight | GM (1) | `w+w′−μ_Σ(λ_M(Σ),λ(Σ),λ_M′(Σ̄))` | same formula | none |
| 0.0 cocycle `c(f,g)=τ(L,fL,fgL)` | f=1; g=1; four-term on (L,fL,fgL,fghL) | 0; 0; `c(f,g)+c(fg,h)=c(g,h)+c(f,gh)` | normalised 2-cocycle | none |
| 0.0 Wall comparison | GM (15); torus triple a, b, a+b | Sign(U)=μ, no minus; τ=−1 | supported; sign has no Check | N02 |
| 0.0/0.1/2.5 μ versus τ | two triples in ℝ² | −1/−1 and +1/+1 | agree; μ undefined in text | C03 |
| 0.1 composition | all Lagrangians equal; against GM (2) | 0; `−μ((gf)L₁,gL₂,L₃)=+μ(L₃,gL₂,(gf)L₁)` | matches AU Def. 2.5 and §0.0 cylinders | C02 (locator) |
| 0.2 sewn Lagrangian | S² two points → torus | annulus rank 1, capped 0, torus Lagrangian = seam | true; Lagrangian proof not a target | C05 |
| 1.1 axioms | AU MF1–MF5, AP Def. 4.1.1 | ∅→K; one point K iff vacuum; two points K iff dual | matches | none |
| 2.1 input | Rep(ℤ/2); sVec; semion | S singular, Δ₊Δ₋=4≠2; Δ±=0; S=[[1,1],[1,−1]] invertible | hypothesis now stated; locator wrong | C01 |
| 2.2 Ψ(t) | g=0 no marks; torus | Hom(𝟙,𝟙)=K; rank \|I\| | AP §7.2.1 | none |
| 2.3 relative surgery | supplier §2.1 relative theorem (links only) | coupons and boundary handlebodies are added here | consistent with supplier scope | none |
| 2.4 sewing block | AP Lemmas 5.1.1–5.1.2, Def. 5.2.1 | `ḟ`, `h_α`, then gluing | matches | none |
| 2.5 transition, Z([f],s) | f=g | exponent μ(f*L,L,f*L)=0; AP: `(DΔ⁻¹)^(−μ)E(g⁻¹f)`, `(Δ⁻¹D)^s` | κ=D/Δ₋, matches | none |
| 3.2 handle factor | g=0; g=1 | D; d_a; AP §7.2.2 η=D^(1−g)dim(i) | true; locator wrong | C01 |
| 3.3 closed formula | S³ weight 0; (S³)_L weight σ(L) | D⁻¹; κ^σ·D^(−m−1)κ^(−σ)F=D^(−m−1)F | consistent with GM Lemma 2.2 | none |
| 3.5 centre comparison | other roadmap's §0.0–0.2 at its head | its τ_Z := §3.4's descent at Z(C) | identity; circular | R01 |
| 4.1 duality | AP Def. 11.0.2, Thm 11.2.1 | same- and different-component factors | supported | none |
| 4.2 gauge | AP Thm 9.0.1 proof | γ_iγ_(i*)=((α_iα_(i*))²f_if_(i*))⁻¹=1 | true; locator wrong | C01 |
| 4.3 sewing weights | sphere(i,i*)→torus | D⁻¹d_i→1, ratio D·d_i⁻¹; AP (37) | matches | none |
| 4.4 normalisation | torus; semion | D^(−g) cancels; D^(−4g) leaves 2^(−3/2); AP Def. 14.0.2 prints D^(−4g) | repaired, Check true | none |
| 4.5 characters | trivial character; AP Defs 1.0.1–1.0.2, Thm 16.0.2 | conditions agree; existence is a question in the source | matches | none |
| 5.1 basic data | AU Def. 3.1, Lemma 3.1; BK 4.24, 5.1, 5.2 | A, B, C data; proof deferred by AU | supported; locator | C02 |
| 5.2 curve operator | AU §4 | `P∘Z(Φ)∘I`; `α_μ(Z(B)ζ₁(μ†,μ,0))=S_(0,μ)/S_(0,0)` | matches | question |
| 5.3 Dehn twist | AU Props 5.1–5.2 | `d_μ=Σ_λ c_λ C_(λ,μ)`, C invertible | matches | none |
| 5.4 relations and formula | (ST)³=S² | `S=T⁻¹ST⁻¹S⁻¹T⁻¹=T⁻¹T′⁻¹T⁻¹`; indices i→a, j→b, k→r | matches AU Thm 1.2 and §6 | C02 |
| 5.5 determination | AU Thms 1.1, 6.1 | no duality or unitarity in AU's axioms | supported | none |
| 6.1 Verlinde, semion | g=0,1,2 | 1; \|I\|; semion 2·2=4; b_q(s,s)=1/i²=−1 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.0 | TauCetiRoadmap.WrappedFukayaCategoriesDictionary §9.4 | yes (main) | yes, and more | also states the three laws §0.0 re-proves (R02) |
| 0.0 | TauCetiRoadmap.SymplecticGeometry.CotangentLagrangian §2.3 | yes (main) | no | tangent-image predicates of maps, not used (C04) |
| 0.0 | TauCetiRoadmap.AlgebraicTopology §§6.3–6.4 | yes (main) | yes | fundamental classes, Poincaré–Lefschetz with boundary |
| 0.0 | TauCetiRoadmap.GeometricTopology §§1.1, 1.7, 5.2 | yes (main) | yes | collars, surfaces, surgery |
| 0.1, 0.2, 1.2, 2.2, 2.4, 5.1, 5.2 | TauCetiRoadmap.GeometricTopology §1.7.3 | yes (added by this pull request) | yes | hands the Lagrangian property to this roadmap (C05) |
| 1.3, 2.4, 5.1, 5.4 | TauCetiRoadmap.GeometricTopology §9.3.1 | yes (added by this pull request) | yes | marking complex, relations, simple connectivity |
| 5.2, 5.3 | TauCetiRoadmap.GeometricTopology §1.7.2 | yes (main) | yes | Dehn twists |
| 2.2, 2.3 | TauCetiRoadmap.GeometricTopology §9.1 (and §1.1 in 2.3) | yes (main) | yes | handlebodies, collars |
| 2.1, 2.2, 3.2, 4.1 | TauCetiRoadmap.PivotalSpherical §§2.1, 3.1–3.4, 8.2–8.3, 10.1 | yes (main) | yes | traces, pairings, split families, ribbon converse |
| 6.1 | TauCetiRoadmap.PivotalSpherical §8.1 | yes (main) | yes | pointed category |
| 2.1, 6.1 | TauCetiRoadmap.BraidedFusionAndModularData §§1.1, 2.1, 2.2, 3.3 | yes (main) | yes | under nondegeneracy, now assumed |
| 2.1, 2.3, 3.1 | TauCetiRoadmap.DiagrammaticCoherence §§7.1, 8.1–8.2 | yes (main) | yes | ribbon comparison, evaluation, closure |
| 2.3, 3.2, 3.3 | TauCetiRoadmap.ReshetikhinTuraevSurgeryInvariants §§0.1–0.2, 1.1, 2.1 | yes (open, new roadmap) | yes | κ=Δ₊/D, τ(S³)=D⁻¹, relative theorem for links |
| 6.1 | TauCetiRoadmap.ConcreteFusionCategories §§2.1–2.2 | yes (main) | yes | (A,q) classification, twist q, S-matrix b_q |
| 3.5 | TauCetiRoadmap.TuraevViroCentreComparison §0.2 | yes (open, new roadmap) | yes, as the specialisation of §§3.1–3.4 here | circular (R01) |

- Earlier findings: R01 (`D^(−4g)`) repaired, "normalize the pairing on connected genus g by D^(−g)" with the torus and semion Check; R02 repaired, "Require the ribbon fusion input to be modular" and the negative controls of §2.1; R03 repaired as to the double construction, but the citation it added is the circle of this round's R01; R04 repaired, "constructed in ConcreteFusionCategories §§2.1–2.2". Earlier C01–C05 and N01–N02 applied, except that no Lean name is in the README.
- Source locators checked against the text: 41 (Andersen–Ueno 13, Andersen–Petersen 19, Bakalov–Kirillov 5, Gilmer–Masbaum 4); 7 point at the wrong item (C01, C02). All fifteen sampled sections covered; §3.5 has no source.
- Library declarations opened at the pin: `sigPos`, `sigPos_neg` (`Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`), `groupCohomology.IsCocycle₂` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/LowDegree.lean`), `TauCeti.SymplecticForm.IsLagrangian` (`TauCeti/Geometry/Symplectic/Lagrangian/Basic.lean`); no modular-functor or bordism carrier in either library.
- Cross-roadmap citations resolved: 15 groups, all found.
- Dependency check: `CYCLE through open pull requests: ModularFunctorsAndAnomalyReconstruction (#6794) cites TuraevViroCentreComparison; TuraevViroCentreComparison (#6718) cites ModularFunctorsAndAnomalyReconstruction`; `depcheck: 153 roadmaps, 789 edges, 1 problem(s)`: real (R01). Section check: `sections: 0 finding(s)`. No change outside the folders the pull request owns.
- Elaboration of `Suggested.lean`: no message at all (every declaration is proved; no `sorry`, no `set_option`). The eleven elaborated types compared with the README: no lost binder. One-tactic probe: by the file's own proofs, four theorems close by `simp`; the docstring presents all of them as sanity checks of scalar conventions and names the headline theorems as not statable for want of surface, bordism and functor carriers, which is right at the pins.
- Downstream use: the modular functor of a modular category (§2.5), 7 clauses: surface category → 0.1 with GeometricTopology §1.7.3 and §0.0; sewing → 0.2 (Lagrangian property not a stated target, C05); axioms → 1.1; input → 2.1; states → 2.2; sewing maps → 2.4; κ → Conventions with BraidedFusionAndModularData §3.3.
- Downstream use: determination by genus-zero data over ℂ (§5.5), 5 clauses: modular functor → 1.1; genus-zero data and isomorphisms → 1.3; natural equivalence → 1.2; S maps → 5.4; decompositions and coherence → 5.1 with GeometricTopology §9.3.1. Downstream use: `Z(M,n,Γ)=κ^n τ(M,Γ)` (§3.3), 3 clauses: τ → ReshetikhinTuraevSurgeryInvariants §2.1 with 2.3; weights → 0.0; κ → Conventions. None is statable in Lean at the pins.
- Filed text: none found.

Overlap check: read TuraevViroCentreComparison, ReshetikhinTuraevSurgeryInvariants, DiagrammaticCoherence, BraidedFusionAndModularData, ConcreteFusionCategories, WrappedFukayaCategoriesDictionary; the surgery functor and its descent are owned here and specialised by TuraevViroCentreComparison (R01 is the circular citation, not a second owner); invariance, additivity and sign reversal of the inertia index are owned by WrappedFukayaCategoriesDictionary §9.4 (R02); nothing else shared.

Source independence: 12 passages compared with 4 sources, none shared (no common run of ten words, formulas aside); largest share Andersen–Petersen, about 36 of about 70 Source-line locators; contents compared with Andersen–Petersen (§§3–18): independent (the source runs surfaces, axioms, construction, TQFT review, quasi-isomorphism, duality, unitarity, scaling; the README builds the states before the functor, gives the TQFT its own layer and takes reconstruction from another source).

Research link: Layers 2–4 are the construction of Walker modular functors from modular categories by Andersen–Petersen (2016, arXiv:1602.04907) after Turaev; Layer 5 is the Andersen–Ueno determination by genus-zero data (arXiv:math/0611087), which they use to identify conformal-field-theory and Reshetikhin–Turaev modular functors. Rests on the sources read.

Scope: mainstream mathematics — the notions are those of Turaev's de Gruyter monograph and of EGNO (AMS 2015), which the sources and the README cite; Gilmer–Masbaum, Forum Math. 25 (2013), by its arXiv journal reference. Andersen–Ueno, Andersen–Petersen and Bakalov–Kirillov were read as arXiv preprints; their arXiv pages show no journal reference and the publisher pages did not load.

## Filed text

Filed text: none found.

## Not verifiable

- Turaev, *Quantum invariants of knots and 3-manifolds* (de Gruyter): not read (no legal copy); the sources refer to it for the modular-category axioms, the Hermitian form and λ(M).
- Etingof–Gelaki–Nikshych–Ostrik §8.27.9: cited as motivation only; not opened.
- Kashiwara–Schapira Theorem A.3.2 (the four-term identity): uncertified in the supplier, as the README says; not opened.
- The journal versions of Andersen–Ueno, Andersen–Petersen and Bakalov–Kirillov: not compared with the arXiv numbering the README cites.

## Source issues

- **Error** in Andersen–Petersen (arXiv:1602.04907v2) at Proposition 11.4.4, (28), Definition 14.0.2, (44) and (49): the source says same-component gluing scales the pairings by `D⁴ dim(i)⁻¹`, normalised by `D^(−4g)`; it should be `D dim(i)⁻¹` and `D^(−g)`, as its own (37) and (13) give; affects a stated result.
- **Gap** in Andersen–Ueno (arXiv:math/0611087v1) at Lemma 3.1: the source says the basic data determine the modular functor and refers to §5 of Walker's unpublished notes for the proof; it should carry a proof or a published reference; affects the proof.

## For the human reviewers

- Venues: the arXiv pages of Andersen–Ueno, Andersen–Petersen and Bakalov–Kirillov show no journal reference, and the publisher pages tried did not load; their published versions were not confirmed.
- The statement of §5.1 rests in the literature on Walker's unpublished 1991 notes (Andersen–Ueno Lemma 3.1); the README's own route goes through Bakalov–Kirillov instead.
