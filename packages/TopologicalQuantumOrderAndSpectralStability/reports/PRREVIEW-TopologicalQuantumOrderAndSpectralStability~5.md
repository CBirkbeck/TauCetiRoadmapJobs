# Review of TopologicalQuantumOrderAndSpectralStability (pull request #6798 at f0abf12)
**Verdict:** accepted

**Summary.** Accepted: the four earlier mathematical findings are repaired, and this review found no blocking defect. There are two small corrections and no format notes. The signatures elaborate, the dependency and section checks pass, and no additional decision is requested of human reviewers beyond final approval.

## C01 — This lattice-Hamiltonian roadmap should omit the core key

The core flag sends this roadmap to workers selecting core mathematics, although its targets are stability and spectral transport for quantum-spin models. `TauCetiRoadmap/TopologicalQuantumOrderAndSpectralStability/metadata.toml`, line 2, sets `core = true`; the repository's `README.md`, lines 1522–1528, explicitly excludes mathematical physics, including lattice models, from this classification. Remove the key, retaining `topic = "math.MP"`. The description's sentence “Core metadata marks the topology/analysis development” should then say that the roadmap is classified as mathematical physics. This classification does not put the subject outside the project.

## C02 — The description should identify the roadmap as an addition to main

A reader cannot tell from the repair-focused description whether the sixteen sections already belong to main. The description opens “The stability roadmap now supplies the missing first-order commutator contract”, while the base contains no `TauCetiRoadmap/TopologicalQuantumOrderAndSpectralStability/` folder: all 562 README lines and 163 Lean lines are additions. Prepend: “This pull request adds TopologicalQuantumOrderAndSpectralStability and extends OperatorAlgebraDynamics D9 with the generic locality, commutator, conjugation and spectral-flow results it consumes.” The existing dependency on #6729 and the remaining account of the changes agree with the head.

## Verified sound

The scope check passed before the mathematical review. The field is rigorous mathematical physics: the targets concern finite-dimensional operators, spectra and local algebras, not empirical properties or physical constants. BHM carries the stability and transport programme; BPT carries the geometric correctability argument; Kitaev carries the toric model; EGNO supplies explicitly limited motivation. Their authors are Bravyi, Hastings, Michalakis, Poulin, Terhal, Kitaev, Etingof, Gelaki, Nikshych and Ostrik; none matches the credited contributor Jin-Cheng Guu (`jcguu95`), and no contributor manuscript or repository supplies a target. The lowest layer starts from the pinned QuantumSpin inclusions and partial traces, rather than an unavailable foundational carrier.

The headline tests are the uniform spectral-band inclusion and isolated-band multiplicity of §3.5, the exact and quasi-local band transport of §§4.1–4.3, and the actual toric-code stability application of §5.1. `spectral_band` states the first on native matrices, with constants preceding the volume and Hamiltonian. The module docstring identifies the missing constructed spectral-flow and toric-model carriers for the other headlines; their supplier roadmaps still specify those constructions. The two dressed identities are proved and explicitly labelled sanity checks.

In the table, P₀=diag(1,0), Q₀=diag(0,1), X and Z are Pauli matrices, and all norms are operator norms. Numerical entries are evaluations of the displayed finite expressions, not numerical evidence for the general theorems.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| 0.1; `cube`, collar, `FullConfiguration` | D=1,L=8,r=2,x=7; two local states | A={7,0}; B={6,7,0,1}; A⊆B; full configuration count=2⁸=256 | Wraparound and collar agree | none |
| 0.1; proper-scale restriction | L=4, c=1/4, r=1; r=0,L controls | r+2=3<4; side-zero cube empty, side-L cube full for D≥1 | Quantifiers exclude improper TQO blocks | none |
| 0.1; `fullTerm`, partial trace and expectation | One qubit inserted into two | inclusion(Z)=diag(1,1,−1,−1); norm=1; partial trace=2Z; expectation=Z | Unnormalized and normalized maps distinguished | none |
| 0.2; `IsLocalGroundProjector` | G=diag(0,3/2); no terms inside B | G²−G=diag(0,3/4); kernel projector=P₀; H≥Q₀; empty product=I | Positive-gap terms need not be projectors | none |
| 1.1; TQO-1 | P=∣00⟩⟨00∣ versus P=I₄, O=Z⊗I | Rank-one compression=P; identity compression has diagonal (1,1,−1,−1), not scalar | Positive and negative controls separate | none |
| 1.1; `ReducedKernelsAgree` and annihilation theorem | P=∣00⟩⟨00∣, Q=P₀⊗I, O=Q₀ | Reduced matrices=P₀,2P₀; kernels=span(e₁); OP=OQ=0 | Equality of kernels suffices; equality of matrices unnecessary | none |
| 1.1; kernel and nonzero controls | Replace Q above by I₄; also P=0 | Reduced Q=2I, kernel=0≠span(e₁); for P=0 every scalar gives cP=0 | Wrong consistency and scalar uniqueness excluded | none |
| 1.2; site distance | Two-qubit repetition code; rank-one code | Z on one site compresses to diag(1,−1), so d=1; rank-one code detects every operator, so d=∞ | Infinite-distance convention and site weights agree | none |
| 1.2; geometric boundary criterion | D=2,R=8,w=1; d=65 | Internal shell=64−36=28; external shell=100−64=36; total=64<65 | Boundary-size criterion is genuinely stronger than volume counting | none |
| 1.2; ordinary and modified toric controls | Four plaquettes; even total plaquette count | Four internal edges cancel twice; eight boundary edges remain; local pair parity=0, single plaquette parity=1 | Modified collar cannot generate the single plaquette | none |
| 2.1; retained tails | D=2,L=32,L*=8,J=.1,μ=.7,c_tail=1/8 | α=0: .373525≤199.262414; α=−1: 3.730175≤6376.397223 | Extra raw-tail power is retained | none |
| 2.1; degree reset and padding | J=.01,ε=.1,a=2,μ=1,r=7; padding α=2 | Reset: 9.11882×10⁻⁶≤4.14974×10⁻⁵; new rate=.205672>0; padding factor=9e¹·⁴=36.4968 | Losses have the stated direction | none |
| 2.2; commutator and conjugation remainder | X,Z on same/disjoint sites; S=.01iZ,V=X | Same-site commutator norm=2; disjoint=0; remainder=.000199997778≤2(.01)²=.0002 | First-order and quadratic terms distinguished | none |
| 2.3; relative spectral inclusion | H₀=diag(1,2), W=.1X, b=.1 | Eigenvalues=.990098,2.009902; intervals=[.9,1.1],[1.8,2.2]; W²=.01I≤.01H₀² | Noncommuting perturbation satisfies inclusion | none |
| 2.3; sign and zero controls | H₀=0; prohibited H₀=−1,W=0,b=.5 | Relative bound forces W=0; negative case gives reversed interval [−.5,−1.5] | Roadmap's positivity repairs source lemma | none |
| 3.1; local block-diagonal relative bound | H₀=ΣQₓ, W=tΣQₓ on product vacuum | On k-excitation sector: W=tk, H₀=k; vacuum eigenvalue=0; relative bound=∣t∣ | Bound uses local strength, not volume norm | none |
| 3.2; restricted inverse and correction | H₀=diag(0,2), V=X, S₀₁=−1/2,S₁₀=1/2 | Restricted inverse=diag(0,1/2); H₀H₀⁻¹=Q₀; [S,H₀]=−X; residual=0 | Linearized sign differs correctly from transport sign | none |
| 3.2; minimum side and convergence | p=3,q=1,L=4; c₂J_d=1/2 | min(p+q,L)=4≥3; Σₙ≥₀(1/2)ⁿ=2; K≤2c₁J | Support induction and denominator valid | none |
| 3.3; pinching and reset | D=[[3,4],[4,−2]], P=P₀ | Pinch(D)=diag(3,−2); norms 3≤(1+√89)/2=5.216991; Q₀Pinch(D)P₀=0 | Compression is contractive and block diagonal | none |
| 3.4; strict stopping slack | θ=1.9,b=.49; ε=.05 | log(θ)/(log(θ)−log(b))=.473622>3/8=.375; θ<2, b<1/2 | Claimed stretched exponent leaves positive slack | none |
| 3.5; `spectral_band` product model | Eight qubits; Gₓ=Qₓ,Vₓ=.01Qₓ | H₀ eigenvalues k=0…8; H eigenvalues=1.01k; displacement=.01k; ground multiplicity=1 | Actual spectrum and local strength agree | none |
| 3.5; isolated-band count and gap | rank(P)=2,b=.1,δ=.02; perturbed spectrum −.02,.02,.88,2 | Count in [−.02,.02]=2; next gap=.88−.02=.86=1−b−2δ | Multiplicity and separation use the same radius | none |
| 3.5; trivial local space | ∣S∣=1, nonzero common kernel | Every Gₓ=0; H scalar E; rank(P)=1; spectral displacement=0≤δ | Allowed scalar case is consistent | none |
| 4.1; filter and transport sign | H_s=diag(0,2)+sX at s=0 | A₀₁=1/2,A₁₀=−1/2; [A,P₀] off-diagonals=−1/2=P′₀ entries | Correct sign and adjoint type | none |
| 4.2; spatial-rate conversion | D=2,μ=1,ν=.2,r=2,g=1 | Term weight=16e⁻¹·⁶=3.230344; H₀ bound=16e⁰·⁴=23.869195; exponential rate=−.6r | νD<μ supplies summability | none |
| 4.2; both transport directions | V=0, disjoint observables | A=0,U=I; forward and inverse commutators=0 | Both locality conclusions have the right zero control | none |
| 4.3; `dressed`, product and commutation checks | U=X,O=Z,R=X | UZU*=−Z; UXU*=X; dressed(ZX)=−ZX=dressed(Z)dressed(X); anticommutator=0 | Native conjugation transports algebra exactly | none |
| 5.1; toric application | L=8 torus, C₂; crossing logical loops | Qubits=128; independent stabilizers=126; rank=2²=4; distance=8; crossing sign=−1 | Imported finite model fits the application | none |

- Source checks: all 15 seeded sections, the additional §2.3 locator, and EGNO's motivational locator read in four legal texts; BHM locators cover printed pp.5–38, BPT pp.3–5, Kitaev §1 pp.2–6, EGNO §8.27.13 p.274.
- Pinned-library checks: eight QuantumSpin inclusion/trace/expectation declarations opened in `TauCeti/Analysis/CStarAlgebra/QuantumSpin/LocalAlgebra.lean` (lines 131–409), `Unitary.conjStarAlgAut` in `Mathlib/Algebra/Star/UnitaryStarAlgAut.lean:37`, eigenvalues in `Mathlib/Analysis/Matrix/Spectrum.lean:69`, and the ordered norm bound in `TauCeti/Analysis/Matrix/Eigenvalues/Basic.lean:435`; no headline near-match found.
- Supplier checks: 31 section occurrences, covering 22 distinct sections in three roadmaps, resolved below; FiniteGroupLatticeAnyons read at #6729, head b21bf6d.
- Lean checks: all 11 declarations inspected through `#check @name`; no required hypothesis lost; direct elaboration passed with exactly the two intended `sorry` warnings; the two admitted targets did not close in the one-tactic probes.
- Automatic checks: every worker check, including the targeted build and supplier-gap check, passed; independent dependency and section reruns also passed, with output below.
- Repository checks: new folder on the base, zero removed base units, zero changes outside the two authorized roadmap folders and their fingerprint record; no fingerprint classification required for this folder; worktree unchanged.
- Earlier review: all four findings, three small corrections and two format notes assessed below; none remains open.
- Filed text: none found.

Earlier finding dispositions, checked before the full pass:

| earlier remark | passage at this head | disposition |
|---|---|---|
| R01, absent full spectral headline | “The same shift and radius govern the spectrum inclusion and the conditional ground-band eigenvalue count” (`Suggested.lean`, lines 119–156) | Repaired: uniform constants, native spectra, both TQO predicates and the multiplicity conclusion are present. |
| R02, duplicated generic ownership and reverse supply | “D9.SecondOrder owns both generic results. This section owns their Hamiltonian-flow application.” (README, lines 228–229) | Repaired: D9.LiebRobinson defines the decay data; D9.SecondOrder and D9.SpectralFlow supply the generic results without using this consumer. |
| R03, unspecified geometric distance bound | “in D≥2 the sufficient condition is c_geo(D)wR^(D−1)<d” (README, lines 146–147) | Repaired: boundary hypotheses, external-boundary step, D=1 exception and BPT Corollary 1/Lemmas 1–2 are explicit. |
| R04, undefined qudit distance and missing supplier | “least cardinality of a site support A admitting O_A with PO_AP not scalar on P” (README, lines 130–132) | Repaired: infinity convention, coarse-graining distinction and QuantumErrorCorrection §2.3 citation supplied. |
| C01–C03 | Printed source locators; “Sanity check” on both dressed theorems; native support declarations in README lines 78–80 | Repaired: no source-internal labels, trivial admitted substitutes or unsupported native-API claim remains. |
| N01–N02 | Needs clauses and explicit Lean binders | Repaired: the process wording and unused nonemptiness binder identified previously are absent. |

Supplier citation audit (all locations refer to `TauCetiRoadmap/<name>/README.md`; repeated rows represent distinct consumer uses):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | OperatorAlgebraDynamics §D9.Core | yes | yes | Native finite-volume spin algebras and support maps, line 3611. |
| 0.1 | OperatorAlgebraDynamics §D9.LiebRobinson | yes | yes | Periodic cubes, collars, counting and localization. |
| 1.1 | QuantumErrorCorrection §2.1 | yes | yes | Detectability and recovery definitions, line 173. |
| 1.1 | QuantumErrorCorrection §2.2 | yes | yes | Knill–Laflamme equivalence, line 200. |
| 1.2 | QuantumErrorCorrection §1.1 | yes | yes | Pauli multiplication, line 75. |
| 1.2 | QuantumErrorCorrection §1.2 | yes | yes | Symplectic commutation, line 97. |
| 1.2 | QuantumErrorCorrection §1.3 | yes | yes | Pauli basis for arbitrary local errors, line 119. |
| 1.2 | QuantumErrorCorrection §1.4 | yes | yes | Qubit support weight, line 144. |
| 1.2 | QuantumErrorCorrection §2.1 | yes | yes | Detectability used to define site distance. |
| 1.2 | QuantumErrorCorrection §2.2 | yes | yes | Recovery criterion used by cleaning. |
| 1.2 | QuantumErrorCorrection §2.3 | yes | yes | Qubit distance/correction comparison, line 229. |
| 1.2 | QuantumErrorCorrection §3.1 | yes | yes | Stabilizer projector and code, line 272. |
| 1.2 | QuantumErrorCorrection §3.2 | yes | yes | Symplectic stabilizer image, line 300. |
| 1.2 | QuantumErrorCorrection §3.3 | yes | yes | Stabilizer detection criterion, line 331. |
| 2.1 | OperatorAlgebraDynamics §D9.LiebRobinson | yes | yes | Supported decay data and per-site conversion. |
| 2.2 | OperatorAlgebraDynamics §D9.LiebRobinson | yes | yes | Geometry and retained local decomposition data. |
| 2.2 | OperatorAlgebraDynamics §D9.SecondOrder | yes | yes | Symmetric/asymmetric commutators and second-order remainder. |
| 4.1 | OperatorAlgebraDynamics §D9.SpectralFlow | yes | yes | C¹ isolated-band transport with corrected filter and ODE. |
| 4.2 | OperatorAlgebraDynamics §D9.LiebRobinson | yes | yes | Weighted locality norm; strict spatial-rate loss. |
| 4.2 | OperatorAlgebraDynamics §D9.SpectralFlow | yes | yes | Forward/inverse quasi-locality and supported approximants. |
| 5.1 | FiniteGroupLatticeAnyons §0.1 | yes | yes | Cellulation, edge Hilbert algebra and support comparison, line 57. |
| 5.1 | FiniteGroupLatticeAnyons §0.2 | yes | yes | Gauge/flux projectors and nonzero common kernel, line 87. |
| 5.1 | FiniteGroupLatticeAnyons §1.1 | yes | yes | Orbit/topology bridge and ground dimension, line 116. |
| 5.1 | FiniteGroupLatticeAnyons §1.2 | yes | yes | C₂ CSS model, logical pairing and distance, line 142. |
| 5.1 | FiniteGroupLatticeAnyons §2.2 | yes | yes | Supported ribbons and endpoint commutations, line 211. |
| 5.1 | FiniteGroupLatticeAnyons §4.2 | yes | yes | Actual charge/flux operations and C₂ comparison, line 348. |
| 5.1 | QuantumErrorCorrection §3.1 | yes | yes | Stabilizer code projectors. |
| 5.1 | QuantumErrorCorrection §3.2 | yes | yes | Symplectic stabilizer realization. |
| 5.1 | QuantumErrorCorrection §3.3 | yes | yes | Detection from stabilizers. |
| 5.1 | QuantumErrorCorrection §4.1 | yes | yes | CSS construction, line 372. |
| 5.1 | QuantumErrorCorrection §4.2 | yes | yes | CSS distance, line 411. |

Independent checker output:

```text
depcheck: 147 roadmaps, 742 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FiniteGroupLatticeAnyons (#6729 at b21bf6d)
sections: 0 finding(s) against be860fc9a9fe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: uniform spectral-band inclusion and isolated ground-band multiplicity, 8 clauses: native cubes/supports → §0.1 and QuantumSpin; positive commuting terms/common kernels → §0.2; both TQO conditions → §1.1; local exponential perturbation → §2.1; volume-independent iteration → §§3.1–3.4; actual spectrum/scalar shift → §§2.3,3.5; multiplicity and ordered remainder comparison → §3.5 and `Matrix.IsHermitian.abs_eigenvalues₀_sub_le_norm`; uniform quantifier order and conditional count → `spectral_band`.

Downstream use: exact quasi-local transport of the isolated band and its logical algebra, 7 clauses: C¹ path → §4.1; uniform isolated window → §3.5; exact filter and Fourier adapter → OperatorAlgebraDynamics D9.SpectralFlow; ordered unitary and projector identity → that same supplier; size-independent spatial norms → §4.2; both locality directions → D9.SpectralFlow applied in §4.2; logical products, band action and supported approximants → §4.3. The constructed filter/unitary locality carrier is correctly identified as a supplier target outside the pins.

Downstream use: toric-code stability with transported electric/magnetic ribbons, 6 clauses: actual C₂ Hamiltonian → FiniteGroupLatticeAnyons §§0.1–0.2,1.2; nonzero rank-four torus ground space → its §1.1; local/global stabilizer consistency → §§1.2,5.1; macroscopic distance and coarse-grained comparison → FiniteGroupLatticeAnyons §1.2 and this §5.1; normalization and stability → §§0.2,3.5,5.1; supported ribbons and transported intersection algebra → FiniteGroupLatticeAnyons §§2.2,4.2 and this §§4.2–4.3. The missing model carrier is named in the Lean docstring rather than encoded by a free predicate.

Overlap check: read FiniteGroupLatticeAnyons (#6729), QuantumCircuitsAndFaultTolerance and TopologicalQuantumComputationAndBraidUniversality (#6810), and QuantumErrorCorrection on main, covering all three closest-roadmap lists; also read OperatorAlgebraDynamics, SelfAdjointSpectralTheory and ConditioningAndPerturbation. Static Pauli/CSS/detection theory belongs to QuantumErrorCorrection; the finite gauge/toric/ribbon construction belongs to FiniteGroupLatticeAnyons; generic locality, commutators and exact flow belong to OperatorAlgebraDynamics. Circuit thresholds and braid universality are excluded here. General partial-operator relative bounds and analytic eigenbranch perturbation differ from §2.3's finite multiplicative spectral inclusion. Searches of main, open heads, board packages and the pins found no second owner of the TQO stability programme.

Source independence: 22 passages compared across four sources, including the section locators and five additional convention, definition and proof-plan passages; no copied expressive passage found. BHM has 15 of 17 layer-source citations. Its contents were read: layers 0–1 split source §2, layer 2 combines §§3.1,4.2,6, and layer 3 reorders §§3.2,5,4.3 by prerequisite. The geometry → TQO → local inverse → flow → bands → transport order is forced by the Needs clauses, not a chapter-by-chapter reproduction. EGNO is motivation only; no source table, figure or exercise list is reused.

Research link: BHM (2010) proves stability of topological quantum order and uses quasi-adiabatic transport for logical operators; BPT (2010) supplies the geometric correctability argument; Kitaev (2003) supplies the toric-code and ribbon model. These connections are supported by the source texts, not inferred from the roadmap title.

Scope: mainstream mathematics — rigorous mathematical physics: BHM, Journal of Mathematical Physics 51 (2010); BPT, Physical Review Letters 104 (2010); Kitaev, Annals of Physics 303 (2003); EGNO, AMS (2015). Venues verified through the authors' [BHM](https://arxiv.org/abs/1001.0344), [BPT](https://arxiv.org/abs/0909.5200) and [Kitaev](https://arxiv.org/abs/quant-ph/9707021) publication records and [AMS](https://blogs.ams.org/beyondreviews/2016/06/20/an-exceptional-review-of-tensor-categories/).

## Not verifiable

- The `simp_all` one-tactic probe for `spectral_band` reached Lean's default heartbeat limit; it establishes no simplification result. Direct elaboration of the unmodified target and all eleven signature checks succeeded. No cited source text was unavailable.

## Source issues

- **Misprint** in BHM v1 at §2.2, Remark 1, p.9: the source says distance is the smallest erasure size correctable for every subset; it should be the least undetectable support size, with erasures of fewer sites correctable; affects a stated result.
- **Error** in BHM v1 at Lemma 3.1, p.12: the source says arbitrary self-adjoint H₀ has spectral intervals with endpoints λ₀(1±b); it should be restricted to H₀≥0, or use endpoints λ₀±b|λ₀|; affects a stated result.
- **Misprint** in BHM v1 at Lemma 4.1 proof, p.19: the source says intersecting squares are non-overlapping; it should be overlapping squares; affects nothing.
- **Misprint** in BHM v1 at the counts following (4.12), p.19: the source says a proper r-square contains (r−p)² p-squares; it should be (r−p+1)², and similarly for q; affects the proof.
- **Gap** in BHM v1 at (4.27)–(4.29), p.22: the source says the strict recurrence parameters may be replaced by θ=2 and exact rate μ2⁻ⁿ; it should be justified using strict parameters and a balanced stopping bound; affects the proof.
- **Gap** in BHM v1 at Corollary 5.1 proof following (5.43), p.29: the source says Lemma 4.1 supplies the commutator estimate when β≥2; it should be supplemented by an asymmetric estimate for β≥2, α≥β+4; affects the proof.
- **Error** in BHM v1 at (7.2)–(7.8), pp.34–35: the source says D=iA is anti-Hermitian and U′=iDU transports the band with its filter sign; it should be Hermitian D, U′=−iDU and P′=[A,P] under the stated positive-frequency convention; affects the proof.
- **Error** in BHM v1 at (7.13), p.37: the source says the displayed unit-prefactor bound applies to arbitrary supported operators; it should allow a sufficient prefactor, since same-site Pauli operators at t=0 give 2≤1 otherwise; affects a stated result.
- **Misprint** in BHM v1 at (7.17), p.37: the source says the generator component indexed by Z is controlled by dist(A,B), with A unbound; it should be dist(Z,B); affects nothing.

## For the human reviewers

- none
