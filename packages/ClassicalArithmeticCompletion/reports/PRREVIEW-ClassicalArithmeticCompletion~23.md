# Review of ClassicalArithmeticCompletion (pull request #9796 at 1a49267)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `ce70b86`. I checked §5.26's presentation, extension and character correspondences, conductor criterion, completeness hypotheses and ten Checks against its prerequisites and the pinned libraries. No blocking finding remains; the two small corrections and three format notes from the previous review remain nonblocking. The cited Neukirch text was unavailable legally, leaving its locators and wording for human verification.

## C01 — The ray-class argument would benefit from the precise library citations already available

An implementer is not pointed to the existing residue–sign surjectivity or to the transition compatibility used by the conductor argument. In `TauCetiRoadmap/ClassicalArithmeticCompletion/README.md`, lines 11245–11247 attribute the first to approximation; line 11278 says “If the subgroup contains the kernel for `𝔫`, the extension lies in the ray class field of `𝔫`, and conversely.”

The pin supplies `TauCeti.GlobalNumberFields.residueSignHom_surjective` in `TauCeti/NumberTheory/NumberField/Global/RayClass/CongruenceQuotient.lean`, line 147; both exactness statements in `RayClass/Exact.lean`, lines 397 and 402; and `TauCeti.ClassFieldTheory.restrictNormalHom_rayClassArtinEquiv` in `TauCeti/NumberTheory/ClassFieldTheory/ClassFields/Tower.lean`, line 70. Would cite these in the corresponding sentences and the Needs line. The conductor reading additionally uses `isAdmissibleModulus_iff_abelianConductor_dvd` in `Global/AdmissibleModulus/Basic.lean`, line 227. These are existing inputs, so this is a citation clarification, not an unowned prerequisite.

## C02 — The finite-search sentence does not specify an additional theorem

A reader cannot tell what is promised beyond the preceding finite bijections. In §5.26(b), `TauCetiRoadmap/ClassicalArithmeticCompletion/README.md`, line 11254, “this set is listed by a finite search, and completeness of the list is a theorem” supplies neither a list nor its defining conditions. Would replace that sentence with “Since the ray class group is finite, both sets in the bijections are finite,” or specify the intended mathematical completeness statement.

## N01 — The supplier and reference lists omit §5.26's inputs

The ClassFieldTheory Layer 13 contract at line 16924 lists Kronecker–Weber only, the GlobalNumberFields contract at line 17036 lists Layers 4–9 only, and Layer 5's Dependencies omit the new inputs. Would append the ray-class inputs used by §5.26 and its Neukirch reference to the corresponding lists.

## N02 — The weak-approximation name lacks its namespace

In §5.26's Needs line, line 11295, write `TauCeti.GlobalNumberFields.weakApproximation_denseRange`; that is the declaration in `TauCeti/NumberTheory/NumberField/Global/Approximation/Weak.lean`, line 211.

## N03 — The completeness conditions would read more precisely as hypotheses

In §5.26, lines 11257–11273, formulations such as “verify `A = RC`” and “Apply one of them” would be clearer as implications with explicit hypotheses, matching the surrounding mathematical statements.

## Verified sound

**Previous review.** It read this same head and raised no findings. C01 remains applicable as a citation clarification: “By the Chinese remainder theorem and weak approximation” still replaces a direct library citation, and the transition theorem is still unnamed. C02's “completeness of the list is a theorem” is unchanged. N01–N03 are likewise unchanged. No repair is claimed and no untouched, unrelated section is reopened.

The headline inventory in the opening remains power reciprocity; Christol and Cobham; Smyth, Siegel and Schinzel–Zassenhaus; and Fröhlich–Taylor. Neither that inventory nor any Lean declaration changes. The change adds a presentation-and-comparison section to Layer 5, not another foundational ray-class carrier.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Modulus and U, line 11245 | ℚ, (5) and (5)∞ | U has 4 and 8 elements respectively; adjoining a real sign doubles its size | agrees | none |
| Prime-to condition and residue | α=1/2 and 5, modulus (5) | v₅(1/2)=0, residue=3; v₅(5)=1, so 5 is excluded | agrees | none |
| Residue–sign surjectivity | ℚ, (5)∞ | −2 maps to (3,−); 4 maps to (4,+); −3 maps to (2,−) | agrees with native theorem | C01 |
| Exact sequence, lines 11246–11247 | ℚ, (5) | unit image={1,4}; 4/2=2 ray classes; ordinary class group has order 1 | exact | C01 |
| Principal-class orientation | ℚ, (5)∞, I=(2) | residue of 2 is 2; I maps to u, whereas u⁻¹ has residue 3 | stated orientation correct | none |
| Presentation (a) | ℚ, (5), I=(2), R=(1) | relations 4u=0, 2u=0, I=u give C₂; exact sequence also gives C₂ | agrees | none |
| Presentation with real signs | ℚ, (5)∞ | relations 4u=0, 2t=0, 2u+t=0 give C₄; ray class order=4 | agrees | none |
| αₖ prime to the modulus | ideals Iᵢ prime to 𝔪₀ | at each dividing prime, v(αₖ)=ΣRₖᵢ·0=0, including negative exponents | agrees | none |
| Smith form and order | A=((2,1),(0,2)) | det A=4; PAQ=diag(1,4); cokernel=C₄ | agrees | none |
| Route of (a), lines 11277–11278 | ℚ,(5), relation I²u⁻² | replacing I by u leaves 1; remaining kernel in U is {1,4}, the unit image | agrees with exactness | none |
| Degree/index bijection (b) | ℚ,(8)∞; d=1,2,3,4 | subgroup counts=1,3,0,1; extension counts=1,3,0,1 | agrees | none |
| Character-subgroup bijection | G=C₂² | subgroup indices 4,2,2,2,1 equal annihilator orders 4,2,2,2,1 | agrees in both directions | none |
| Finiteness sentence | G=C₂² | 5 subgroups total; 3 have index 2; the corresponding character set also has 3 members | finite, unspecified extra promise | C02 |
| Exact-conductor criterion | ℚ,(8)∞ | kernels to (8) and (4)∞ are {1,7} and {1,5}; fixed fields have conductors 8 and 4∞ | agrees | C01 |
| Full-conductor example | H={1,3} in (ℤ/8)× | H contains neither {1,7} nor {1,5}; fixed field ℚ(√−2) has conductor 8∞ | agrees | none |
| Direct verification of U's relations | generator 2 modulo 5 | powers=1,2,4,3,1; relation lattice=4ℤ, not 8ℤ | required | none |
| Direct verification of ideals and words | ℚ,(5), I=(2), ε=−1 | (2)≠(1); ε has word u² since 2²=4=−1 modulo 5 | required | none |
| Unimodular changes | P=((1,0),(2,−1)); Q=((0,1),(1,−2)) | det P=det Q=−1; PAQ=diag(1,4); P²=1 | correct coefficient convention | none |
| Generation from Minkowski primes | ℚ(√−14), I=p₃ | bound=4.764…; p₂p₃²=(2+√−14), norm 18; p₃p₃′=(3), norm 9 | sufficient | none |
| Relations certified through A=RC | ℚ, R=(2), A=(1) | range R=2ℤ, ker φ=ℤ; 1=2C has no integer solution | rejects incomplete R | none |
| New ideals use columns of P⁻¹ | same A and P | J₁=p₂p₃², J₂=p₃⁻¹; J₁ principal, J₂ has order 4; 3J₂=p₃′ integral | agrees | none |
| Full units from rank-size family | ℚ(i), rank 0 | empty-family regulator=1=R_K; generated subgroup has order 1, μ_K has order 4 | torsion hypothesis necessary | none |
| Unit-index divisibility | ℚ(√2), ε=1+√2 | [G:⟨ε,−1⟩]=1 divides [G:⟨ε²,−1⟩]=2; testing only p=3 does not exclude index 2 | completeness clause necessary | none |
| Finite index alone insufficient | ℚ,(5), omit nontrivial unit generator | unit subgroup index=2; resulting presentation C₄, correct ray group C₂ | negative control works | none |
| Check 1 | ℚ, (5) and (5)∞ | orders 2 and 4; fields ℚ(√5) and ℚ(ζ₅) have degrees 2 and 4 | true | none |
| Check 2 | ℚ,(8)∞ | three order-2 subgroups; one trivial subgroup; character orders ≤2 although full group order=4 | true | none |
| Check 3 | faithful χ of C₄, χ³ | both kernels={0}; both generate the same character subgroup of order 4 | true | none |
| Check 4 | ℚ, I=(2), R=(1), α=1 | class group order=1; relation lattice=ℤ; nevertheless (2)≠(1) | true | none |
| Check 5 | A=(1), exact intervals over ℚ | determinant·regulator=1<2; 1∉2ℤ, so A=RC fails | true | none |
| Check 6 | ℚ, I=(5), modulus (5) | ordinary ideal relation (5)=(5) holds; v₅(I)=1≠0 | no ray class, as stated | none |
| Check 7 | ℚ,(5), no ideal generators | u⁴=1 and u²=1 give order 2; empty unit word leaves order 4 | true | none |
| Check 8 | ℚ(i), unit list (i) | rank=0; list length=1; ⟨i⟩={1,i,−1,−i}, order 4 | true | none |
| Check 9 | ℚ(√−14), no ideal generators | relation lattice ℤ⁰=0 is complete; generated class subgroup order 1≠4 | true | none |
| Check 10 | 𝔪=1 | residue ring is zero ring, its unit group has one element; no signs; presentation reduces to ℤᴺ/Λ_I | true | none |

For the matrix rows above, A=((2,1),(0,2)), P=((1,0),(2,−1)) and Q=((0,1),(1,−2)); rows are displayed, while relation vectors are columns. For (8)∞ the third quadratic subgroup {1,3} fixes ℚ(√−2), and the other two fix ℚ(√2) and ℚ(i).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.26 | GlobalNumberFields Layer 2 | yes, Completed/GlobalNumberFields/README.md, line 279 | yes | moduli, prime-to ideals, ray classes, transition maps, exact sequence and finiteness |
| 5.26 | ClassFieldTheory §13.1 | yes, TauCetiRoadmap/ClassFieldTheory/README.md, line 1879 | yes | ray class field, Artin isomorphism and largest abelian extension with conductor dividing 𝔪 |

- Sources: one added citation, Neukirch VI §§1, 6–7; zero locators verified against its text, because the sources service returned uncertified/paywalled. No new locator is marked unverified in the README. All fifteen seeded targets are unchanged and unaffected; §3.40 was read as a prerequisite, not reopened as a source audit.
- Library evidence: opened 16 relevant definitions/theorems at the pins, including `Modulus` (RayClass/Modulus.lean:115), `residueSignHom` and its surjectivity (CongruenceQuotient.lean:112,147), `residueSignRayClass` and exactness (Exact.lean:321,397,402), ray-class-field maximality and Galois comparison (ClassFields/RayClassField.lean:215,272), conductor characterization (AdmissibleModulus/Basic.lean:227), transition compatibility (ClassFields/Tower.lean:70), and finite duality (Mathlib/GroupTheory/FiniteAbelian/Duality.lean:72,81).
- Prerequisites: both external supplier citations resolved on main; internal §§3.22, 3.24, 3.40, 5.1, 5.2, 5.3, 5.3a, 5.11a, 5.18 and 5.22 read. They supply column-lattice conventions, generation, full relations and unit completeness without a new dependency cycle.
- Record and placement: removing precisely the 54 added lines recovers the merge-base README byte for byte; all eight layers and every old item remain. §5.26 follows §5.25 before Examples; no list, metadata, Lean or fingerprint changes. `core = true` is present; the diff outside the two authorized roadmap folders is empty.
- Automatic checks: all worker checks passed, including the targeted build and supplier-gap check; independent dependency output: `depcheck: 165 roadmaps, 1118 edges, 0 problem(s)`; independent section output: `sections: 0 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD block)`.
- Lean: `lake env lean` on `TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean` exited 0 with 45 `sorry` warnings and no other diagnostics; no changed declaration requires a new binder comparison or one-tactic probe.
- Pull-request text: the title and description correctly say this adds §5.26 and identify its presentation and extension correspondence; no removal, renumbering or supplier loss is concealed. EffectiveDiophantineMethods does not actually cite this new section at this head; its references to ClassicalArithmeticCompletion concern §§7.64, 7.70 and 7.75, so no dependent clause there was changed by §5.26.
- Filed text: none found.

Downstream use: §5.26(a), five clauses: modulus and U → GlobalNumberFields Layer 2 / `residueSignHom`; ray class exactness → `mulExact_unitsResidueSignHom_residueSignRayClass` and `mulExact_residueSignRayClass_rayClassToClassGroup`; complete ideal relations → §5.2 and §§5.11a, 5.22; full units → §§5.3, 5.3a, 5.22 with the explicit torsion condition; presentation invariants → §§3.22, 3.24, 3.40.

Downstream use: §5.26(b), four clauses: extensions inside a fixed closure → ClassFieldTheory §13.1; degree equals subgroup index → finite Galois correspondence applied to `rayClassArtinEquiv`; character annihilators → Mathlib finite abelian duality; conductor equality → admissibility characterization and `restrictNormalHom_rayClassArtinEquiv` (C01).

Overlap check: read EffectiveDiophantineMethods, NumberFieldArithmetic and AnalyticNumberTheoryPartI on main and at the listed open revisions (#6810; #3027, #6714, #6810), and the scopes of ComputationalNumberTheory, ExplicitNumberFields, GlobalNumberFields and ClassFieldTheory. Moduli, ray classes and the exact sequence belong to GlobalNumberFields; ray class fields and reciprocity belong to ClassFieldTheory. §5.26 cites those owners and assembles them with this roadmap's presentation theory. Searches of main, the open heads, board packages and both pinned libraries found no second owner of this combined presentation statement. No dropped cited id or competing §5.26 was found. The reported shared-folder conflict with #2772 is in Polylogarithms, outside this change; the other shared heads merge cleanly, and the description specifies rebase-after-first-merge ordering.

Source independence: changed passages only. Six passages selected: setup, presentation, correspondence, generation, relations and units. Zero could be compared with their sole source, Neukirch, because no legal readable text was obtained. Largest share: Neukirch, 1 of 1 added citations. No layer was added, removed or reordered, so arrangement comparison is outside this change; source wording remains unverified.

Research link: the README connects power reciprocity, Christol, Smyth and Dimitrov, and Fröhlich–Taylor to classical arithmetic and integral Galois modules. Its Layer 5 establishes class-group and unit completeness. §5.26 extends those comparisons to ray classes and abelian extensions, citing Neukirch (1999), Chapter VI; this connection rests on the README and the pinned class-field interfaces.

Scope: mainstream mathematics — ray class groups, their exact sequence and the ray class field correspondence are textbook class field theory: Neukirch, *Algebraic Number Theory*, Springer Grundlehren, 1999 (venue on Crossref; text not read; the pinned Tau Ceti formalises both and cites it). (a) follows from the exact sequence. No source author is kim-em.

## Filed text

Filed text: none found.

## Not verifiable

- Neukirch, *Algebraic Number Theory* (Springer, 1999), Chapter VI, §§1, 6–7: the permitted sources service resolved the citation only to a paywalled publisher; neither locator accuracy nor wording comparison was possible. No alternative host was sought.

## Source issues

- none

## For the human reviewers

- Not tested: the only source added in §5.26, Neukirch, Chapter VI, §§1, 6–7, was unavailable legally. Its locators and wording still need comparison with the text.
