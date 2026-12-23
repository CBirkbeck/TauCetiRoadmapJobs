# Review of GenericQuantumGroupTensorCategories (pull request #6789 at cb2722e)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 142 changed lines since `be860fc`. The change is the new section 0.3, the narrowed Needs line of 1.1 and a notation pass; 0.3 was read in full with its supplier sections, its library declaration and its source. Every value in it was recomputed and is right, and the earlier finding on the undefined `δ` and `λ` is repaired. Two findings remain: 0.3 states the commutant, the kernel and the mixed Hom presentation only in two borrowed coefficient instances, neither of which covers what its one consumer needs, although the statement holds in the roadmap's own generality; and its new supplier, DAHAQuantumInvariants §2.3, is itself built on Layer 1 of this roadmap, so the two roadmaps now supply each other. Four small corrections and one format note, none blocking; nothing new for a human to decide.

## R01 (P2) — The commutant, the kernel and the Hom presentation of 0.3 are stated only where another roadmap has proved them, and the general statement, true over every field with `q` of infinite order, is left to the consumer

"No arbitrary-field commutant extension is included in this section" (0.3, lines 193–194), and "In the supplied commutant instances, the kernel on V^n is zero for n≤N" (lines 208–209): the Hom presentation of lines 219–224 is therefore asserted over ℂ at positive real `q ≠ 1` (TypeAHeckeAlgebras §4.7) and over `ℚ(s)` (DAHAQuantumInvariants §2.3) only. At `q = 2i` or `q = −2` over ℂ (infinite order; not positive real; `2i` is algebraic, so no embedding of `ℚ(s)` reaches it) 0.3 defines `V`, `ν`, `π`, `δ` and `λ` but asserts no commutant and no Hom presentation. Its one consumer needs exactly those parameters: SLTypeTensorReconstruction works over ℂ with `q` of infinite order, and its §1.3 has to "construct the full-block commutant comparison beyond the supplied positive-real and ℚ(s) instances" for this roadmap's module. A theorem about the module of 0.3 thus sits in a roadmap about abstract categories, and the Hom presentation 0.3 does state serves nobody. The previous review asked for 0.3 to be the general statement, or else to "state only what they lack"; what the two instances lack is this.

The statement holds in the generality of the Conventions, from inputs 0.3 already lists. For `q` of infinite order `Hₙ(q)` is split semisimple with Specht blocks and Young's rule (TypeAHeckeAlgebras §§1.2–1.3). Each weight space of `V^(⊗n)` of weight `α` is, as a Hecke module, induced from the trivial module of the parabolic subalgebra of `α`, so `S^μ` occurs in it `K_(μα)` times. Hence `W_μ = Hom_H(S^μ, V^(⊗n))` has character `Σ_α K_(μα) x^α = s_μ(x₁,…,x_N)`, which is zero when `ℓ(μ) > N` and the character of `V(μ)` otherwise; by semisimplicity and the characters of 0.2, `W_μ ≅ V(μ)`, simple and pairwise non-isomorphic. So `η(Hₙ) = End_U(V^(⊗n))` with kernel the blocks of more than `N` rows. Instance: `N = 2`, `n = 3`, any such `k`: `dim H₃ = 6`, `dim End_U = 1² + 2² = 5`, kernel the sign block.

Smallest change: state the commutant, its kernel and the two Hom presentations of 0.3 for the field `k` and parameter `q` of the Conventions, with this route (or another) and its Needs; say in one clause that TypeAHeckeAlgebras §4.7 and DAHAQuantumInvariants §2.3 prove the instances at real `Q > 0` and over `ℚ(s)` in their own carriers; and remove the sentences of 0.3 and of "Scope and ownership" that hand the complex case to SLTypeTensorReconstruction §1.3. Keep ℂ only for the classical `q = 1` clause.

## R02 (P2) — Section 0.3 takes as a supplier a section that is built on Layer 1 of this roadmap, so Layer 0 now rests on Layer 1 and the two roadmaps supply each other

The Needs line of 0.3 (line 242) lists DAHAQuantumInvariants §2.3. That section's own Needs line names "GenericQuantumGroupTensorCategories §§1.1–1.2 for V_λ, quantum dimension, braiding and twist", and its commutant is proved through this roadmap's braiding: it identifies the Hecke generator with a scalar multiple of `c_gen`, the generic braiding of 1.1. So 0.3 → DAHAQuantumInvariants §2.3 → §§1.1–1.2 of this roadmap: there is no cycle among sections (1.1 now needs only §§0.1–0.2, as the change arranged), but a section of Layer 0 cannot be done before Layer 1 is, and each of the two roadmaps is now a supplier of the other, so neither can be placed before the other. The sentence of 0.3 "Layer 1's general R action is not an input to this section" (line 246) is contradicted by its own Needs line.

Smallest change: take DAHAQuantumInvariants §2.3 off the Needs line of 0.3 and out of the supplier contracts, and mention its `ℚ(s)` case in prose as an instance proved there. With R01 repaired nothing in 0.3 uses it. If 0.3 is instead to keep consuming it, the part that does belongs in a new section at the end of Layer 1, and the mutual supply between the two roadmaps remains to be removed.

## C01 — The pull request has no record classifying the ten units whose text it changes

The change alters the text of Layer 0 (it gains 0.3), 0.1, 0.2, Layer 1, 1.1, 1.2, Layer 2, 2.1 and 2.2 (and one label the tools read at line 69), and there is no file under `goals/fingerprint-changes/` for them. Most are the notation pass (`q^{d_i}` to `q^(d_i)` and the like); 1.1 also changes its Needs line from "Layer 0" to "§§0.1–0.2", and Layer 0 gains a section. `tauceti-roadmap fingerprints --pr 6789 --kinds FILE` writes the entries; the description would also do well to say that the notation of the Conventions and of Layers 1–2 was rewritten.

## C02 — Three clauses of 0.3 still name targets without saying what is to be proved

"prove the evaluation, coevaluation and both snake identities" (lines 217–218) does not say of which object and which dual (the dual of `V` realised on `V^(⊗(N−1))` through `ν` and `π`, presumably); "independence under common determinant padding" (lines 222–223) and "Establish the algebraic left inverses, their module and tensor-padding laws, and compare the multiplication pairings" (lines 236–237) give no formula. One line each would do: the formula of the left inverse with its source and target, and for the padding, for instance, `(id⊗π)∘(η(x)⊗η(E_N))∘(id⊗ν) = η(x)` (it holds since `νπ = η(E_N)` and `πν = 1`). The Hom presentation itself is now stated exactly.

## C03 — The `q = 1` clauses of 0.3 lie outside the Conventions and the section does not say on which carrier

The Conventions fix `q` of infinite order and the scope paragraph says "A root of unity is excluded from every generic statement here", while 0.3 opens on "the supplied type-1 carrier over the field k and infinite-order q" and then says "At q=1 use the complex classical model" (line 189) and "At q=1, D_r=r!" (line 210). The values are right (`D_r(1) = r!`). Say once that the `q = 1` case is the classical `Rep(SL_N)` over ℂ of QuantumGroupsAtRootsOfUnity §1.8, outside the Conventions, and which of the statements of 0.3 are asserted for it.

## C04 — Untouched text: the Needs line of 1.2 cites another roadmap's sections with no sign (README, line 312)

"QuantumGroupsAtRootsOfUnity 0.4/2.3" names §§0.4 and 2.3 of that roadmap (both exist there) after a bare opener. A tool that reads ids without a sign as this roadmap's own would drop the edge as soon as this roadmap has a section of that number. `QuantumGroupsAtRootsOfUnity §§0.4 and 2.3` is unambiguous. For a separate pull request.

## N01 — The formulas of 0.3 stand in running text, the rest of the README sets them in code spans

For example `h_i²=(1−q²)h_i+q²` and the two defining equations of `δ` and `λ` (lines 226–228); line 209 is also not wrapped.

## Verified sound

Earlier findings, at this head:

- R01 of the previous review (0.3 cites neither owner of the commutant): partly repaired. "Consume the tensor-power commutant and Young-block decomposition from TypeAHeckeAlgebras §4.7 … and from DAHAQuantumInvariants §2.3" and the Needs line now cite both; what the two lack is not stated here (R01 above), and the second citation closes a loop (R02 above).
- R02 of the previous review (ℂ only): partly repaired. "construct the fundamental module V on the supplied type-1 carrier over the field k and infinite-order q of the conventions"; the determinant operators are over `k`; the commutant and Hom presentation are narrower than before (R01 above).
- R03 of the previous review (`δ`, `λ` undefined): repaired. "(π⊗id_V)∘η_(N+1)(h_N⋯h_1)∘(id_V⊗ν)=δ id_V and (π⊗π)∘η_(2N)(c_(N,N))∘(ν⊗ν)=λ id_1", with `c_(N,N)` written out and the source named.
- C01 (own lists): repaired (supplier subsection, reference [PR], scope clause). C02 (undefined clauses): partly (C02 above). N01 (TeX braces): repaired throughout the README.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.3: `A_r² = D_r A_r`, `D_r = ∏(1+q⁻²+⋯+q^(−2(j−1)))` | `T_i A = −q⁻¹A`; `r = 2`; `q = 1` | `A² = Σ q^(−2ℓ(w)) A`; `r=2`: `D₂ = 1+q⁻²`; `q=1`: `r!` | true; pin has `parabolicEigenSum_neg_inv_mul_self` | none |
| 0.3: `D_r ≠ 0` for `q` of infinite order | `q² = 1`; `q` primitive 6th root | factor `(q^(−2j)−1)/(q⁻²−1)`; zero iff `q^(2j) = 1`; 6th root: `D₃ = 0` | true as stated | none |
| 0.3: `E₂ = (1−q⁻¹T₁)/(1+q⁻²)` | `T₁ = −q⁻¹`; `T₁ = q` | `(1+q⁻²)/(1+q⁻²) = 1`; `(1−1)/(…) = 0` | true | none |
| 0.3: `h_i = qT_i⁻¹`, `h² = (1−q²)h + q²` | eigenvalues; `q = 1` | `T⁻¹`: `q⁻¹, −q`; `h`: `1, −q²`; `(h−1)(h+q²) = 0`; `q=1`: `h² = 1` | true | none |
| 0.3: `δ = q^(N−1)` | types; `N = 2`; general `N` | `V → V⊗V^N → V^N⊗V → V`; `h = κ⁻¹c⁻¹`, `κ = q^(−(N−1)/N)`; `δ = κ^(−N)`; `N=2`: `q` | true; equals source (3.3) `μ^(d−1)` | none |
| 0.3: `λ = δ^N = q^(N(N−1))` | letter count; `N = 2, 3` | `c_(N,N)`: `N` factors of `N` letters, strand `j ↦ N+j`; `κ^(−N²)`: `q²`, `q⁶` | true; source Lemma 8.1 `μ^(d(d−1))` | none |
| 0.3: g-word gives `q^(N+1)` | `g = q²h⁻¹`; `N = 2` | `q^(2N)·κ^N = q^(2N−(N−1))`; `N=2`: `q³` | true | none |
| 0.3: `πν = 1`, `νπ = η(E_N)`, normalisation on `π` | `N = 2` | `E₂` has rank 1 on `V⊗V`; `π` rescaled by `D₂⁻¹`, `D₂ = 1+q⁻² ≠ 0`; no square root | true | none |
| 0.3: Hom presentation, kernel | `N=2,n=3`; `q=2i`; `q=2` over ℂ | `6 − 5 = 1` (sign block); `q=2`: covered by §4.7; `q=2i`: covered by neither instance | true where stated; narrower than true | R01 |
| 0.3: `Hom(V^m,V^n) = 0` for `m ≢ n mod N` | `N=2`: `(1,0)`, `(2,0)` | weights of `V^(⊗m)` lie in `mω₁+Q`; `Hom(V,1)=0`, `Hom(V⊗V,1)` of dimension 1 | true over any `k` | none |
| 1.1: Needs `§§0.1–0.2` in place of Layer 0 | path through 0.3 | 0.3 → DAHAQuantumInvariants §2.3 → 1.1, 1.2 → 0.1, 0.2: no section cycle; layer and roadmap loop | 1.1 sound | R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | QuantumGroupsAtRootsOfUnity §1.8 | yes, on main | yes | the `q = 1` comparison |
| 0.3 | QuantumGroupsAtRootsOfUnity §3.3 | yes, on main | yes | tensor multiplicities |
| 0.3 | SchurWeyl §8.1 | yes, on main (RepresentationTheory/SchurWeyl) | yes, `q = 1` over ℂ | simultaneous decomposition |
| 0.3 | TypeAHeckeAlgebras §§1.1–1.3 | yes, on main | yes | carriers, split semisimplicity, branching |
| 0.3 | TypeAHeckeAlgebras §§2.1–2.2 | yes, on main | yes | Ocneanu trace, trace radicals |
| 0.3 | TypeAHeckeAlgebras §2.4 | yes, on main | yes | finite-colour Jimbo realisation |
| 0.3 | TypeAHeckeAlgebras §4.7 | yes, on main | yes, for ℂ and real `Q > 0`, `Q ≠ 1`, parameter `√Q` | checked-R algebra equals `End_U(V^(⊗n))` at every finite stage |
| 0.3 | DAHAQuantumInvariants §2.3 | yes, on main | yes, over `ℚ(s)` | needs §§1.1–1.2 of this roadmap (R02) |
| 1.1 | QuantumGroupsAtRootsOfUnity §§2.1–2.2 | yes, on main | yes | `Θ`, braiding; citation unchanged by the diff |
| 1.1 | QuantumEnvelopingAlgebras §§1.4–1.5 | yes, on main | yes | unchanged by the diff |
| 1.1 | HopfBraidingAndDoubles §§1.1–1.3 | yes, on main | yes | R-matrix conventions, recovery of R, finite-dual comparison with R-forms; convention comparison, unchanged by the diff |
| 1.2 | HopfBraidingAndDoubles §§2.1–2.2 | yes, on main | yes | Drinfeld element with `S²(h)=u h u⁻¹`; twist as the action of `v⁻¹`; unchanged by the diff |
| 1.2 | QuantumGroupsAtRootsOfUnity §§0.4 and 2.3 | yes, on main | yes | Weyl product `d_λ(q)`; twist scalar `q^((λ, λ+2ρ))` on `Δ(λ)`; the README writes `0.4/2.3`; unchanged by the diff |
| 2.1 | KacMoodyPartII §§1.2–1.3 | yes, on main | yes, over every `(k, q)` of its Conventions | `V(λ)` and complete reducibility of `O_int`; unchanged by the diff |
| 2.1 | NonsymmetricTannakaReconstruction §§1.1 and 3.2 | yes, on main | yes, over a field `k` | coend coalgebra with universal coaction; braided reconstruction; unchanged by the diff |
| 2.1 | SemisimpleAlgebras Layer 3 | yes, on main (RepresentationTheory/SemisimpleAlgebras) | yes | §3.1 density and double centralizer; unchanged by the diff |
| 2.2 | NonsymmetricTannakaReconstruction §§1.1–1.3, 2.1–2.4, 3.1–3.3 | yes, on main, each of the ten sections | yes | coend, uniqueness, pro-finite dual; bialgebra, antipode, both duals; R-forms and braided reconstruction; unchanged by the diff |

- Source locators checked against the text: 3 of 3 in the change (PinzariRoberts (3.3), line 281; (8.1), line 816, printed p. 20; Lemma 8.1, line 839, printed p. 21), with the Hecke relation at line 259 and the twist display at line 809. The sampled targets 0.1, 0.2, 1.2, 2.1, 2.2 change in notation only; 1.1 in its Needs line.
- Library declarations opened at the pin: `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum`, with `parabolicEigenSum_mul_self`, `parabolicEigenSum_neg_inv_mul_self` and `parabolicEigenSum_univ_mul_self` (TauCeti/Algebra/TypeAHeckeAlgebra/Symmetrizer/Basic.lean): they give `A_r² = D_r A_r` as 0.3 says.
- Cross-roadmap citations resolved: 17 rows above, all found; no cited id is dropped by an open pull request.
- Dependency check: `depcheck: 99 roadmaps, 422 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against be860fc9a9fe (CYCLE, UNRESOLVED and HELD block)`. The loop of R02 is between layers and between roadmaps, not among sections, and was found by reading the Needs line of DAHAQuantumInvariants §2.3.
- Automatic checks: all passed; elaboration of `TauCetiRoadmap/GenericQuantumGroupTensorCategories/Suggested.lean`: no error, no warning; the file is unchanged and declares nothing, so there is no signature comparison and no one-tactic probe.
- The record: no layer, heading or declaration removed or retitled since the merge base; 0.3 follows 0.2 at the end of Layer 0. Outside the folder the pull request changes only its own new folder SLTypeTensorReconstruction. `metadata.toml` has `core = true`.
- The pull request's text against the head: its sentences about this folder (0.3 consumes the two instances, claims no arbitrary-field extension, 1.1 depends on §§0.1–0.2) agree with the head; the notation pass is not mentioned (C01).
- Filed text: none found.
- Overlap check: read HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, QuantumGroupsAtRootsOfUnity (main), TypeAFusionReconstruction, SUTypeUnitaryReconstruction (open), and by object TypeAHeckeAlgebras, DAHAQuantumInvariants (main) and SLTypeTensorReconstruction (this pull request); the commutant of the Hecke action on tensor powers of the fundamental module is shared: TypeAHeckeAlgebras §4.7 owns the real-parameter instance, DAHAQuantumInvariants §2.3 the `ℚ(s)` instance, and the general case is handed to SLTypeTensorReconstruction §1.3 where this roadmap should own it (R01).

Downstream use: the Hom presentation `Hom(V^(⊗n), V^(⊗m)) = (id⊗π^(⊗k))∘η(Hₙ)` at complex `q` of infinite order, as SLTypeTensorReconstruction §§1.3 and 2.1 use it, 4 clauses: `V` → 0.3 with 0.1–0.2; `ν`, `π` → 0.3 over `k`; `η` and its kernel → TypeAHeckeAlgebras §2.4 and 0.3; surjectivity onto `End_U` → no provider outside real `q > 0` and `ℚ(s)` (R01).

Source independence: changed passages only; 5 passages of 0.3 compared with 1 source (PinzariRoberts §3 and §8), none shared; largest share Jantzen, 16 of 41 locators, not readable; arrangement not compared (no layer added, removed or reordered).

Research link: 0.3 is the concrete `SL_N` model behind the Kazhdan–Wenzl classification of `sl(d)`-type tensor categories as corrected by Pinzari–Roberts 2011 (Lemma 8.1); Layer 2 is the quantum function algebra of Jantzen 1996 and Etingof–Gelaki–Nikshych–Ostrik 2015; rests on the README's sources and Pinzari–Roberts as read.

Scope: mainstream mathematics — the added section states the determinant scalar of Pinzari–Roberts, Comm. Math. Phys. 306 (2011) 647–662 (venue verified from the publisher's metadata; arXiv v2 read) and Jimbo's quantum Schur–Weyl commutant; the roadmap's headlines are in Jantzen (AMS 1996) and EGNO (AMS 2015), not reopened. No cited work is the pull request author's.

## Not verifiable

- Jantzen, *Lectures on Quantum Groups*, and Lusztig, *Introduction to Quantum Groups*: no legal open copy; their locators are in passages the change alters in notation only.
- The published version of Pinzari–Roberts was not read; the README cites arXiv v2 by its own numbering, which is what was checked.

## Source issues

- **Misprint** in PinzariRoberts at §8, first paragraph, printed p. 20: the source says `qa − (I − a)` satisfies the Hecke relations for the parameter `q`; it should be its negative, to satisfy §3's relation `g² = (1 − q)g + q` used in the rest of the section; affects nothing.

## For the human reviewers

- **Not tested.** Jantzen's book carries the largest share of the README's locators (16 of 41) and could not be read; the changed passage cites nothing from it and was compared with Pinzari–Roberts only.
