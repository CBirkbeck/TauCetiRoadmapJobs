# Review of ModularDataClassificationCertificates (pull request #6929 at bc026de)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 651 changed lines since `df213dd`. The previous width-convention finding is repaired, but row 6's sufficient condition for real nonnegative coefficients omits an independent reality hypothesis. The changed statements, their suppliers, six source texts, record preservation, automatic checks and Lean signatures were checked; three small corrections and one format note are nonblocking. Source-access limits are recorded below; no scope or licence decision remains outstanding from this review.

## R01 (P2) — Row 6's error bound does not establish coefficient reality

The proposed sufficient certificate can accept a nonreal coefficient, so it does not prove the stated real-nonnegativity target. In `TauCetiRoadmap/ModularDataClassificationCertificates/README.md`, row 6 of §3.4, lines 1435–1441, the target requires reality, but the certificate supplies a finite prefix, real main terms and `|c_i(n)−M_i(n)|≤E_i(n)≤M_i(n)`. Take the actual constant weight-zero function F=1+i with trivial representation, width one, exponent λ=−1 and pole bound N=0. Its gauged series is `(1+i)q`: every coefficient through index zero vanishes. At index 1 take M=E=1, and at every later index take M=E=0. The whole-tail inequalities hold, including `|1+i−1|=1≤1`, but Im(c(1))=1.

`TauCetiRoadmap/CertifiedModularFunctionComputation/README.md` §4.7, lines 1528–1538 and 1579–1581, explicitly requires independently proved coefficient reality. Add `∀i,n, Im(c_i(n))=0` to row 6's sufficient inputs. This retains the separate integrality target and the existing valid deduction `Re(c_i(n))≥M_i(n)−E_i(n)≥0`.

## C01 — The conflicting revision in #6418 needs a stated merge order

Both pull requests edit the dependency paragraph of §3.3.5 in `TauCetiRoadmap/ModularDataClassificationCertificates/README.md`. This head, lines 1184–1197, assigns the numerical eigenvalue/formal-codegree adapters locally; #6418, lines 1167–1171, adds `BasedRingsAndFusionGradings §4.2` for abstract based-ring formal-codegree integrality while retaining the numerical comparison here. A read-only three-way merge reproduces a conflict in that paragraph. The description names neither the competing revision nor an order. State which pull request is rebased on the other and preserve the distinction between the abstract supplier and this numerical adapter when resolving it.

## C02 — The blanket strengthened fingerprint classification includes unchanged statements

`goals/fingerprint-changes/ModularDataClassificationCertificates-65eb31ec.toml`, lines 1–7, marks all 22 recorded units `strengthened`. For example, the full bodies of README §1.1, line 39, and §2.2, line 297, are byte-for-byte unchanged from both main and the merge base; the new overview's reference to §3.4 imposes no new hypothesis or conclusion on either unit. Mark such inherited overview-only fingerprint changes `editorial`, keeping `strengthened` for actual statement changes, and regenerate the record with `tauceti-roadmap fingerprints --pr 6929 --kinds FILE`.

## C03 — Untouched text: the metadata omits the core designation for this algebra roadmap

`TauCetiRoadmap/ModularDataClassificationCertificates/metadata.toml`, line 1, contains only `topic = "math.QA"`. The roadmap develops algebraic modular data, fusion rules and their arithmetic classification, so the project's filing rule calls for `core = true`. This file is untouched by the change; add the designation in a separate pull request.

## N01 — Name the new conditional headline in the Lean module docstring

`TauCetiRoadmap/ModularDataClassificationCertificates/Suggested.lean`, lines 3–20, explains the missing full-admissibility carriers but does not name §3.4's new decorated-data conclusion or its actual-function and coefficient-map prerequisites. Add that explanation to the list of headlines not yet statable; no substitute predicate or signature is needed.

## Verified sound

Previous review dispositions: R01 repaired by “`P^h_λ=R_h⁻∘P_μ`” and the explicit transported subspace at README lines 1562–1583; the two former counterexamples are now Checks at lines 1678–1683. C01 repaired by “Theorem 1, printed p.227” and the c=1,d=0 comparison at lines 1142–1155, checked against the scan. C02 repaired by “On every decorated record” and the global relation at lines 1602–1610. C03 repaired by named owners at lines 1288–1293, the revised Needs paragraphs, and the explicit hypothesis sentence at lines 1760–1761. C04 repaired by the description's opening “This PR adds §§3.3.6, 3.4 and 3.4.1–3.4.3”; it now also says that no existing section, layer or Lean declaration is removed. N01 repaired: the source discussion states the theorems and their limitations without narrating the audit.

The unchanged seeded sections were read as context, not reopened as independent revisions. The table includes their convention witnesses, every new mathematical interface, and the original Lean headlines used by the changed text. Source verification of the new references to Ng–Rowell–Wen remains limited as recorded below.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.1 cyclotomic evaluation and conjugation | N=1, ζ=1; N=2, ζ=−1 | Φ₁=X−1, Φ₂=X+1; evaluation gives 0; ζ⁻¹=ζ in both cases | agrees | unchanged context |
| §1.2 dimensions and squared dimension | rank-one datum; semion S=[[1,1],[1,−1]] | d=(1); D²=1. Semion d=(1,1); D²=2; SS†=2I | agrees | unchanged context |
| §1.2 Verlinde associativity and unit | fusion of C₂ | Nᵢⱼᵏ=δₖ,ᵢ₊ⱼ; both associativity sums=δₗ,ᵢ₊ⱼ₊ₖ; N₀ᵢʲ=δᵢʲ | agrees | unchanged headline |
| §1.2 charge matrix and raw equivalence | r=0 carrier; identity relabeling; transposition of two nonunit labels | empty charge matrix defined; identity preserves S,T,C; transposition squared=id | no NeZero binder needed by chargeMatrix | unchanged context |
| §1.3 categorical convention | C₃, ω³=1, ω≠1 | raw S₁₁=ω; categorical S₁₁=ω²; conjugation returns ω; p⁺=1+2ω=i√3 | agrees | unchanged context |
| §2.1 twelve lift relations | rank one, c=0, α=0,1 | α=0: s=t=1; α=1: s=−i, t=e^(πi/6), s²=(st)³=−1, s⁴=1 | agrees | unchanged headline |
| §2.2 squared Egyptian fractions | d=(1,1); q=2,s=1 | D²=2; denominators=(1,1); Σ1/sᵢ²=2; after two units: 0=0 | agrees; unqualified q≤r/4 would fail | unchanged context |
| §3.1 rank one | N=0,1,2; normalized datum | S=T=C=1, D²=p⁺=1; all core powers equal 1 | agrees; already labelled sanity check | unchanged headline |
| §3.1 rank two, row 1 | d=±1, h=1/4 or 3/4 | t=±i; N₁₁¹=d−1/d=0; balancing gives −1=t² | four distinct raw members | unchanged headline |
| §3.1 rank two, other rows | d=(1±√5)/2, paired spins | d²=d+1; N₁₁¹=d−1/d=1; balancing becomes t²+dt+1=0 | four additional raw members | unchanged headline |
| §3.2 and §3.4 row 1 scope | ranks 2,3,12 | rank 2: eight; rank 3 requires realization; rank 12 with any lifted level 7 has ExceptionalFree=false | hypotheses retained | none |
| §3.3.1 level_dvd | n=1, r=0 | translation order=1; 1 divides 321253732800; GL₀ has one element | boundary consistent | unchanged headline |
| §3.3.3 finite S fibres | r=1, fusion key 1; r=2, C₂ key | fibre sizes 1 and 2; bounds 1¹=1 and 2²=4 | agrees | unchanged headline |
| §3.3.5 finite dimension bound | B=∅; B={(1)} | empty class allows H=0; rank-one coefficient=1 and Σ1/√x=1 | agrees | unchanged headline |
| §3.3.5 fixed prime support | K=ℚ, P=∅, rank one | δ=d₀=x₀=1; outside-P valuations=0; all nonempty subsums=1; H=1 | agrees | unchanged headline |
| §3.3.5 affine/projective conversion | x=(1/2,1/2); x=(1) | (−1,1/2,1/2) sums to 0; proper subsums −1,±1/2,1; (−1,1) has subsums ±1 | nondegenerate; fixing −1 fixes scale | none |
| §3.3.5 Evertse admissibility | c=1,d=0; S-unit coordinates | outside-S absolute values=1; product over S=1; right side cH^d=1 | equations (6)–(8) apply | previous C01 repaired |
| §3.3.5 Evertse 1995 conversion | two-variable affine equation; fixed last coordinate 1 | homogeneous carrier has 3 coordinates, dimension 2; scaling t·1=1 forces t=1 | theorem's n≥2 met; one-variable case separate | none |
| §3.3.5 counting places | K=ℚ, P={2,3} | finite-prime count=2; S={2,3,∞} has size 3 | cannot substitute 2 for s | none |
| §3.3.5 counts versus bounds | singleton sets {m}, m∈ℕ | each cardinality=1; maximal coordinate=m is unbounded | count alone gives no uniform coordinate bound | none |
| §3.3.6 categorical order | r=12; r=1 | r=12: 2¹⁶·3⁸=429981696; r=1 bound=(2²⁶·3²)^(1/3)>6 | arithmetic agrees with BNRW 3.15 | none |
| §3.3.6 normalized level | N≤429981696, N∣n∣12N | n≤12·429981696=5159780352 | conclusion conditional on positive exact levels | none |
| §3.3.6 finite matrix/group bound | n=1; n=2; n=3 | matrix counts 1,16,81; SL₂ orders 1,6,24 respectively | each ≤n⁴ | none |
| §3.3.6 factorization without surjectivity | Γ=1, H=SL₂(𝔽₂), ρₙ=id | range ρ size 1; range ρₙ size 6; 1≤6≤16 | inclusion holds; equality needs surjectivity | none |
| §3.3.6 quotients and uniformity | SL₂(𝔽₂)≅S₃; quotient by A₃; n≤L=2 | quotient order 2; image orders 1 or 6; each ≤2⁴=16 | nonabelian and quotient controls pass | none |
| §3.3.6 bounded group indices | order bound 2 | possible group isomorphism types: 1,C₂; scalar coordinates still range over ℂ | finite group indices do not bound parameters | none |
| §3.4 row 2 pole bounds | trivial ρ, F=J^m | leading physical exponent=−m; m=0,1,2 gives 0,−1,−2 | fixed representation gives no uniform pole bound | none |
| §3.4 row 3 exact coordinates | P:ℂ²→ℂ², P(x,y)=(x,0) | image dimension 1, kernel dimension 1; lift (z,0)+kernel (0,t)=(z,t) uniquely | proper image and nonzero kernel retained | none |
| §3.4 row 4 finite equality | scalar constants 0,1; λ=−1 | both principal parts=0; coefficient at index 1 is 0 versus 1 | augmentation is necessary | none |
| §3.4 row 4 direct cutoff | trivial scalar k=0, λ=0, N=0 | supplier L_S=2; upper index=1; key includes coefficients 0 and 1 | constant detected | none |
| §3.4 row 4 scalar Sturm interval | weight K=0, index=width=1, m=1 | B=0; comparison interval [−1,−1]; clearing raises −1 to 0 | signed endpoints retained | none |
| §3.4 row 5 integrality routes | (1−X)⁻¹; 2c=1; 0c=0 | coefficients all 1; c=1/2 lacks divisibility; resonant c=1/2 remains possible | exact divisibility and resonant witnesses necessary | none |
| §3.4 row 6 real-part inequality | c=1+i, M=E=1 | norm error=1≤1≤1; Re c=1≥0; Im c=1≠0 | reality does not follow | R01 |
| §3.4 row 6 cancellation | c=−1/20, M=0,E=1/10 | error=1/20≤1/10; E≤M is false | certificate correctly rejects undominated cancellation | none |
| §3.4 row 7 no-loss enumeration | candidate set ∅; one actual valid object | candidate soundness vacuous; coverage false; finite-list iff false | no-loss remains an independent input | none |
| §3.4 row 8 raw equivalence | rank-two h=1/4 versus h=3/4 | unit-fixed permutation group is trivial; twists i and −i differ | Galois conjugates are not raw equivalent | none |
| §3.4 exponent representative | h=2, λ=0, t=−1 | κ=−1; μ=−1/2; exp(2πiμ)=−1; other κ=0 gives +1 | unique permitted representative | previous R01 repaired |
| §3.4 same actual frequency | h=3, κ=−2, λ=1/2, n=2 | μ=−1/2; ℓ=4; μ+n=3/2=(λ+ℓ)/3 | exact coefficient reindexing | none |
| §3.4 inclusive principal transport | h=2,κ=−1; n=0,1 | ℓ=−1,1 respectively; n≤0 iff ℓ≤0 | retains width-one index zero | none |
| §3.4 finite principal interval | (h,κ,N)=(2,−1,0); (3,−2,4) | first interval [1,0] empty; second [0,0], with ℓ=−2 | floor formula agrees | none |
| §3.4 principal-image/kernel identities | R injective; Q̃=0 | R(PF)=0 iff PF=0; W=P⁻¹(0)=ker P | empty principal image can retain kernel | none |
| §3.4 width-h bounded space | trivial ρ,h=2,λ=0,N=1,F=J | c(−2)=1, so F∉W²₁; width-one P₀⁻¹(Q₁) contains F | former mismatched spaces now distinguished | previous R01 repaired |
| §3.4 arithmetic under reindexing | h=2,κ=−1; a(0)=2 | c(−1)=2; off-residue c(0)=0; integrality and nonnegativity hold on both grids | inverse reads every original coefficient | none |
| §3.4 global decorated relation | trivial datum, constants 0 and 1 | raw data equal; permutation action trivial; 0≠1, so decorations inequivalent | raw converse correctly excluded | previous C02 repaired |
| §3.4 conditional iff and uniqueness | two tags in one orbit; empty Target | first: two candidates, one selected representative; second: Q=∅, both iff sides false | exact transports give both directions | none |
| §3.4.1 full sums and inclusive zero | λ=0,N=1,F=1 | α=−1; ordinary factor=q; gauge coefficient 0 occurs at ordinary index 1 | no off-by-one loss | none |
| §3.4.1 coefficient uniqueness | series 1 and 1+q^(B+1) | coefficients through B equal; coefficient B+1 is 0 versus 1 | full-sum identity is essential | none |
| §3.4.2 qualified finite-kernel bound | trivial ρ,k=0,λ=−1; b=1 | supplier B=0; λ+b=0; constant lies in kernel and positive key has one coordinate | dim kernel=1≤1 | qualification inherited from cited supplier |
| §3.4.2 S=0 case | trivial ρ,k=0,λ=0; b=0 | supplier threshold 0 met; P₀ injective; dim kernel=0≤0 | S=0 only under shifted-injectivity qualification | none |
| §3.4.3 canonical representatives | L={a,b,c}, a∼b, c separate | canon(a)=canon(b); canon(c) distinct; equality classes have sizes 2 and 1 | iff and uniqueness agree | none |
| Gannon source cross-reference | η⁻⁴ multiplier, k=0 | c=−7/6 is not integral; −Trλ+c is integral | reference (25) should be (24) | source misprint below |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.3.5 | SubspaceTheorem §8.2 | yes, main | yes | affine nondegenerate S-unit finiteness; coefficients all 1; the arithmetic adapters remain local |
| 3.3.6 | ModularRepresentationCertificates §§4.1–4.2 | yes, main | yes | finite-image/factorization witnesses; n⁴ is the local finite-carrier deduction |
| 3.4 row 1 | BraidedFusionAndModularData §§1.1,2.2,3.1–3.2 through §3.2 | yes, main | yes | trace, Verlinde, Gauss sums and projective action only; categorical exclusions remain explicit hypotheses |
| 3.4 row 2 | VectorValuedModularFunctions §§2.1–2.2 | yes, main | yes | actual Laurent expansion and integer-lift transport |
| 3.4 row 2 | PrincipalPartsOfVectorValuedModularForms §§1.1,4.1 | yes, main | yes | chosen exponent, inclusive map and separately bounded space |
| 3.4 row 3 | PrincipalPartsOfVectorValuedModularForms §§2.1,4.1 | yes, main | yes | finite kernel, actual image/kernel coordinates; restrict to the exact transported finite subspace |
| 3.4 row 4 | PrincipalPartsOfVectorValuedModularForms §§2.1d,4.2,4.2a | yes, main | yes | direct cutoff has unit-circle and complete-expansion hypotheses; ODE branch is separately qualified |
| 3.4 row 4 | VectorValuedModularFunctions §§4.1–4.2 | yes, main | yes | congruence containment, all-cusp clearing, strict-width Sturm interval |
| 3.4 row 5 | CertifiedModularFunctionComputation §§4.1–4.2,4.6 | yes, head | yes | full analytic identification, integer module/product/divisibility and resonant inputs |
| 3.4 row 6 | CertifiedModularFunctionComputation §4.7 | yes, head | only with independent reality | R01: the consumer's sufficient-input list omits that hypothesis |
| 3.4 row 7 | SubspaceTheorem §8.2 | yes, main | yes | finiteness, not effective enumeration |
| 3.4 row 8 | PrincipalPartsOfVectorValuedModularForms §4.2 | yes, main | yes | repeated eigenvalues, zero spaces, exact component relations and kernel freedoms |
| 3.4 dictionary | VectorValuedModularFunctions §§2.1–2.2,4.2 | yes, main | yes | local reindexing and period substitution; also explicitly instantiated in ModularRepresentationCertificates §3.2 |
| 3.4 dictionary | PrincipalPartsOfVectorValuedModularForms §§1.1,2.1a–2.1c,4.1–4.3 | yes, main | yes | applied at μ; image restriction handles empty components, without pretending P_λ is supplied at width h |
| 3.4 assembly | ModularRepresentationCertificates §4.3 | yes, main | yes | entry soundness, no-loss, invertible transports, predicate equivalences and fixed-entry coverage |
| 3.4 Needs | VectorValuedModularFunctions §§2.1–2.2,4.1–4.2 | yes, main | yes | the branch qualifications are retained |
| 3.4 Needs | PrincipalPartsOfVectorValuedModularForms §§1.1,2.1,4.1–4.3 | yes, main | yes | complete actual principal/image/kernel and comparison statements |
| 3.4 Needs | CertifiedModularFunctionComputation §§4.1–4.2,4.6–4.8 | yes, head | yes, subject to R01 | finite filters are only necessary conditions |
| 3.4.1 | VectorValuedModularFunctions §§2.1–2.2,4.1–4.2 | yes, main | yes | actual expansions, gauge transport and qualified comparison |
| 3.4.1 | PrincipalPartsOfVectorValuedModularForms §§1.1,2.1,4.1–4.3 | yes, main | yes | inclusive map, actual bounded space and augmentation |
| 3.4.1 | CertifiedModularFunctionComputation §§4.1–4.2,4.6–4.8 | yes, head | yes | same-object full-sum bridge and independent all-degree arithmetic |
| 3.4.2 | PrincipalPartsOfVectorValuedModularForms §§1.1,2.1a–2.1c,4.1–4.3 | yes, main | yes | b is the supplier's qualified shift, satisfying Re(λ_j+b_j)≥B |
| 3.4.2 | CertifiedModularFunctionComputation §4.2 | yes, head | yes | complete coefficient identification; no new kernel theorem |
| ownership paragraph | ModularRepresentationCertificates §§4.1–4.3 | yes, main | yes | factorization and relative assembly retain their existing owner |

Downstream use: §3.4 decorated classification, 8 clauses: raw rank-dependent domain → §§1.2,2.1,3.1–3.2; actual functions → VectorValuedModularFunctions §2.1; width/exponent transport → §3.4 dictionary; bounded coordinates → PrincipalPartsOfVectorValuedModularForms §4.1 restricted by Q̃_N; all-degree arithmetic → CertifiedModularFunctionComputation §§4.6–4.7, with R01's reality input; no-loss finite coordinates → §3.4 hypothesis 4; global datum/function equivalence → §3.4 lines 1602–1610; unique representatives → §3.3.4 and ModularRepresentationCertificates §4.3.

Downstream use: §3.3.6 congruence-image bound, 5 clauses: categorical raw order → BNRW Proposition 3.15 and §2.1; positive lift level/divisibility → §2.1 and the explicitly assumed II.4(1); actual quotient factorization → ModularRepresentationCertificates §§4.1–4.2; range/quotient cardinality → native matrix subtype and finite injection/surjection bounds; finite raw reconstruction → §3.3.4's separate coverage and finite-fibre hypotheses.

Downstream use: §3.4.3 canonical raw classification, 4 clauses: finite sound raw list → §3.3.4; complete orbit coverage → §3.3.4 hypotheses 1–4; equivalence laws → §1.2; representative selection and equality iff → §3.4.3's exact Q/canon hypotheses. These clauses assert uniqueness of the chosen representative, not of its permutation witness.

- Source texts read: six. Checked BNRW Proposition 3.15, Theorem 3.19, Remark 3.18, Algorithm 4.1, Remark 4.2, Proposition 4.3, Question 4.6 and references [25]–[26]; Evertse84 Theorem 1 and equations (6)–(8), printed pp.226–227, including the page images.
- Further source locators: Evertse95 Theorems 3–4, the proof of Theorem 3, Lemma 6 and references [3],[6]; Evertse96's use of Theorem 1 of [4] and references [4],[6]; Gannon Definitions 2.1–2.2, equation (23), Theorem 3.2 and its p.12 sketch/reference 6; Whalen Definition 1 p.3, Appendix A Corollary 2 and Appendix B Theorem 8 p.13. Whalen's exact normal/unitary/finite-image restrictions were confirmed.
- Pinned library definitions opened: `Set.unit` and `Set.unitEquivUnitsInteger`, Mathlib/RingTheory/DedekindDomain/SInteger.lean:195,211; `TauCeti.IsNondegenerateSolution`, TauCeti/NumberTheory/UnitEquation/Nondegenerate.lean:72; `Matrix.SpecialLinearGroup`, Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:71; `Fintype.card_le_of_injective` and `card_le_of_surjective`, Mathlib/Data/Fintype/Card.lean:239,269. The predicates require units and nonempty-subsum nonvanishing, not merely nonzero total sum.
- Library near-matches are matrix subblocks, SL-to-GL maps and generic involution facts, not these classification theorems. All 22 elaborated signatures were checked at the pin; chargeMatrix legitimately needs no NeZero instance. The nine admitted theorems survived separate simp/rfl/infer_instance attempts; the rank-one theorem is already expressly labelled a sanity check. The complex counterexample inequality elaborated without sorry.
- Automatic results: the targeted build, dependency check, section check and supplier-gap check have no reported failure. Independently rerun output: `depcheck: 64 roadmaps, 227 edges, 0 problem(s)`; `sections: 0 finding(s) against df213dda2089 (CYCLE, UNRESOLVED and HELD block)`. Direct Lean elaboration succeeded with exactly nine sorry warnings.
- Record and scope: all three original layers and their subjects remain; no old heading, result or Lean declaration was deleted. The only other changed roadmap is the explicitly authorized CertifiedModularFunctionComputation, plus the two authorized fingerprint records. The record validation reports 23 transitions, one editorial and 22 strengthened, with no record problems; C02 concerns the mathematical classification of inherited changes.
- Cross-roadmap citations: the 24 grouped citations above were resolved against main, except the pull request's own CertifiedModularFunctionComputation read at this head. Exact width/support arithmetic was also tested in 6,468 integer cases, including empty intervals; no mismatch occurred.

Overlap check: read ModularRepresentationCertificates, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation, HopfBraidingAndDoubles, TypeAFusionReconstruction and BraidedFusionAndModularData, plus VectorValuedModularFunctions. Relative assembly belongs to ModularRepresentationCertificates §4.3; local coefficient transport to VectorValuedModularFunctions §2.2; principal coordinates and finite kernels to PrincipalPartsOfVectorValuedModularForms §§2.1c,4.1; full-sum transport and arithmetic to CertifiedModularFunctionComputation §§4.2,4.6–4.7. HopfBraidingAndDoubles owns finite-double models; TypeAFusionReconstruction owns categorical type-A reconstruction; BraidedFusionAndModularData owns categorical trace identities. None duplicates this change's conditional raw-data consumer. The #6418 conflict is C01; #5447 retains the coefficient supplier's ownership.

Source independence: changed passages only: 12 passages compared with six sources, with no copied prose or reused tables found. BNRW has the largest share in the changed body: 14 named-result mentions, counting repetitions; Gannon has nine. No layer was added, removed or reordered, so arrangement comparison was not required. The unread Ng–Rowell–Wen passages are excluded from this wording certification.

Research link: the added sections support the low-rank modular-data classification in Ng–Rowell–Wen (2023 preprint), combining the categorical rank-finiteness context of Bruillard–Ng–Rowell–Wang (2016), S-unit finiteness of Evertse (1984,1995) and principal-part theory of Gannon (2014). This rests on the README and the latter source texts read here.

Scope: mainstream mathematics — added statements rest on Bruillard–Ng–Rowell–Wang, J. Amer. Math. Soc. 29 (2016), Gannon, Springer (2014), Evertse, Compositio Math. 53 (1984) and 101 (1996) (Numdam scans read). The decorated statement, which the README says no paper states, instantiates ModularRepresentationCertificates §4.3 as the previous review asked.

## Not verifiable

- Ng–Rowell–Wen arXiv:2308.09670v2: the source-service request was stopped after more than eleven minutes without returning readable text; the new references to Proposition II.4(1), Definition II.5, equations (39)–(41) and Appendix G were checked for consistency with the retained roadmap, not against that source.
- Evertse, Inventiones Mathematicae 75 (1984), Theorem 1: the original text was not read; its role was confirmed in the author-hosted Evertse95 Lemma 6 and Evertse96's reference [4], without certifying the original quantitative theorem.
- No Lean proof of the new decorated classification was attempted: the full raw-admissibility and actual vector-valued coefficient interfaces remain roadmap targets; N01 records the missing docstring explanation.

Automatic checks set aside as false positives: the six uses of “catalogue” describe the finite mathematical input/candidate sets and their coverage, not process residue.

## Source issues

- **Misprint** in Gannon at §3.2, the sentence preceding equation (26), printed p.11: the source says the right side of (25) is integral; it should be the right side of (24), namely −Trλ+c(ρ,w); affects nothing.

## For the human reviewers

- none
