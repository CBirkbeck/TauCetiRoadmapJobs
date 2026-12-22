<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41651#issuecomment-7933347490 -->
Review (codex) of fe5bb77

Verdict: needs_changes

**Source independence:** 27 passage comparisons across 19 cached works; no copied non-forced expression identified. Largest share KMOS07, 31 of 223 source-key mentions before References (counting locator clusters by their printed key). Its contents and section headings were compared: the dependency-based arrangement is independent.

**Research link:** the definitions support capacity comparisons of Artstein-Avidan–Ostrover (2008), exact cobordisms of Ekholm–Honda–Kálmán (2016), and monopole Floer theory and its stable refinement in Kronheimer–Mrowka–Ozsváth–Szabó (2007) and Manolescu (2003). This rests on AAO08 Theorem 1.3, EHK16 §1, KMOS07 §4 and Man03 §6.

**Scope:** mainstream mathematics — symplectic and low-dimensional topology. Headline venues verified: AAO08, IMRN 2008, rnn044; KMOS07, Annals of Mathematics 165 (2007), publisher records; Man03, Geometry & Topology 7 (2003), running heads. Recent preprints use these established capacity, contact and Floer notions.

1. **F01** (P2) The cluster-coordinate comparison is not a theorem for the arbitrary filling and local system specified here.

   The last Check of §6.3, lines 1064–1070 of `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`, lets a reader apply a cluster-chart theorem to any compressing system over any field. CG24 §1, printed pp. 1–2, distinguishes a toric chart from a cluster chart: it defines the subset of pairs whose coordinates are cluster coordinates, rather than proving that every pair has this property (CG24 lines 34–70). CW Theorem 1.1, printed pp. 3–4, instead uses a complete grid plabic graph, its canonical filling and compressing system, complex coefficients, and a completion supplying the frozen directions (CW lines 128–159). CW §4.6 defines merodromies; it does not remove these hypotheses from the cluster comparison.

   Keep the merodromy definition and intersection-matrix Check in their present generality. Scope the final comparison to CW Theorem 1.1's filling and system, and say that the merodromies, viewed as functions on its framed-local-system chart with the frozen coordinates included, give its seed. This distinction matters even before geometry: the trivial local system over `𝔽₂` gives `A_η = 1` for every path, whereas coordinate functions of a seed are algebraically independent, not these evaluated scalars. The punctured-torus intersection matrix still has determinant 1; that computation establishes a possible exchange matrix, not that the chart is a seed of the specified geometric cluster structure. The general homomorphism to `k^×` remains unchanged. Record this as a correction of the cluster-comparison clause in the filed text's microlocal-merodromy entry, board issue 41461.

2. **F02** (P2) The Dirac index defining the correction term needs a spectral boundary condition.

   The expression `ind_ℂ(D⁺)` in §10.3, lines 1609–1611, does not specify a Fredholm operator on the bounding four-manifold. Man03 §6, printed p. 908, specifies a product collar, an extending determinant connection pulled back from the flat boundary connection, and spectral boundary conditions before introducing the index; equation (6), printed p. 909, uses that realization (Man03 lines 818–832 and 855). The cited SpinGeometry §6.3 is a Lichnerowicz statement, not this boundary realization; SpinGeometry §6.1's Dirac operator does not supply a boundary domain either (`TauCetiRoadmap/SpinGeometry/README.md`, lines 1905 and 2037).

   Without a boundary condition the issue is concrete. For the flat chiral Dirac operator on the four-ball, choose a nonzero constant chiral spinor `v` with `(c(e₁)+i c(e₂))v=0`. All spinors `(x₁+i x₂)^m v`, `m ≥ 0`, are smooth independent kernel elements: their Dirac images are `m(x₁+i x₂)^{m−1}(c(e₁)+i c(e₂))v=0`. Thus the unrestricted operator from `H¹` to `L²` has infinite-dimensional kernel and no Fredholm index. Specify the spectral-boundary realization used by Man03, including the product data and its treatment of zero boundary eigenvalues, in the definition of `n`; name this boundary domain among the construction's inputs. This makes the formula meaningful without changing the invariant or asking the dictionary to prove the index theorem.

3. **F03** (P2) A formally desuspended Floer object is not itself a space of type ℤ/p-SWF.

   The last paragraph of §10.3, lines 1622–1625, identifies the equivariant homotopy type with a space satisfying KPT26 Definition 5.1. That definition, printed p. 15, requires an actual pointed finite `(S¹ × ℤ/p)`-CW complex. KPT26 §4.1, printed p. 9, constructs a desuspended object in a stable category, and the sentence following Definition 5.1, printed p. 16, asserts the space property only after suitable representation stabilization (KPT26 lines 421–423 and 719–729).

   Retain the stable object and state that a suitable representation suspension has a finite CW representative of type ℤ/p-SWF, with its sphere-fixed-point and freeness properties. The distinction is essential to §10.2's own category: `Σ⁻¹Σ∞S⁰` has reduced integral homology `ℤ` in degree `−1`, while the suspension spectrum of any pointed finite CW space has zero reduced homology in negative degrees. Suspending the former once produces the space representative `S⁰`. This is a test of the asserted identification of categories, not a claim that this example is the Floer invariant of a particular three-manifold.

**Summary.** Both blocking findings from round 7 are repaired, and the dependency and section checks pass. Three findings remain: the cluster-coordinate comparison exceeds its cited hypotheses, the correction term uses a Dirac index without specifying its boundary realization, and a formally desuspended Floer object is identified with a finite CW representative. There is one small correction and no format notes.

## C01 — Specify the splitting used to write the lifted symmetry group as S¹ × ℤ/p.

In §10.3, lines 1622–1624, name the lift before saying that the two groups act together. KPT26 §4.1, printed p. 9, first constructs the extension `1 → S¹ → G_s → ℤ/p → 1` preserving the reference connection, then chooses a splitting (lines 402–409). The existence is supplied there; this is a choice of presentation, and the README does not currently claim independence of that choice. Different splittings differ by characters: for `p=3` a trivial action on a complex line has fixed dimension 1, while its twist by the nontrivial character has fixed dimension 0. Writing the chosen splitting prevents a reader from treating those as the same specified product action.

## Previous findings

| previous finding | status | repaired passage and verification |
|---|---|---|
| F01 (called R01 in the previous table), CHLS07 normalization | repaired | Convention 3, lines 54–56, now says “CHLS07 fixes only the value on the unit ball, as `1`”. The Check of §1.2, lines 138–145, requires that the capacity “also has `c(Z(1)) = 1`”. For the existing relative capacity `d`, `d/π` has ball/cylinder values `(1,2)`, and multiplication by π gives `(π,2π)`. Thus the new extra hypothesis excludes exactly the previous counterexample. |
| F02 (called R02 in the previous table), filtered symplectic homology | repaired | §2.2, lines 299–310, defines the filtered group as “the direct limit … of the homology of the subcomplexes `FC^{<a}(H)` of DGFloer §7.4”, specifies nondecreasing continuation homotopies and the inclusion maps, and identifies the low-action group with `H_{*+n}(W,∂W;𝔽₂)`. DGFloer §§7.4–7.5 supply those complexes, maps and limit; both sections now occur in the Needs line and supplier contract. The ball gives `H_{2n}=𝔽₂` in Floer degree n, although its unfiltered SH is zero. |

The corresponding plan records agree with the repaired prose. The AK22 manifest locator now includes the filtered construction in §11. The normalization pattern was checked again in §§1.3–1.5 and 2.5: the width conversion uses nonsqueezing, and no second false conversion remains. The other SH comparison, in §2.5, is explicitly a cited comparison, not a second unscheduled filtered construction. No previous finding was marked not actionable; none is re-raised here. There were no maintainer notes to adjudicate.

## Verified sound

The design has 10 layers, 39 targets and 146 plan tests. I read all target statements and Checks, the repaired passages and their uses elsewhere, and all cross-roadmap contracts. Computed rows from round 7 were retained only for unchanged statements; the sampled targets, all three headlines and all passages supporting this round's findings were checked again. The assertions outside those rows were also read; the table below selects the witnesses relevant to this report rather than reproducing a target catalogue.

This is a design, with no `Suggested.lean`. Elaboration: **not available (this lane does not elaborate)**. Accordingly there is no import, binder, one-tactic or admitted-data test to report, and no claim of a passing Lean build. The Summary's three headlines are the ellipsoid action/minimum calculation, the Chern–Simons–Dirac gauge-change formula, and the exclusion of irreducible trajectories at the wrong reducible ends. None has been replaced here by a stand-in signature. Their package-stage signatures must be assessed against the pinned carriers; padding and missing-signature counts in this design review are both zero, not a certification of a future Lean file.

### Adversarial calculations

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 model domains and sequence | `E(1,2)` | actions sorted with repetitions: `1,2,2,3,4,4`; volume `1·2/2=1` | repetitions and area normalization agree | none |
| 1.2 repaired normalization | `w/π`; `d/π` in dimension four | `(1,1)→(π,π)`; `(1,2)→(π,2π)` | the added cylinder hypothesis separates the two | previous F01 repaired |
| 1.2 embedding versus inradius | `S(x,y)=(2x,y/2)` | pullback multiplier `2·1/2=1`; image of unit disc has inradius `1/2` and inradius-squared value `π/4`, but capacity π | excludes the wrong Euclidean model | none |
| 1.3 Gromov width | radius-two disc; empty set | identity and area give `4π≤w≤4π`; empty supremum in `[0,∞]` is 0 | both directions agree | none |
| 1.5 Hamiltonian admissibility | radial slopes `−1/2`, `−2`; annulus `1<\|z\|<2` | periods 2 and `1/2`; ordinary capacity at most `4π`, contractible-in-annulus capacity ∞ | fast-orbit and contractibility distinctions work | none |
| 2.1 ellipsoid action, headline | coordinate and mixed orbits of `E(1,2)` | coordinate periods/actions 1 and 2; a mixed orbit of period 2 has action `2Σπ\|z_j\|²/a_j=2` | minimum 1 on both descriptions | none |
| 2.2 Liouville structure | radial field `Z=z/2` | `ι_Zω₀=(x dy−y dx)/2=λ₀`; `dλ₀=ω₀`; for homogeneous gauge f on the boundary, `df(Z)=1/2>0` | meets the native domain conditions | none |
| 2.2 filtered continuation | nondecreasing homotopy | `A₊=A₋−E−∫∂_sH≤A₋<a`; composition of inclusions `<a→<b→<c` equals `<a→<c` | maps used by the repair are supplied | previous F02 repaired |
| 2.2 low-action death level | `B²(1)`, `B⁴(2)` | low-action groups `H₂(D²,S¹)=𝔽₂`, `H₄(B⁴,S³)=𝔽₂`; full SH is 0 in both; capacities π and `4π` | unfiltered vanishing cannot determine capacity | none |
| 2.2 convex extension | ball and nested smooth approximants | `s²π≤c≤t²π`, with `s↑1,t↓1` giving π on both sides | nonsmooth approximation preserves normalization | none |
| 2.3 Fadell–Rabinowitz index | free orbit; weighted complex two-sphere model; fixed point | rational nonzero powers are `{1}`, `{1,u}`, all powers; indices 1,2,∞; empty space gives 0 | index shift and rational coefficients matter | none |
| 2.4 Fourier action | modes `k=−1,0,1` | `A=πk\|z\|²`; Hilbert expression `sign(k)(2π\|k\|\|z\|²)/2` gives the same three values | sign and factor agree | none |
| 2.5 capacity sequence | ball in complex dimension 2 | first three values `(π,π,2π)` from both the sorted sequence and `⌈k/2⌉π` | correct indexing | none |
| 3.1–3.2 embedding/full filling | area-one ball, `x=1,4`; target scaling by 2 | at 1, lower=upper=1; at 4, volume lower bound 2 and inclusion upper bound 4; scaling divides the embedding function by 2; self-filling volume ratio 1 | inequalities and filling equivalence agree | none |
| 3.3 infinite staircase | alternating dyadic intervals; integer-spaced corners | total rise `1/2+1/8+…=2/3`, limiting value `5/3`; integer corners give finitely many corners on each bounded interval | filed staircase-shaped form is distinguished from the broader convention | none |
| 3.4 stabilization | `N=0,1` | `ℂ⁰` is a point, recovering the original embedding; with `N=1` nonempty product domains have infinite volume | no finite-volume obstruction imported into stabilization | none |
| 4.1 relative Euler number | trivial oriented plane over disc, boundary sections `1,z,conjugate(z)` | signed zero counts and boundary degrees `0,1,−1`; a degree-d boundary twist changes the number by d | sign, orientation and twisting agree | none |
| 4.2 relative classes | unknot in `S³`; generator circle in `S¹×S²` | first torsor acts by `H₂(S³)=0`, hence is a singleton; second boundary class is `1∈H₁(S¹×S²)=ℤ`, so no relative class exists with that boundary | existence condition is necessary | none |
| 4.3 relative Chern number | rank-two trivial bundle over disc, boundary frame `(z e₁,e₂)` | determinant boundary section has degree 1, versus 0 for the constant frame; positive/negative ends give `Σm_i d_i−Σn_j e_j` | determinant reduction and end signs agree | none |
| 5.1–5.2 front conventions | standard two-cusp unknot | front gap `2(1−x²)^(3/2)` has value 2 and second derivative −6 at 0; `tb=0−2/2=−1`, rotation 0 | transverse chord and cusp normalization agree | none |
| 5.3 Maslov grading | upper/lower potentials 1 and 0; rotation 1 | cusp jump 1; chord degree 1 in the stated front convention; total basepoint jump and basepoint degree −2 | agrees with the corrected EN18 sign | none |
| 5.4 algebra and signs | odd generator a over ℤ; reduction mod 2 | supercommutation gives `2a²=0`, not `a²=0`; mod 2 the monomial `a²` survives | rational comparison is not asserted integrally | none |
| 5.5 augmentation | unknot, `∂a=1+t⁻¹` | over `𝔽₂`, `t=1`; over ℚ, `t=−1`; fixing `t=1` over ℚ gives `2≠0` | field and basepoint conditions distinguish variants | none |
| 6.1 exact cobordism | trivial cylinder | restriction of `e^sα₀` is 0, primitive 0 on both ends | exactness and end constants agree | none |
| 6.2 surgery/system conventions | reduction at `(1,0)`; punctured torus | `ι_{(−ix,iy)}ω(1,0)=1=dμ(1,0)`; intersection matrix `[[0,1],[-1,0]]` has determinant 1, whereas closed-disjoint disks force matrix 0 | earlier disjoint-interior repair remains sound | none |
| 6.3 merodromy | disc, frames 2 and 3 over ℚ | forward `2/3`, reverse `3/2`, composite 1 | ratio and homomorphism directions agree | none |
| 6.3 cluster assertion | trivial framed local system over `𝔽₂` | every merodromy value is 1; nonzero polynomial `X−1` vanishes on that value, unlike a coordinate indeterminate | values, coordinate functions and the geometric seed comparison must be distinguished | R01 |
| 7.1 completeness versus finite type | `ℂⁿ`, `T*ℝ`, open unit disc | radial flow `e^(t/2)z` is complete on `ℂⁿ`; the fixed zero section of `T*ℝ` is noncompact; a disc point of radius `1/2` exits at `2 log 2` | three intended classes differ | none |
| 7.2 polygons | triangle `(0,0),(1,0),(0,1)`, `K=0` | area=energy=`1/2`; boundary primitive sum `1/2`; `dim R₃=0`, `dim R₄=1` | energy and moduli conventions agree | none |
| 8.1 rational homology spheres | `S³`, `L(3,1)`, `S¹×S²` | integral H₁ is 0, `ℤ/3`, ℤ; rational H₁ is 0,0,ℚ; integral H² of `L(3,1)` is `ℤ/3` | torsion and connectedness are used | none |
| 8.2 Clifford and determinant conventions | `ρ(e_j)=iσ_j` | each square `−I`; product `i³σ₁σ₂σ₃=I`; negating all generators gives `−I`; trace of `bI` is `2b` | fixes orientation and determinant factor | none |
| 8.3 gauge quotient | `S³⊔S³`, spinor nonzero only on first component | stabilizer `{(1,z):z∈S¹}`, not trivial; Coulomb projection gives `d*(a−dGd*a)=0` | disconnected qualification and projection hold | none |
| 8.4 gauge change, headline | `h=2πiη`, `F=−2πiϕ` | `½∫h∧F=2π²∫η∧ϕ`; pairing 2 gives `4π²`; a torsion Chern class pairs to 0 | sign, coefficient and invariance agree | none |
| 8.5 blow-up | unit ψ, radius 2; two zero-radius factors | blow-down `2ψ`, inverse norm 2 and unit ψ; two boundary factors have codimension 2, each unit spinor kills its constant-circle stabilizer | product extension has corners as stated | none |
| 9.1–9.2 reducible ends, headline | multiplicity-two eigenspace; normal eigenvalue `λ>0` | critical projective space `ℂP¹`, real dimension 2; `r(t)=r(0)e^(−λt)` diverges at negative infinity unless `r(0)=0` | Morse–Bott distinction and outgoing exclusion hold; opposite sign reverses the end | none |
| 9.3–9.4 coefficient/completion conventions | mod-2 reduction; tower and its completion | `−1=1` mod 2; finite-support tower lacks `Σ_{n≥0}U^n`, its completion contains it; underlying sets are countable versus cardinality `2^ℵ₀` | completed and uncompleted groups remain distinct | none |
| 10.1 Conley index | attracting and repelling lines, empty invariant set | `D/∅≃S⁰`, `D/∂D≃S¹`, empty index is the pointed zero object | basepoint convention separates cases | none |
| 10.2 suspension category | `(S¹,1)`, `(S⁰,0)`; fractional grade; infinite wedge | degrees `1−1=0=0`; grade difference `1/2` gives no morphism; `H₁(∨S¹)=⊕ℤ` is not finitely generated | finite subcategory and fractional grading distinguished | none |
| 10.3 downward finite-dimensional flow | `l=−1,c=0` | downward flow `e^t x` gives index S¹ then desuspension S⁰; upward flow gives S⁰ then S⁻¹ | repaired sign remains correct | none |
| 10.3 cutoff equivariance | `u(a)=1/2,u(ia)=1/4` | `F(ia)=−ia/4`, `iF(a)=−ia/2`; radial u makes them equal | invariant cutoff required | none |
| 10.3 index domain | unrestricted Dirac on flat four-ball | infinitely many independent `z^m v` have image 0; Fredholm realization requires finite-dimensional kernel | index without boundary domain is not defined | R02 |
| 10.3 stable object versus space | `Σ⁻¹Σ∞S⁰` | reduced H in degree −1 is ℤ; for any pointed CW suspension spectrum it is 0 | formal desuspension is not an unstabilized space | R03 |

### Seeded sources and locators

All 15 requested targets were checked against the available texts and the cited suppliers. The five explicitly uncertified works remain so; their contents have not been inferred from their titles. Printed pages below are the pages printed in the cached versions, not extraction page counters. Preprint numbering is used where the manifest identifies that version.

| target | passage opened | result |
|---|---|---|
| 1.3 Gromov width | CHLS07 §2.2, printed p. 5, lines 187–208 | embedding supremum and nonsqueezing normalization support the statement; the factor π is correct for this capacity |
| 1.5 Hofer–Zehnder capacity | CHLS07 §2.3.2, printed p. 8, lines 308–321 | supports the simple-Hamiltonian convention; the broader HZ94 Chapter 3 convention remains explicitly uncertified; contractible variant checked at the pin |
| 2.2 Ekeland–Hofer–Zehnder capacity | AAO08 Theorem 1.3, printed p. 5; AAO14 Proposition 2.7, printed pp. 8–9; AK22 Introduction (3)–(4), printed p. 5, Corollary p. 6, and §11, printed p. 63 | smooth agreement, nonsmooth minimum and filtered capacity supported; the approximation argument preserves general convex bodies; AK22's degree slip is not copied |
| 2.3 Fadell–Rabinowitz index | GR24 §1.2, printed p. 3, and §2.2 | rational-cohomology convention and the shift from powers `u^k` to the positive index agree; FR78 itself is unread |
| 3.3 Infinite staircases | CGHMP Definition 1.2; MSi25 §1.2b, printed pp. 5–6 | distinguishes the broad infinitely-many-nonsmooth-points usage from the filed alternating, accumulating staircase-shaped form; both are carried |
| 4.1 Relative Euler numbers | Hut14 §3.2, printed pp. 36–37; CharacteristicClasses §§2.2–2.3 and 3.0 | zero-count and relative trivialization convention agree; the general oriented plane-bundle construction is stated here, rather than attributed wholesale to the ECH special case |
| 5.3 Maslov potentials | EN18 Remark 3.4, printed pp. 11–12, and appended errata for published p. 114 | the roadmap uses the corrected negative basepoint degree; cusp and crossing conventions checked above |
| 6.3 Merodromies | CW §4.6.1, Definition 4.10, printed pp. 48–49; CW Theorem 1.1; CG24 §1 | relative framing ratio supported; the geometric cluster comparison needs R01 |
| 7.2 Pseudoholomorphic polygons | GPS20 §3.2, (3.31)–(3.38), printed pp. 40–42; FukayaTheory §§2.1–2.2 and HamiltonianFloerOperations §2.2 | cyclic boundary markings, strip ends, exact energy convention and perturbed equation have the stated providers; no general compactness theorem is inferred from GPS20 without its hypotheses |
| 8.1 Rational homology spheres | AlgebraicTopology §§2.1, 6.4–6.5 | closed connected manifold duality and finite integral homology give all three listed consequences; source is the resolved supplier, not an invented KM07 locator |
| 8.2 Spinᶜ structures/connections | SpinGeometry §§3.1–3.3 and 6.1; FourManifolds §4.1; KMOS07 §4.1, printed p. 15 | intrinsic Clifford-module and connection descriptions are supplied; KMOS07 assumes that background rather than proving it |
| 8.3 Configurations/gauge group | KMOS07 §4.1, printed pp. 15–16; LM18 §§3.1–3.2, (23), printed pp. 27–28 | Sobolev offsets, gauge action and Coulomb projection agree; the componentwise stabilizer is explicit |
| 8.5 Blown-up space | KMOS07 §4.1, printed pp. 15–16 | unit-spinor/radius construction agrees; the disconnected product is the roadmap's stated extension |
| 10.2 Graded suspension categories | Man03 §6, printed p. 907; Man16 §3.4, printed pp. 17–18; KPT26 §§4.1 and 5.2 | Manolescu's formal suspension convention is used, avoiding the erroneous loop-space alternative; finite-space versus stable-object distinction requires R03 at its application |
| 10.3 SWF homotopy type | Man03 §6, printed pp. 907–909, Theorem 1; LM18 §§3.3–3.5, Theorem 3.5.1; Man16 §§3.2, 3.4; KPT26 §4.1 and Definition 5.1 | downward sign, negative-mode desuspension and invariant cutoff agree; R02 and R03 identify the two omitted qualifications |

### Suppliers and overlap

The newly changed sections' cross-roadmap citations were opened at main. This table also records the external inputs most relevant to the new findings and sample. A `yes` refers only to the use described in the last column; it is not a claim that the supplier proves a later comparison theorem.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | HeegaardFloer §4.1 | main, line 2553 | yes | symplectic forms and embeddings |
| 2.2 | DGFloer §7.4 | main, line 1862 | yes | action subcomplexes and zero-shift continuation for nondecreasing homotopies |
| 2.2 | DGFloer §7.5 | main, line 1915 | yes | slope direct limit and degree-shifted low-action relative homology |
| 4.1 | CharacteristicClasses §2.2 | main, line 1161 | yes | Euler class |
| 4.1 | CharacteristicClasses §2.3 | main, line 1206 | yes | orientation/zero-section interpretation |
| 4.1 | CharacteristicClasses §3.0 | main, line 1624 | yes | first Chern/Euler comparison |
| 6.3 | SmoothBundlesConnections §B5.2 | main, line 1446 | yes | flat transport and holonomy |
| 6.3 | AlgebraicTopology §2.1 | main, line 300 | yes | relative homology |
| 6.3 | AlgebraicTopology §2.6 | main, line 393 | yes | local coefficients |
| 6.3 | AlgebraicTopology §6.4 | main, line 2777 | yes | relative/absolute duality |
| 6.3 | ClusterAlgebras §1.1 | main, line 734 | yes | skew-symmetrizable exchange matrix |
| 6.3 | ClusterAlgebras §1.2 | main, line 820 | yes for the notion, not the comparison | abstract seeds do not identify a geometric chart as a seed of an existing cluster structure |
| 7.2 | FukayaTheory §2.1 | main, line 251 | yes | stable marked disk domains |
| 7.2 | FukayaTheory §2.2 | main, line 295 | yes | strip-like ends and compatible data |
| 7.2 | WrappedFukayaCategoriesDictionary §3.1 | main, line 484 | yes | admissible Lagrangian boundary data |
| 7.2 | WrappedFukayaCategoriesDictionary §4.1 | main, line 673 | yes | Floer perturbation data |
| 7.2 | WrappedFukayaCategoriesDictionary §6.2 | main, line 970 | yes | polygon moduli |
| 7.2 | HamiltonianFloerOperations §2.2 | main, line 304 | yes | Hamiltonian one-form equation |
| 7.2 | PseudoholomorphicCurveAnalysis §2.2 | main, line 402 | yes | totally real boundary problem, applicable to Lagrangians |
| 7.2 | HeegaardFloer §5.2 | main, line 3647 | yes | strips |
| 8.1 | AlgebraicTopology §2.1 | main, line 300 | yes | homology/cohomology background |
| 8.1 | AlgebraicTopology §6.4 | main, line 2777 | yes | Poincaré duality |
| 8.1 | AlgebraicTopology §6.5 | main, line 2871 | yes | torsion linking pairing |
| 8.2 | SpinGeometry §§3.1–3.3 | main, lines 848, 909, 945 | yes | Clifford modules and compatible connections |
| 8.2 | SpinGeometry §6.1 | main, line 1905 | yes | closed-manifold Dirac operator |
| 8.2 | FourManifolds §4.1 | main, line 1812 | yes | principal Spinᶜ structures, not restricted to dimension four |
| 10.2 | GeneralizedCohomology §2.4 | main, line 551 | yes | stable category comparison |
| 10.2 | GeneralizedCohomology §5.1 | main, line 3403 | yes | finite cell spectra |
| 10.3 | SpinGeometry §6.3 | main, line 2037 | yes for the sphere Check | positive scalar curvature; does not define the boundary index in R02 |

Other citations were resolved and read in the following locations. Paths here start with `TauCetiRoadmap/`; each is that roadmap's `README.md`. The nested geometry paths are `SymplecticGeometry/HamiltonianReduction`, `SymplecticGeometry/ContactGeometry`, `SymplecticGeometry/CotangentLagrangian`. FukayaTheory, HamiltonianFloerOperations and PseudoholomorphicCurveAnalysis are top-level roadmap folders.

| supplier | sections and lines opened | use retained |
|---|---|---|
| HeegaardFloer | 2.2:1499; 2.4:1720; 4.6f:3292 | Fredholm determinant lines, trajectory analysis, standard symplectic convention and nonsqueezing |
| DGFloer | 6.0:1266; 6.1:1514; 6.2:1548; 6.4:1607; 6.5:1715 | Hamiltonian signs, action, Liouville/contact-type characteristics and the contractible capacity |
| HamiltonianReduction | R1a.1:477; R1a.4:632 | Hamiltonian paths and common compact support |
| ConvexAnalysisAndDuality | 3.7:560 | convex bodies and normal cones |
| ContactGeometry | 2.1:295; 4.1:513; 4.3:555; 5.3:679 | Reeb dynamics, symplectizations, contact-type geometry and one-jet Legendrians |
| CotangentLagrangian | 2.2:417; 4.7:1121 | exact Lagrangians and neighbourhoods |
| DGAInfinity | 1.1:393 | cohomological DG convention, after degree reversal |
| SymplecticFieldTheory | 0.3:158; 0.5:238 | rational supercommutative comparison and augmentations; no integral exterior-algebra identification |
| SmoothBundlesConnections | B4.2:1247 | connections and their affine difference |
| GeneralizedCohomology | 5.7:4328, Borel clause at 4463 | Borel/coefficient comparison; the trivial-circle example gives `H*(BS¹)=ℤ[u]`, not the cohomology of a point |
| WrappedFukayaCategoriesDictionary | 1.1:100; 5.1:744; 5.2:770; 5.3:804; 6.1:947; 6.3:996; 6.4:1020; 6.5:1039 | finite-type setting, branes and Floer complexes remain owned there |
| SeibergWittenTheory | 1.2:177; 1.3:200; 1.4:225; 4.1:551; 4.3:591; 10.1:1238 | four-dimensional Spinᶜ, curvature, configurations and comparison boundaries |
| EmbeddedContactHomologyDictionary | pull request 6433, head ad50762; 1.3:315; 1.4:351; 3.1:651 | orbit sets, weighted-link classes and relative Chern numbers in three dimensions; the dictionary's arbitrary-dimensional variants are explicit extensions |

The object audit used the current main roadmaps, open-head searches and the supplied board-package index, not only name matching. No second copy of this roadmap was found. No cited id dropped by an open revision, conflicting revision of this folder or dual ownership requiring a finding was verified. The five self-owned records in `plan.json` resolve to §§4.1, 4.2, 8.1, 10.1 and 10.2. They describe actual sections, not five outstanding supplier contracts; there are no supplier addition files to review.

Overlap check: read EmbeddedContactHomologyDictionary, BauerFurutaInvariants, SymplecticGeometry, SkeinLasagnaModules, SurfacesInFourManifolds, WrappedFukayaCategoriesDictionary, HeegaardFloer and DGFloer. Three-dimensional weighted-link classes and relative Chern numbers belong to EmbeddedContactHomologyDictionary; normal-bundle Euler numbers to SurfacesInFourManifolds; general surface bundles and arbitrary-dimensional link classes here. Branes and stopped Floer complexes belong to WrappedFukayaCategoriesDictionary; nonsqueezing to HeegaardFloer; Hamiltonian Floer filtrations and SH to DGFloer. BauerFurutaInvariants owns the four-dimensional closed-manifold invariant and explicitly excludes this three-dimensional SWF construction. SkeinLasagnaModules' decorated four-dimensional fillings are different objects; SymplecticGeometry's nested owners supply the cited geometric background.

### Pinned library audit

The pins agree with the plan: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following definitions were opened, including their actual hypotheses, rather than inferred from search hits.

| declaration | file and line at the pin | relevant content |
|---|---|---|
| `EuclideanSpace` | `Mathlib/Analysis/InnerProductSpace/PiL2.lean:113` | finite-product Hilbert norm carrier |
| `MeasureTheory.MeasureSpace.volume` | `Mathlib/MeasureTheory/Measure/MeasureSpaceDef.lean:368` | the volume field of a measure-space instance; Lebesgue measure needs the Euclidean instance |
| `MeasureTheory.integral` | `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean:157` | total integral, with zero outside its integrable/complete regime; the compact absolutely continuous action calculation has an integrable integrand |
| `Manifold.IsSmoothEmbedding` | `Mathlib/Geometry/Manifold/SmoothEmbedding.lean:70` | immersion plus topological embedding |
| `AddCircle` | `Mathlib/Topology/Instances/AddCircle/Defs.lean:189` | quotient by integer multiples of the period; the loop parameter here has period 1 |
| `fourierCoeff` | `Mathlib/Analysis/Fourier/AddCircle.lean:302` | negative-index Fourier character in the coefficient integral |
| `FreeAlgebra` | `Mathlib/Algebra/FreeAlgebra.lean:167` | native free associative algebra |
| `LaurentPolynomial` | `Mathlib/Algebra/Polynomial/Laurent.lean:87` | additive-monoid algebra on ℤ |
| `MvPolynomial` | `Mathlib/Algebra/MvPolynomial/Basic.lean:79` | additive-monoid algebra on finitely supported natural exponents |
| `Flow` | `Mathlib/Dynamics/Flow.lean:85` | continuous action laws; no hidden Hausdorffness or compact isolating neighbourhood |
| `TauCeti.SmoothTwoForm.IsSymplecticMap`, `IsSymplectomorphism` | `TauCeti/Geometry/Symplectic/Manifold/SymplecticMap.lean:96,221` | pullback preservation, respectively the diffeomorphism predicate; the README adds smooth embedding separately |
| `TauCeti.IsHZNormalized` | `TauCeti/Geometry/Symplectic/Capacity/HoferZehnder.lean:119` | compact interior support, nonnegativity and a nonempty open zero set |
| `TauCeti.SmoothTwoForm.IsContractibleHZAdmissible`, `contractibleHZCapacity` | `TauCeti/Geometry/Symplectic/Capacity/HoferZehnder.lean:196,222` | excludes contractible fast orbits, not all fast orbits |
| `TauCeti.contractibleHZCapacity_annulus_eq_top` | `TauCeti/Geometry/Symplectic/Capacity/Annulus.lean:240` | annulus theorem applies with squared radii 1 and 4 |
| `TauCeti.SmoothTwoForm.hamiltonianVectorField` | `TauCeti/Geometry/Symplectic/Hamiltonian/Manifold.lean:275` | inverse-flat convention; nondegeneracy makes the asserted equation valid |
| `TauCeti.IsLiouvilleDomain`, `IsLiouvilleCompletion` | `TauCeti/Geometry/Symplectic/Liouville/Domain.lean:88`; `TauCeti/Geometry/Symplectic/Liouville/Completion.lean:246` | compact regular level with outward field; completion adds complete flow and eventual entry into the domain |
| `TauCeti.IsDGAlgebra` | `TauCeti/Algebra/Homology/DG/Algebra/Defs.lean:155` | cohomological degree +1 and Leibniz rule |
| `TauCeti.DGAlgAugmentation` | `TauCeti/Algebra/Homology/DG/Algebra/Augmentation.lean:58` | DG algebra homomorphism to the trivially graded coefficient algebra |
| `Flow.exitTime` | `TauCeti/Dynamics/Flow/ExitTime.lean:135` | supremum of forward times staying in the set, with value 0 outside it |
| `ContinuousMap.sectionZeroCharge_eq_kronecker_thomClass` | `TauCeti/Geometry/Symplectic/Manifold/SectionZeroCharge.lean:333` | disk-local relative Euler/Thom pairing, not the general compact-surface boundary-twisting target of §4.1 |

Object searches found no existing general merodromy, ordinary Hofer–Zehnder or SWF carrier that the design silently duplicates. The contractible capacity, finite-type Liouville and native DG structures are explicitly consumed. Backticked imported names were resolved at these pins; the design has no claimed locally declared Lean API to compare with an absent Lean file.

### Direction and section checks

The dependency command returned:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 267 edges, 0 problem(s)
```

The section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against dc5b74c88388 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no upward or cyclic edge. The outputs do not certify the missing boundary-domain specification in R02. No automatic result was set aside as a false positive.

### Downstream use and filed fidelity

Downstream use: ellipsoid action and minimum capacity (Summary), 5 clauses: positive finite axes and model ellipsoid → §1.1; generalized characteristics → §2.1 and ConvexAnalysisAndDuality §3.7; action convention → §2.1 and DGFloer §6.1; action equals period and coordinate-period spectrum → §2.1; minimum equals `min a_j` → §2.2, AAO08 Theorem 1.3 and the explicit coordinate calculation. The minimum-attainment theorem remains cited, not claimed proved by the dictionary.

Downstream use: Chern–Simons–Dirac gauge change and torsion invariance (Summary), 5 clauses: closed oriented Spinᶜ three-manifold and determinant connection → §8.2; configuration and gauge action → §8.3; functional and normalization → §8.4; change `2π²([u]∪c₁)[Y]` → §8.4 and KMOS07 §4.2; torsion pairs to zero → AlgebraicTopology §§2.1, 6.4. The disconnected conventions of §8.3 are not silently replaced by connected ones.

Downstream use: exclusion of irreducible trajectories at wrong reducible ends (Summary), 5 clauses: connected Y and blown-up configuration → §§8.5, 9.1; critical-point type and normal eigenvalue → §9.1; finite-energy trajectory and end conditions → §9.2; radial equation and uniqueness at radius zero → §§8.4, 9.2; outgoing stable/incoming unstable exclusion → §9.2 and the exponential normal-model calculation. The sign of the downward field matches §10.3.

Filed text: 25 sections compared; departures: none.

The comparison is with the filed text of board issue 41461, including its Checks and supplier references, not merely the target titles. The mapping below records the whole specification. Corrections already authorized by earlier mathematical findings were checked against their repair rows and not treated as fresh departures.

| filed section, board issue 41461 | design location | result |
|---|---|---|
| Gromov width | 1.3 | reworded; intrinsic and relative forms retained |
| Cylindrical capacity | 1.4 | reworded; relative maximality qualified as previously corrected |
| Hofer–Zehnder capacity | 1.5 | reworded; ordinary versus contractible retained |
| Ekeland–Hofer–Zehnder capacity | 2.1–2.2, comparison in 2.5 | same content; explicit filtered-SH construction added |
| Ekeland–Hofer capacity | 2.3–2.5 | reworded with minimax carriers and index convention |
| Ellipsoid embedding function | 3.1 | reworded |
| Full filling | 3.2 | reworded |
| Infinite staircase | 3.3 | filed alternating form retained as staircase-shaped, beside the broader literature convention |
| Stabilized ellipsoid embedding function | 3.4 | reworded |
| Relative first Chern number | 4.1–4.3 | general bundle version retained; three-dimensional ECH specialization cited |
| Maslov potential | 5.3 | filed cyclic form retained; basepoint refinement corrected by earlier F04 |
| Legendrian contact differential graded algebra | 5.4 | corrected: F03, F04, F09 from the earlier repair; even jumps, graded coefficient and rational supercommutative qualifications retained |
| Lagrangian disk surgery | 6.1–6.2 | earlier corrected exact surgery and disjoint-interior form retained |
| Microlocal merodromy | 6.3 | carried; R01 is a mathematical defect in its cited cluster comparison, not a dropped filed clause |
| Liouville manifold | 7.1 | general complete-flow form retained; finite-type specialization cited |
| Pseudoholomorphic polygon | 7.2 | reworded; unperturbed and perturbed forms distinguished |
| Lagrangian brane | Scope and ownership | cited: WrappedFukayaCategoriesDictionary §§5.1–5.3, with gradings, orientations and local systems retained |
| Floer complex | Scope and ownership | cited: WrappedFukayaCategoriesDictionary §§6.1–6.5; geometry and operations remain there |
| Blown-up configuration space | 8.5 | corrected: earlier F05; connected model plus disconnected product |
| Seiberg–Witten trajectory moduli | 9.1–9.2 | corrected: earlier F05; connectedness explicit |
| Monopole Floer chain complex | 9.3 | corrected: earlier F05; coefficient and sign conventions retained |
| Monopole Floer homology | 9.4 | corrected: earlier F05, F06; filed uncompleted version kept beside completion |
| Seiberg–Witten Floer homotopy type | 10.1–10.3 | earlier downward-flow correction retained; R02 concerns the now-explicit correction term, R03 its added equivariant comparison |
| Chern–Simons–Dirac functional | 8.4 | corrected: earlier C01, determinant-flat reference rather than a flat full Spinᶜ connection |
| Seiberg–Witten configuration space | 8.3 | corrected: earlier F05, componentwise stabilizers |

No filed proved status was changed to conjectural. The filed brief itself treats the deep comparisons, compactness, gluing and invariance as cited background. The renamed WrappedFukayaCategoriesDictionary reference follows the filed text's placed owner; it does not transfer the construction to an unrelated roadmap. The Summary preserves the filed motivation as a shared dictionary for research, without inventing a downstream end theorem the filed motivation does not name.

### Wording, arrangement and research scope

The wording comparison included the sampled passages and further passages in §§1.2, 2.4, 4.3, 5.5, 6.1, 6.2, 8.4 and 10.1: normalization, the Fourier action, determinant reduction, augmentation, exact end primitives, compressing systems, the functional, and the index-pair definition. Source definitions, not just abstracts, were compared. No copied non-forced prose, table, figure or example list was identified. Shared formulas and standard names were treated as mathematics rather than copied expression.

KMOS07 has the largest source-key share before References. Its §4.1 combines configurations and blow-up, §4.2 introduces the functional, and §§4.3–4.7 run through four-dimensional equations and moduli before complexes. The dictionary instead separates three-dimensional carriers, boundary dynamics and homotopy stabilization; it imports the four-dimensional theory. Its prerequisites force `8.3→8.5→8.4→9.1→9.2→9.3→9.4`; the independent capacity and Legendrian strands come from different theories and sources. There is no one-to-one run reproducing that source's section arrangement. No computational algorithm, route-specific prime restriction, copied formalization or prohibited option/data placeholder occurs in the design.

Source independence: 27 passage comparisons across 19 cached works; no copied non-forced expression identified. Largest share KMOS07, 31 of 223 source-key mentions before References (counting locator clusters by their printed key). Its contents and section headings were compared: the dependency-based arrangement is independent.

Research link: the definitions support capacity comparisons of Artstein-Avidan–Ostrover (2008), exact cobordisms of Ekholm–Honda–Kálmán (2016), and monopole Floer theory and its stable refinement in Kronheimer–Mrowka–Ozsváth–Szabó (2007) and Manolescu (2003). This rests on AAO08 Theorem 1.3, EHK16 §1, KMOS07 §4 and Man03 §6.

Venue evidence for the headlines is AAO08 in [IMRN 2008, rnn044](https://academic.oup.com/imrn/article-abstract/doi/10.1093/imrn/rnn044/697105), KMOS07 in [Annals of Mathematics 165 (2007), 457–546](https://annals.math.princeton.edu/2007/165-2/p03), and Man03's Geometry & Topology 7 (2003) running heads. Central Legendrian notions also have the established survey [EN18, Surveys in Differential Geometry 25 (2020), 103–161](https://etnyre.math.gatech.edu/preprints/LCHsurvey.html). The recent filling and equivariant examples are applications of these published geometric and Floer notions, not newly invented substitutes. Native differential forms, smooth maps, Hilbert spaces, DG algebras and flows give the lowest interfaces, although the full Floer constructions remain substantial work.

Scope: mainstream mathematics — symplectic and low-dimensional topology. Headline venues verified: AAO08, IMRN 2008, rnn044; KMOS07, Annals of Mathematics 165 (2007), publisher records; Man03, Geometry & Topology 7 (2003), running heads. Recent preprints use these established capacity, contact and Floer notions.

## Beyond the filed text

The design adds model-domain and capacity-axiom sections, the rational equivariant index and loop-space carriers, general relative Euler/class constructions, the gauge-theoretic background, and explicit Conley and graded-suspension categories needed by its filed notions. The new repair adds finite-action SH maps and the low-action degree Check. Extra comparisons include the Pin(2) and cyclic equivariant refinements and the broader staircase convention. These additions were reviewed as mathematics; R02 and R03 concern the added precision/refinements, and R01 corrects an already filed comparison.

## Not verifiable

- EH90, FR78, Che02, HZ94 and KM07 remain the five settled uncertified texts. Their original theorem/page locators, including KM07's integral differential signs, were not verified against those books/articles. Accessible GR24, CHLS07, EN18 and KMOS07 provide the comparisons identified above; they do not certify every unread locator. No repeated request was made.
- Lean elaboration, inferred-binder checks and one-tactic probes are not available in this design lane; no `Suggested.lean` exists.
- The brief does not identify the roadmap author's mathematical-publication identity, so the personal-authorship comparison cannot be completed. Nothing read indicates that the central notions are private or personal mathematics.
- Literature invariance, compactness and minimum-attainment results were checked at their available statement locators, not reproved. The elementary calculations above do not purport to validate all of their proofs.

## Source issues

- **Misprint** in AK22 at §11, printed p. 63: the source says the degree-n low-action group identifies with relative H_n; it should be relative H_{2n}, consistently with Introduction (4); affects a stated result.
- **Misprint** in EN18 at Remark 3.4, printed p. 12 (published p. 114): the source says the basepoint degree is twice the rotation number; it should be minus twice that number, as the appended errata confirm; affects a stated result.
- **Error** in Man03 at §6, printed p. 907: the source says formal desuspension can alternatively be represented by the corresponding loop space; it should use the formal suspension-category object, as the appended erratum explains; affects a stated result.
- **Misprint** in CG24 at Definition 4.1, printed p. 34: the source says the disks are disjoint for every pair of indices, including equal indices; it should quantify only over distinct indices; affects a stated result.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "fe5bb77f0ecce7b355428a512f8eacc96874c7f0", "job": "REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~8", "model": "gpt-6-astra", "supplier_gaps": "add", "worker": "chris-3"} -->
