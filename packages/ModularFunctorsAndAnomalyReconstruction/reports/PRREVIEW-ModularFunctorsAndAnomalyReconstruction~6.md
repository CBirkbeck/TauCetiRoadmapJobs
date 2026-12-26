# Review of ModularFunctorsAndAnomalyReconstruction (pull request #6794 at bf06185)

**Verdict:** needs changes

**Summary.** Changes are needed: one finding, in the Check of §4.4, whose two pairing values (`D⁻¹d_i` on the sphere, `1` on the torus) are off by a factor `D` from what the sewing weights of §4.3 and the `D^(−g)` normalisation force, so an implementer who tests against them is sent to the wrong normalisation. The two findings and seven small corrections of the previous review are repaired: the circular citation of TuraevViroCentreComparison is gone and the inertia-index laws are consumed from WrappedFukayaCategoriesDictionary §9.4. There are five small corrections and four format notes, none blocking. For the human reviewers: the published venue of Andersen–Petersen could not be confirmed.

## R01 (P2) — The two pairing values in the Check of §4.4 contradict the sewing weights of §4.3 and the normalisation `D^(−g)` by a factor `D`

The Check (lines 527–531) says "The sphere dual-pair state has pairing D⁻¹d_i, while its sewn torus basis state has pairing 1." An implementer who uses these as test values for the duality pairing will find that different-component sewing then fails to be strict after the normalisation of §4.4, and cannot tell which of the two is meant.

The computation uses only the README. §4.3 keeps the weight `d_i⁻¹` for sewing two points on different components and `D·d_i⁻¹` on the same component, and §4.4 normalises by `D^(−g)` "multiplicatively on components", which is `1` on every sphere, so the different-component factor carries no `D`. The dual-pair vector of §1.3 is the one fixed by its normalisation equation: sewing two copies of the two-point sphere returns it (Andersen–Ueno §3, the requirement on `ζ(λ)`). If `p` is its pairing, sewing gives `p = d_i⁻¹·p²`, so `p = d_i`, with no `D`; Andersen–Petersen (42) has the same value, `dim(i)` divided by the twist (AP line 1725). Its same-component sewing then has pairing `D·d_i⁻¹·d_i = D`, not `1`. For the semion (`D = √2`, `d = 1`): the Check gives `1/√2` on the sphere, and `1/√2 ≠ 1·(1/√2)²`. The values `D⁻¹d_i` and `1` are those of the closed invariants `τ(S³, unknot coloured i)` and `τ(S²×S¹, two fibres coloured i, i*)`, that is of the unnormalised cylinder pairing on coevaluation states; in that normalisation different-component sewing also costs a factor `D` (two spheres with `D⁻¹d_i` each give one with `D⁻¹d_i`), and the correction would be `D^(1−g)` per component, not `D^(−g)`.

The ratio `D·d_i⁻¹` between the two values, and with it the conclusion of the Check (one factor `D` per created handle, and `2^(−3/2)` left by `D^(−4g)` for the semion), is right. The smallest change: write `d_i` for the sphere value (up to the twist unit of Andersen–Petersen (42)) and `D` for the torus value, so that `D^(−g)` sends them to `d_i` and `1`; and say in §4.1 that the pairing is normalised so that different-component sewing has factor `d_i⁻¹`, since "the categorical cylinder pairing" read literally is the other normalisation.

## C01 — `λ_M(Σ)` in the gluing weight of §0.0 is never defined, and the only kernel the section defines is not it

The formula `w(M∪_ΣN)=w(M)+w(N)−τ_Σ(λ_M(Σ),λ(Σ),λ_N(−Σ))` (line 95) follows the sentence that defines `ker(H₁(∂M;ℚ)→H₁(M;ℚ))`. For a cobordism with other boundary components, `λ_M(Σ)` in Gilmer–Masbaum §2 is the Lagrangian of the rest of the boundary transported to `Σ` through `M` (GM lines 196–203), not a kernel: for `M = Σ×I` the kernel of `H₁(Σ×0)→H₁(M)` is `0`, which is not Lagrangian, while the transport is the Lagrangian of the other end, and only with it does the cylinder law displayed at line 101 follow. Add one sentence: `λ_M(Σ)` is the image of the chosen Lagrangian of `∂M∖Σ` under the relation `ker(H₁(∂M;ℚ)→H₁(M;ℚ))`, and it is Lagrangian (a target).

## C02 — The Needs line of §0.0 names no provider for the handlebodies and the four-manifold signature of the Wall comparison

The comparison `signature(W)=τ_Σ(λ₁,λ₂,λ₃)` (lines 104–107) uses handlebodies with a common boundary and the signature of a compact oriented four-manifold with boundary. The Needs line cites GeometricTopology §§1.1, 1.7, 5.2; handlebodies are GeometricTopology §9.1 (the pinned `TauCeti.handlebody`), and the signature on main (FourManifolds, Conventions) is defined for closed four-manifolds only. Add GeometricTopology §9.1 to the line, and say in the text that the signature of `W` is that of the intersection form on `H₂(W;ℝ)` obtained from AlgebraicTopology §6.4, a definition made here.

## C03 — "equivalently its Müger centre is trivial" in Conventions is stated in the paragraph about a general coefficient ring, where it fails

Line 46–48 requires the S matrix to be invertible, "equivalently its Müger centre is trivial", for the split `K`-linear input. Over `K = k×k` take the pointed `ℤ/2` category whose self-braiding on the nontrivial simple is `(i, 1)`: its double braiding is `(−1, 1) ≠ 1`, so no nontrivial simple is transparent, yet `det S = (−2, 0)` is not a unit and `Δ₊Δ₋ = (2, 4) ≠ D²`. The supplier (BraidedFusionAndModularData §3.3) proves the equivalence over an algebraically closed field of characteristic zero, which is how §2.1 states it. Move the word "equivalently" into the sentence about that field case, and keep invertibility of `S` as the hypothesis over `K`.

## C04 — Four Source lines point beside the item that carries the statement

- §0.1 (line 155) cites Andersen–Ueno Remark 2.3, which is about two gluing maps (it belongs to §0.2, where it is cited too); the difference between marked and pointed isotopies used in §0.1 and Conventions is Remark 2.1.
- §1.3 (line 245) cites Theorem 1.2 and Lemma 3.1 for the genus-zero data and chosen vectors; these are Definition 3.1 (A and B) and the normalisation of `ζ₀`, `ζ(λ)` with equation (3) in §3.
- §2.4 (line 330) omits Andersen–Petersen Definition 5.2.1, which is the sewing block `g∘(h∘q̇_i)` the section defines.
- §2.5 (line 350) cites Theorem 5.3.1 only; the transition map with exponent `−μ(f*L_std,L,g*L_std)` is Andersen–Petersen §7.3.1, and `Z([f],s)=κ^s H(G[f])` is Definition 5.1.1.

## C05 — The description does not say that the pull request adds this roadmap as a new folder

"This PR specifies the all-genus Walker modular functor … It changes ModularFunctorsAndAnomalyReconstruction, GeometricTopology and SymplecticGeometry/CotangentLagrangian" reads as three revisions. The roadmap is not on main: the pull request adds it (README, `Suggested.lean` with eleven proved declarations, `metadata.toml`) and revises the other two. A sentence saying so would be right; the description also still explains a CotangentLagrangian change although this README no longer cites that roadmap, which is worth one clause.

## N01 — `κ` is both the anomaly scalar and a summation label

In the formula of §5.4 (lines 639–640) `κ` is a label summed over, as in the source; everywhere else it is `Δ₊/D`. The section already renames the source's `d_i` to `t_i` for the same reason; another letter for the label would finish the job.

## N02 — "Prototypes at the retained pins"

The heading and the phrase "retained pins" (line 780) describe a state of the work, not mathematics; "Statements in `Suggested.lean`" says the same.

## N03 — `signedSignature_neg` does not need `[FiniteDimensional ℝ E]`

A copy of the file with the hypothesis removed elaborates with no message: `sigPos (-Q) = sigNeg Q` holds by definition in Mathlib for every module.

## N04 — The consumer's sections in "Scope and ownership"

Line 722 says TuraevViroCentreComparison consumes §§2.3 and 3.1–3.4; at its open head its Needs line cites §§2.2–2.3 and 3.1–3.4, and it does not cite §3.5.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions κ, τ(S³) | semion d=(1,1), θ=(1,i) | Δ₊=1+i, Δ₋=1−i, product 2=D²; κ=(1+i)/√2; AP (13): Δ=Δ₋, Δ^σD^(−σ)=κ^(−σ) | agrees with supplier's D^(−m−1)κ^(−σ) | none |
| Conventions "equivalently Müger centre trivial" | K=k×k, braiding (i,1) | double braiding (−1,1); det S=(−2,0); Δ₊Δ₋=(2,4)≠(2,2) | fails over a product ring | C03 |
| 0.0 inertia versus W-form | (a,b,a+b), (a,a+b,b), a·b=1 | q=st−tu−us: det ¼, trace 0, eigenvalues 1,−½,−½, signature −1; W-form −u²; second order: +u², +1 | Check true both orders | none |
| 0.0 cocycle c(f,g)=τ(L,fL,fgL) | f=1; four-term on (L,fL,fgL,fghL) | c(1,g)=τ(L,L,gL)=0; c(f,g)−c(g,h)+c(fg,h)−c(f,gh)=0 | normalised 2-cocycle | none |
| 0.0 gluing weight | M=Σ×I | kernel of H₁(Σ×0)→H₁(M) is 0 (not Lagrangian); GM transport gives λ of other end | λ_M(Σ) undefined in text | C01 |
| 0.0 Wall comparison | GM (15), GM Lemma 2.2 | Sign(U)=μ, no minus; +1-framed unknot: σ=+1 | supported; providers not on Needs | C02 |
| 0.1 composition (sampled) | AU Def. 2.5; GM (2); all L equal | s₂+s₁−σ((f₂f₁)L₁,f₂L₂,L₃)=+τ(L₃,f₂L₂,(f₂f₁)L₁); equal L: 0 | matches both sources and §0.0 cylinders | C04 (locator) |
| 0.2 sewn Lagrangian (sampled) | S² two points → T² | H₁ of pinched torus ℤ; ker q* = seam, rank 1; n*L=0 | L_sewn = seam, Lagrangian; matches AU before Remark 2.3 | none |
| 1.1 axioms (sampled) | AU MF1–MF5; AP Def. 4.1.1 | ∅: dim 1; one point: K iff 0; two points: K iff dual | matches | none |
| 1.2 quasi-isomorphism (sampled) | AP Def. 9.0.1 | γ(λ)γ(λ*)=1, diagram (14) | matches | none |
| 2.5 construction (sampled) | f=g; AP §7.3.1, Def. 5.1.1 | exponent μ(f*L,L,f*L)=0; (DΔ⁻¹)^(−μ)E(g⁻¹f), (Δ⁻¹D)^s with Δ=Δ₋ | κ=D/Δ₋ matches | C04 (locator) |
| 3.1 weighted cobordisms (sampled) | GM (1), (2) | w+w′−μ_Σ(λ_M,λ,λ_M′); cylinders +μ(λ,g*λ,(gf)*λ) | same formulas | none |
| 3.2 handle factor (sampled) | g=0; g=1; AP §7.2.2 | D; d_a; η=D^(1−g)dim(i) on outgoing only | matches | none |
| 3.3 closed formula | (S³)_L, weight σ(L) | κ^σ·D^(−m−1)κ^(−σ)F = D^(−m−1)F; S³: D⁻¹ | consistent with GM Lemma 2.2 | none |
| 3.5 interface | κ=1 | Z(M,Γ)=τ(M,Γ), Z(S³)=D⁻¹; no outside citation | circle of previous round gone | none |
| 4.1 duality (sampled) | AP Def. 11.0.2, Thm 11.2.1 | invertible μ_λ per summand; orthogonality λ≠λ′; (18) factor μ | supported | none |
| 4.2 gauge (sampled) | AP Thm 9.0.1 proof | γ_iγ_(i*) = ((α_iα_(i*))²f_if_(i*))⁻¹ = 1; γ_i=1 iff α_iα_(i*)=f_i⁻¹ | matches; Lean `sewingGauge_dual` same | none |
| 4.3 sewing weights | AP (37), (38) | D·dim(i)⁻¹λ_i same component; dim(i)⁻¹λ_i different | matches | none |
| 4.4 normalisation (sampled) | AP (52), (57), Def. 15.0.2; (37) vs (49) at u=1 | s_i formula same; D versus D⁴: source inconsistent; D^(−g) right | supported | none |
| 4.4 Check | semion; normalised pair vector | p=d_i⁻¹p² ⇒ p=d_i, torus D; Check says D⁻¹d_i, 1; 1/√2 ≠ (1/√2)² | off by factor D | R01 |
| 4.5 characters (sampled) | AP Defs 1.0.1–1.0.2, Thm 16.0.2 | χ_iχ_(i*)=1; triple product 1 on nonzero Hom; −1 on symplectic; existence a question | matches | none |
| 5.1 basic data (sampled) | AU Def. 3.1, Lemma 3.1; BK 4.24, 5.1, 5.2 | A, B, C; AU defers proof to Walker | supported; README says so | none |
| 5.2 curve operators (sampled) | AU Def. 4.1, §7 | E_λ=F_(0,0)[[λ,λ†],[λ†,λ]]; S₀₀E_λ=S_(0,λ†) ⇒ E_(μ†)=S_(0,μ)/S₀₀; E≠0 from (5) | new normalisation equals source's | none |
| 5.3 twists (sampled) | rescale α_i by u_i | C′=u_iC, c′=u_i⁻¹c, Σc_iZ(γ,i) unchanged; d_μ=Σc_λC_(λ,μ) | matches AU Props 5.1–5.2 | none |
| 5.4 relations, formula (sampled) | (ST)³=S² | STS=T⁻¹ST⁻¹ ⇒ S=T⁻¹(STS⁻¹)⁻¹T⁻¹; indices i→a, j→b, k→r | matches AU Thm 1.2, Thm 6.1; BK (4.14)–(4.16), (4.19) | N01 |
| 5.5 determination | AU Thm 1.1, §3 opening | no MF-D or MF-U assumed | supported | none |
| 6.1 Verlinde, semion | g=0,1,2 | 1; \|I\|; 2·2=4; b_q(s,s)=q(0)/q(s)²=−1 | true | none |
| `signedSignature_neg` | hypothesis removed | copy elaborates | hypothesis unused | N03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.0 | TauCetiRoadmap.WrappedFukayaCategoriesDictionary §9.4 | yes (main) | yes | inertia form, invariance, direct sums, sign, alternation, vanishing, four-term |
| 0.0, 0.2 | TauCetiRoadmap.AlgebraicTopology §§6.3–6.4 | yes (main) | yes | fundamental classes; Poincaré–Lefschetz as prose targets there |
| 0.0 | TauCetiRoadmap.GeometricTopology §§1.1, 1.7, 5.2 | yes (main) | yes | handlebodies (§9.1) used but not listed (C02) |
| 0.1, 0.2, 1.2, 2.2, 2.4, 5.1, 5.2 | TauCetiRoadmap.GeometricTopology §1.7.3 | yes (added by this pull request) | yes | groupoid, blow-up, sewing, maps n and q; Lagrangian left to this roadmap |
| 1.3, 2.4, 5.1, 5.4 | TauCetiRoadmap.GeometricTopology §9.3.8 | yes (added by this pull request) | yes | marking complex, relations, simple connectivity, S⁴=T_boundary⁻¹ |
| 5.2, 5.3 | TauCetiRoadmap.GeometricTopology §1.7.2 | yes (main) | yes | Dehn twists |
| 2.2, 2.3 | TauCetiRoadmap.GeometricTopology §§1.1, 9.1 | yes (main) | yes | collars, handlebodies |
| 2.1, 2.2, 3.2, 4.1 | TauCetiRoadmap.PivotalSpherical §§2.1, 3.1–3.4, 8.2–8.3, 10.1 | yes (main) | yes | traces, pairings, split families, ribbon converse |
| 6.1 | TauCetiRoadmap.PivotalSpherical §8.1 | yes (main) | yes | pointed category |
| 2.1, 6.1 | TauCetiRoadmap.BraidedFusionAndModularData §§1.1, 2.1, 2.2, 3.3 | yes (main) | yes | §3.3 over algebraically closed characteristic zero only (C03) |
| 2.1, 2.3, 3.1 | TauCetiRoadmap.DiagrammaticCoherence §§7.1, 8.1–8.2 | yes (main) | yes | ribbon comparison, evaluation, closure |
| 2.3, 3.2, 3.3 | TauCetiRoadmap.ReshetikhinTuraevSurgeryInvariants §§0.1–0.2, 1.1, 2.1 | yes (open, new roadmap) | yes | κ=Δ₊/D, τ(S³)=D⁻¹, D^(−m−1)κ^(−(e₊−e₋)), relative theorem for links |
| 6.1 | TauCetiRoadmap.ConcreteFusionCategories §§2.1–2.2 | yes (main) | yes | metric-group category, twist, S matrix |

- Earlier findings: R01 (circle with TuraevViroCentreComparison) repaired, "*Needs:* §§0.2, 2.5, 3.3–3.4; Mathlib symmetric monoidal functors" and "There is no comparison with a separately constructed centre functor here"; R02 repaired, "Consume the supplier's symplectic-isomorphism invariance, direct-sum additivity, sign reversal". Earlier C01–C07 and N01–N03 all applied; the earlier question is answered by the `E` normalisation of §5.2, which agrees with the source by its Lemma 7.2.
- Source locators checked against the text: 46 (Andersen–Ueno 15, Andersen–Petersen 20, Bakalov–Kirillov 6, Gilmer–Masbaum 5); 4 point beside the item (C04). All fifteen sampled sections covered.
- Library declarations opened at the pin: `sigPos`, `sigNeg`, `sigPos_neg` (`Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`), `TauCeti.SymplecticForm.IsLagrangian` (`TauCeti/Geometry/Symplectic/Lagrangian/Basic.lean`), `TauCeti.handlebody` (`TauCeti/LowDimTopology/Handlebody/Basic.lean`); no integer signature, inertia index, marked-surface or bordism carrier duplicates the eleven declarations.
- Cross-roadmap citations resolved: 13 groups, all found; TuraevViroCentreComparison, read at its open head, cites this roadmap and is not cited by it.
- Dependency check: `depcheck: 160 roadmaps, 835 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the folders the pull request owns and its fingerprint record.
- Elaboration of `Suggested.lean`: no message (every declaration proved, no `sorry`, no `set_option`). The eleven elaborated types compared with the README: no lost binder. One-tactic probe: four theorems close by `simp` in the file itself; the docstring and the README present all eleven as sanity checks of scalar conventions, and the headline theorems are named as not statable for want of surface, bordism and functor carriers, which holds at the pins.
- Downstream use: the modular functor of a modular category (§2.5), 7 clauses: surface category → 0.1 with GeometricTopology §1.7.3 and 0.0; sewing → 0.2; axioms → 1.1; input → 2.1; states → 2.2; sewing maps → 2.4; κ → Conventions with BraidedFusionAndModularData §3.3. Downstream use: determination by genus-zero data over ℂ (§5.5), 5 clauses: modular functor → 1.1; genus-zero data → 1.3; natural equivalence → 1.2; S maps → 5.4; decompositions and coherence → 5.1 with GeometricTopology §9.3.8. Downstream use: `Z(M,n,Γ)=κ^n τ(M,Γ)` (§3.3), 3 clauses: τ → ReshetikhinTuraevSurgeryInvariants §2.1 with 2.3; weights → 0.0 (`λ_M(Σ)` to be defined, C01); κ → Conventions. None is statable in Lean at the pins.
- Filed text: none found.

Overlap check: read TuraevViroCentreComparison, ReshetikhinTuraevSurgeryInvariants, TopologicalQuantumFieldTheories, TuraevViroStateSum, DiagrammaticCoherence, BraidedFusionAndModularData, GaugeQuiltFieldTheory; the surgery functor and its descent are owned here and specialised by TuraevViroCentreComparison; TopologicalQuantumFieldTheories owns the unweighted categories `Bord_n` and says weighted bordisms are not treated there; nothing shared.

Source independence: 15 passages compared with 4 sources, none shared (no common run of ten words, formulas aside); largest share Andersen–Petersen, 16 of 35 Source-line citations; contents compared with Andersen–Petersen (§§2–18): independent (the source runs surfaces, axioms, construction, TQFT review, quasi-isomorphism, duality, unitarity, scaling, characters; the README builds states and surgery before the functor, gives the TQFT its own layer, places the gauge change after duality, and takes reconstruction from another source).

Research link: Layers 2–4 are the construction of Walker modular functors from modular categories by Andersen–Petersen (2016, arXiv:1602.04907) after Turaev (1994); Layer 5 is the Andersen–Ueno theorem (2012) that genus-zero data determine a modular functor, used by them to identify conformal-field-theory and Reshetikhin–Turaev modular functors. Rests on the sources read.

Scope: mainstream mathematics — Andersen–Ueno, Quantum Topology 3 (2012), and Bakalov–Kirillov, Transformation Groups 5 (2000), verified in Crossref; Gilmer–Masbaum, Forum Math. 25 (2013), by its arXiv journal reference; Andersen–Petersen read as an arXiv preprint (venue not confirmed), resting on Turaev's de Gruyter monograph (1994).

## Filed text

Filed text: none found.

## Not verifiable

- Turaev, *Quantum invariants of knots and 3-manifolds* (de Gruyter): not read (no legal copy); the sources refer to it for the gluing homomorphism, the pairing of Chapter III and the Hermitian form, so the normalisation of R01 was derived from the README's own statements and Andersen–Petersen, not from it.
- Etingof–Gelaki–Nikshych–Ostrik §8.27.9: cited as motivation only; not opened.
- Kashiwara–Schapira Theorem A.3.2 (the four-term identity): uncertified in the supplier, as the README says; not opened.
- The journal versions of Andersen–Ueno, Andersen–Petersen and Bakalov–Kirillov: not compared with the arXiv numbering the README cites.

## Source issues

- **Error** in Andersen–Petersen (arXiv:1602.04907v2) at Proposition 11.4.4, Definition 14.0.2 and formulas (44), (49), (51), (53): the source says same-component gluing scales the pairings by `D⁴ dim(i)⁻¹`, normalised by `D^(−4g)`; it should be `D dim(i)⁻¹` and `D^(−g)`, as its own (37) gives at `u = 1`; affects a stated result.
- **Gap** in Andersen–Ueno (arXiv:math/0611087v1) at Lemma 3.1: the source says the basic data determine the modular functor and refers to §5 of Walker's unpublished notes for the proof; it should carry a proof or a published reference; affects the proof.

## For the human reviewers

- Venue: Andersen–Petersen (arXiv:1602.04907v2), the source with the largest share of locators and of Layers 2–4, was not found in Crossref and its arXiv page shows no journal reference; its published version was not confirmed.
- The statement of §5.1 rests in the literature on Walker's unpublished 1991 notes (Andersen–Ueno Lemma 3.1); the README's own route goes through Bakalov–Kirillov instead.
- The last line of the README gives the contributor's name and e-mail address as a credit; no other roadmap on main carries such a line.
