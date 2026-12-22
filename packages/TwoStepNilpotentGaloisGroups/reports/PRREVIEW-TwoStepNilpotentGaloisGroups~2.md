# Review of TwoStepNilpotentGaloisGroups (pull request #7666 at 01adbd3)
**Verdict:** accepted

**Summary.** Accepted: no finding. The four findings of the previous review are repaired at this head (the invariance of `ker χ₋₁` is stated for every number field, the cyclotomic half of Theorem 1.4 is in `Suggested.lean`, the ray-class exact sequence is taken from GlobalNumberFields Layer 2, the two exponents in the Checks of 2.7 give `8` and `256`), and so are its six small corrections and three format notes. The whole roadmap was reviewed again: the statements of Layers 0–3, the roadmap's own proofs in 1.5, 2.7 and 2.8, and the Checks were recomputed, and the sampled locators were read in Koymans–Pagano. There are one small correction and three format notes, none blocking. Two points are left to a human: sections 1.5, 2.7 and 2.8 prove statements no published source contains, and the printed Math. Z. text was not read.

## C01 — The description's list of suppliers does not name GlobalNumberFields

The pull request's description says the supplier sections read were "ClassFieldTheory, ArithmeticGaloisDuality, ArithmeticGaloisRepresentations §7.6, ProfiniteCohomology, and the Tau Ceti declarations named in the contracts". At this head the roadmap has one more supplier: the *Needs:* lines of 1.1, 2.4 and 2.5 and the contracts take the ray-class exact sequence from GlobalNumberFields Layer 2, and the Summary names that roadmap. A reader of the description does not learn of the edge.

Text that would be right: "…the supplier sections cited (ClassFieldTheory, GlobalNumberFields Layer 2 for the ray-class exact sequence, ArithmeticGaloisDuality, ArithmeticGaloisRepresentations §7.6, ProfiniteCohomology, …)".

## N01 — The Conventions write the arguments of `classTwoProP` in the other order

The Conventions have "(`classTwoProP ℓ G`)" (line 55); the declaration is `classTwoProP G ℓ`.

## N02 — The universal property of 0.1 needs Hausdorff targets

"every continuous homomorphism from `G` to a topological group of class at most `2` factors uniquely" (0.1, line 85): the kernel contains `[[G, G], G]`, and its closure only when the kernel is closed, so the target should be Hausdorff (or profinite, which is all the roadmap uses). One word.

## N03 — The remark attributed to AnabLab/kb is a theorem of the Shimizu paper already cited

The last sentence of "Conjectures and the literature around the theorem" attributes the relative statement (compatibility with restriction to the abelianized Galois group of `ℚ` forces a field isomorphism) to a knowledge base. The abstract of Shimizu, arXiv:2303.02931, states it as a result of that paper, with its hypotheses (`2` in the set of primes, or a complex prime). The sentence would cite the paper.

## Questions for the author

- The Conventions say page numbers are those of the printed Math. Z. version, and 1.5 cites the construction of `K(S₀, m)` as "pp. 32–33". In arXiv:2301.10342v1 it is on pp. 33–34, while "p. 3" and "pp. 6–7" agree with v1. Do the printed pages differ here? The published text is behind a paywall and could not be compared.

## Verified sound

The previous review's remarks at this head. R01 repaired: 3.4 now ends "for every number field `K`, every automorphism of the topological group `G_K^2(2)` preserves `ker(χ₋₁ …)`", its *Needs:* has §§0.1, 0.3, and `map_ker_chiNegOne` carries only `[Field K] [NumberField K]`. R02 repaired: `map_ker_cyc` is declared, through Mathlib's `cyclotomicCharacter`, and the module docstring says so. R03 repaired: "*Needs:* GlobalNumberFields Layer 2; ClassFieldTheory §11.1, §13.1" in 1.1, likewise 2.4 and 2.5, and a contract "From GlobalNumberFields (completed)". R04 repaired: "`8 = |H| = 2^{2+3+1−2−1}`" and "`256 = |H| = 2^{4+5+2−2−1}`". C01 repaired (0.3 opens with "a continuous homomorphism to a profinite abelian group"); C02 repaired (2.1 fixes `√5 ∈ K₂`, the Check of 2.4 names the embedding); C03 repaired (Conventions and contracts cite ClassFieldTheory §6.1 with `TauCeti.ClassFieldTheory.localArtinMap_quadratic_eq_hilbertSymbol`, §7.1 for the absolute map); C04 repaired (two sentences in the Summary); C05 repaired (the two docstrings call them milestones of 3.1); C06 repaired (layer headings carry no source section). N01–N03 repaired.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, `G^2`, `G^2(ℓ)` | pin's series at `p = 0` | `λ₀ = ⊤`, `λ_{k+1} = closure(λ_k⁰·[λ_k, G])`, so `λ₂ = γ̄₃` | true | N01 |
| 0.1 universal property | non-Hausdorff target `G/[[G,G],G]` | kernel `[[G,G],G]` need not be closed | true for Hausdorff targets | N02 |
| 0.2 product decomposition | `ℤ̂`; `S₃`; trivial group | `∏ℤ_ℓ`; `ℤ/2 × 1` of order 2 ≠ 6; trivial | true; Lean: `commutator ≤ center` | none |
| 0.3 inflation, cup comparison | `ℤ/4`, `ℤ/2` with `χ = χ′`; `k = 0` | cup square `0` resp. `≠ 0`; image of `(χ, χ)` diagonal, now allowed; `ZMod 1`: both sides hold | true | none |
| 0.4 freeness | chase with `0 → ℤ/n → ℚ/ℤ → ℚ/ℤ → 0` | `c_n − δψ ↦ c`, inflates to `0` in `G_K`, so in `G_K^2` by 0.3 | true | none |
| 1.1 vertices, characters | `ℚ(i)`, `ℓ = 5`; `ℚ(√−3)`, `ℓ = 3` | `41 ≡ 16 mod 25`, `g = 3`; `9 ≢ 1 mod 5`; `μ₃ ⊗ ℤ₃ ≠ 0` | true; KP Prop. 6.1 | none |
| 1.5 `H(S₀, m)` odd | `ℚ(√−11)`, `ℓ = 11`; `S₀ = ∅`, `m = 1` | `W` = squares, index 2; `ℓ(ℓ−1)·ℓ = |P(∅,1)|`; `ω ≠ 1` makes `K(ζ_ℓ, α_T^{1/ℓ})` nonabelian | true | none |
| 1.6 Frobenius coordinates | reciprocity for `π_v`, `α_s` | `hπ_v(Frob_s) − c_v κ_s(F) = 0`; `x ∈ H` as `c ≡ 1 mod ℓ`; `λ(v,s) = c_v·out_s` | request realized up to `γ` | none |
| 1.7, 2.9 isomorphism, `ker π_cyc` | DecoratedRadoGroups §§5.9, 5.10 hypotheses | countable `Ω`; weakly Rado includes reciprocity at 2 (2.6) | README = source | none |
| 2.1 units of `ℚ₄` | `ℤ₂[ω]/8`, `ω = (1+√5)/2` | 48 units, 6 squares, 8 classes; `N(ε) = −1`, `N(u₀) = 5`, `u₀ ≡ 1 + 4ω`; `(2−√5)ε = −1` | matrix as stated | none |
| 2.2 local `H²` | Tate duality | `|μ_{2^n}(ℚ₄)| = 2` | true; KP Prop. 7.2 | none |
| 2.3 local–global | product formula for `c` | one place above 2, `∞` complex: dyadic invariant `0` | true; KP Lemma 7.3 | none |
| 2.4 normalized generators | `ℚ(√−11)`, `θ ↦ 5 + 7ω` | `(x,y,z)`: `θ` `(1,1,1)`, `−θ` `(1,0,1)`, `1−θ` `(1,0,1)`, `1+θ` `(0,0,1)`; other embedding swaps first two | Check true as written | none |
| 2.5 abelianization | ideles modulo `−1` | `(∏ℤ/2^{f(v)} × {±1} × ℤ₂²)/⟨−1⟩ ≅ ∏ℤ/2^{f(v)} × ℤ₂²` | true; KP Prop. 7.5 | none |
| 2.6 reciprocity | norm-3 pair; norm 3 with 5 | `−θ ≡ −1 mod w` nonsquare, `1−θ ≡ 1 mod v`: sum 1; second pair `0 + 0` | true | none |
| 2.7 `H(S₀, m)` at 2 | `(f, m) = (1, 1)`, `(≥2, 2)`; conjugation | exponents `3`, `8`: `|H| = 8`, `256`; `|P| = 32`, `1024`; class of `x`: `c′κ + (1−c)κ′ = c′κ` | theorem and Checks true | none |
| 2.8 weak Rado at 2 | `n = 1 = f(s)`; `n ≥ 2` | dyadic term `2^{n−1}[f(s)=1] ≡ δ_s`; `log₂(−q)` odd iff `q ≡ 3 mod 8`; `hλ(v,s) = c_v u h·out_s` | request conditions of §1.4 met | none |
| 3.1 Theorem 1.2 | `ℓ = 2, 3, 11` | hypotheses as KP Thm. 1.2; `ℚ₃ × ℚ₃` and `ℚ₉` have no primitive cube root | README = Lean = source | none |
| 3.2, 3.3 five fields | `p = 11, 19, 43, 67, 163` | all `≡ 3 mod 8`, none divisible by 3; `h(ℚ(√−6)) = 2`, `2` nonsquare in `ℚ₃` | true | none |
| 3.4 Theorem 8.1 | `ℚ(i)`; `ℚ` | `χ₋₁ = 0`, `ker = ⊤`; `(−1,−1)` ramified at 2, `∞` | true for every number field | none |
| 3.5 Theorem 1.4 | torsion of `ℤ_ℓ^×` | `μ_{ℓ−1}`, `±1`; finite-order set is the preimage of `ker π_cyc`, so `N` is determined | README = Lean | none |
| 3.6 Cor. 1.5 | `ℚ(√−7)` | `−7 ≡ 1 mod 8`, `(−1,−1)_{ℚ₂} = 1` at both places; `−7 ≡ 2 mod 3` | true | none |

- Source locators checked against the text: 22 in KP (arXiv:2301.10342v1: Thms. 1.1, 1.2, 1.4, Cors. 1.3, 1.5, §1.4, Props. 6.1, 6.2, 6.4, Cor. 6.5 with the construction before it, Thm. 6.6, Props. 7.1, 7.2, 7.4, 7.5, Lemma 7.3, Cors. 7.8, 7.9, Thm. 7.10, Thm. 8.1, §8.2), 2 in Shimizu (Conj. 7.12, Rem. 7.15).
- Library declarations opened at the pin: 8 (`TauCeti.pLowerCentralSeries`, `TauCeti.maximalProPQuotient`, `TauCeti.existsUnique_continuousMonoidHom_maximalProPQuotient`, `TauCeti.ClassFieldTheory.localArtinMap_quadratic_eq_hilbertSymbol`, `TauCeti.iwasawaSigma_mul_iwasawaTau_mul_inv`, `TauCeti.nonempty_continuousMulEquiv_freeProP_of_not_mu`, `NumberField.Chebotarev.infinite_frobeniusPrimeSet`, `TauCeti.explicitBockstein1_eq_explicitCup11_self`).
- Cross-roadmap citations resolved: 73 section citations in 21 rows (table below), all stating what is used.
- Automatic checks and elaboration: `depcheck: 80 roadmaps, 294 edges, 0 problem(s)`; `sections: 0 finding(s)`; `Suggested.lean` elaborates with 14 `sorry` warnings and nothing else; a one-tactic probe (`rfl`, `trivial`, `infer_instance`, `simp`, `exact?`) closes none of the 14; elaborated types of the 22 declarations read against the README, the three lost binders being `[NumberField K]` on definitions that do not use it.
- Downstream use: KP Thm. 1.2, 5 clauses: imaginary quadratic → Mathlib `finrank`, `IsTotallyComplex`; admissible → `IsAdmissible`; `G_K^2(ℓ)` → `classTwoProP` on `Field.absoluteGaloisGroup`; isomorphism → `≃ₜ*`; proof → 1.7, 2.9 with DecoratedRadoGroups §5.9.
- Downstream use: KP Cor. 1.3 / Thm. 1.1, 3 clauses: five fields → `discr K = -p`; `G_K^2` → `classTwoQuotient`; product decomposition → 0.2.
- Downstream use: KP Thm. 1.4 and Cor. 1.5, 4 clauses: `ker χ₋₁` → `map_ker_chiNegOne` (3.4); `ker π_cyc` → `map_ker_cyc` (1.7, 2.9); automorphisms → `≃ₜ*`; `ℚ(√−7)` → `discr K = -7`, 3.6.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ClassFieldTheory C.6, §5.1, §6.1, §7.1; DecoratedRadoGroups Conventions | yes | yes | §6.1 names the quadratic test against the symbol |
| 0.3 | ProfiniteCohomology §2.1, §8.1 | yes | yes | |
| 0.4 | DecoratedRadoGroups §4.4, §4.5; ArithmeticGaloisRepresentations §7.6; ProfiniteCohomology §4.3, §5.3 | yes | yes | §7.6 *Projective lifting*: `H²(G_F, ℚ/ℤ) = 0` |
| 1.1 | GlobalNumberFields Layer 2; ClassFieldTheory §11.1, §13.1 | yes | yes | Layer 2 lists the ray-class exact sequence |
| 1.2 | ClassFieldTheory §11.1, §13.1 | yes | yes | |
| 1.3 | DecoratedRadoGroups §5.2, §4.3; ArithmeticGaloisDuality §R02.4.5a, §R02.4.5b; ClassFieldTheory §5.1 | yes | yes | (3) of §R02.4.5a; zero when `8 ∤ m` |
| 1.4 | DecoratedRadoGroups §5.3, §5.5, §5.7 | yes | yes | |
| 1.5 | ProfiniteCohomology §9.6; ClassFieldTheory §13.1 | yes | yes | |
| 1.6 | DecoratedRadoGroups §1.4, §5.8; ClassFieldTheory §7.1, §11.1 | yes | yes | |
| 1.7 | DecoratedRadoGroups §5.9, §5.10 | yes | yes | |
| 2.1 | ClassFieldTheory §5.1, §14.1 | yes | yes | |
| 2.2 | ClassFieldTheory §5.1; ProfiniteCohomology §5.3 | yes | yes | |
| 2.3 | ClassFieldTheory §14.1; ArithmeticGaloisDuality §R02.4.5a, §R02.4.6 | yes | yes | exact dyadic obstruction |
| 2.4 | GlobalNumberFields Layer 2; ClassFieldTheory §6.1, §7.1, §11.1, §13.1, §14.1; ProfiniteCohomology §9.8 | yes | yes | |
| 2.5 | GlobalNumberFields Layer 2; ClassFieldTheory §11.1, §13.1 | yes | yes | |
| 2.6 | DecoratedRadoGroups §1.2, §5.2, §5.3, §5.5, §5.7; ClassFieldTheory §6.1, §14.1 | yes | yes | law for distinct `v, w` |
| 2.7 | ProfiniteCohomology §9.6, §9.8; ClassFieldTheory §13.1 | yes | yes | |
| 2.8 | DecoratedRadoGroups §1.4, §5.8; ClassFieldTheory §7.1, §11.1 | yes | yes | parity and reciprocity conditions of a request at 2 |
| 2.9 | DecoratedRadoGroups §5.9, §5.10 | yes | yes | |
| 3.4 | ClassFieldTheory §5.1, §14.1; ArithmeticGaloisDuality §R02.4.5b, §R02.4.6; ProfiniteCohomology §8.6, §9.8 | yes | yes | |
| 3.6 | ClassFieldTheory §14.1 | yes | yes | |

Overlap check: read DecoratedRadoGroups (main), ProfiniteArithmetic (main), LocalAnabelianGeometryPartII (main), StableSetsOfPrimes, DecompositionGroupsOfNumberFields, ProfiniteProPGroups (open); nothing shared. DecoratedRadoGroups owns the graphs and the groups on `(Ω, f, g)` and is cited; the maximal pro-`p` quotient and the lower `p`-series are Tau Ceti's and are consumed; the class-two quotient of a profinite group and the product decomposition of pronilpotent groups have no other owner.

Source independence: 10 passages compared with 2 sources (KP: proofs of Props. 6.1, 7.2, 7.4, Lemma 7.3, Cors. 6.5, 7.8, Thm. 8.1, the construction of `K(S₀, m)`, §8.2; Shimizu Rem. 7.15), none shared beyond short mathematical phrases; largest share KP, 36 of about 40 locators; contents compared with KP: Layers 1–3 run beside §§6–8, an order the *Needs:* lines force (3.1 needs 1.7 and 2.9; each layer a linear chain), with Layer 0 and the statements of 1.5, 2.7, 2.8 the roadmap's own: independent. The printed Math. Z. text and Miyake–Opolka were not read.

Research link: The headline targets are Theorems 1.1, 1.2, 1.4 and Corollaries 1.3, 1.5 of Koymans–Pagano (2024), a negative anabelian result beside Neukirch–Uchida and Saïdi–Tamagawa; Shimizu (arXiv:2303.02931, Conj. 7.12, Rem. 7.15) discusses its conjectural pro-`p` extension. Rests on KP §1 and Shimizu, both read.

Scope: mainstream mathematics — Koymans–Pagano, Math. Z. 306 (2024), Paper No. 31, carries every headline target; venue verified from the reference list of Shimizu, arXiv:2303.02931v2, the text read as arXiv:2301.10342v1. Field: number theory. No cited author matches the pull request's author; the lowest rung stands on Tau Ceti's Chebotarev theorem and class field theory.

## Filed text

Filed text: none found.

## Not verifiable

- The printed Math. Z. pagination of KP (paywalled): pages were compared with arXiv:2301.10342v1 only.
- Miyake–Opolka, Nagoya Math. J. 125 (1992), Thm. 2 (i), cited in 0.4: not read; 0.4 was checked by its own proof, and KP §1.4 does attribute the observation to that paper.
- NSW Thm. 7.5.11 and Cor. 9.1.10: not read; the roadmap uses them through supplier sections, which were read.
- The two computer-verified Checks (2.6 on about 3000 pairs, 2.7 on quartic symbols): not rerun; one instance of the first was computed by hand.

## Source issues

- **Gap** in KP at Corollary 7.9, arXiv v1 p. 39: the source says the weak Rado property at `2` follows as in Corollary 6.5 with a slightly smaller Galois group, which it does not identify; it should be the subgroup `b ≡ [c ≡ 3 mod 4]`, `κ_s ≡ ρ_s mod 2`, with the cyclotomic coordinate modulo `2^{2m+1}`; affects the proof.
- **Error** in KP at §6, the paragraph before Corollary 6.5, arXiv v1 pp. 33–34: the source says `π(S₀, m)` is an isomorphism onto the full semidirect product; it should be onto the subgroup with `c mod ℓ` in the image of `Gal(K(ζ_ℓ)/K)`, proper when `K ⊂ ℚ(ζ_ℓ)`; affects the proof.
- **Gap** in KP at Proposition 7.4, proof, arXiv v1 pp. 36–37: the source lifts a character of the extension unramified outside `v`, which is trivial when `f(v) = 1`, so ramification at `v` is not obtained; it should treat `f(v) = 1` by the Kummer character of a generator of `𝔭_v^h`; affects the proof.
- **Error** in KP at §6, the paragraph after Proposition 6.4, arXiv v1 p. 33: the source says a generator of `𝔭^h` has two choices because `±1` are the only roots of unity of `K`; it should allow four or six, as `ℚ(i)` and `ℚ(√−3)` satisfy the section's hypotheses for `ℓ ≥ 5`; affects nothing.

## For the human reviewers

- Sections 1.5, 2.7 and 2.8 state and prove results that KP asserts differently or leaves without proof (the group `H(S₀, m)`, the proof of Cor. 7.9). No published source contains them; two reviews checked them by hand. A number theorist's read of 2.7–2.8 is advisable.
- The printed Math. Z. text of KP and Miyake–Opolka (Nagoya Math. J. 1992) were not read; wording and arrangement were compared with arXiv:2301.10342v1.
- The section on conjectures names two unrefereed repositories (google-deepmind/formal-conjectures, AnabLab/kb) in a remark; no target rests on either (README lines 668–672).
