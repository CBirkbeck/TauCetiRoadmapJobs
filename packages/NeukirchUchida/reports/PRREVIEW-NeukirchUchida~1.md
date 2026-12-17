# Review of NeukirchUchida (pull request #6839 at eda059f)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of Layers 0–3 was recomputed (the membership criterion, both coefficient counts, the seven steps of the finite-level argument, the limit, existence, uniqueness and the three forms of the theorem), the supplier sections it cites exist and state what is used, and the Lean file builds with `sorry` as its only warning. There are two small corrections, both about attributions to Neukirch 1969 and Uchida 1976, and two format notes; none blocks. Three things are left to the human reviewers: the stated agreement of the author of an external formalisation, the preprint status of Corato–Saïdi, and that NSW could not be read.

## C01 — The statement that open normal subgroups of `G(Ω/ℚ)` are characteristic is Satz 14 of Neukirch 1969, not Theorem 2, and that paper treats `Ω = ℚ̄` only

A reader who opens Neukirch 1969 at Theorem 2 finds a different statement. Theorem 2 (p. 312) says that two normal number fields with isomorphic absolute Galois groups are equal, which is the "common ambient field" bullet of §0.3 for `Ω = ℚ̄`. The consequence for normal subgroups of `G_ℚ` is Satz 14 (p. 313), deduced from Theorem 2. Both are for the algebraic closure. The solvably closed case is in Neukirch's other 1969 paper (J. reine angew. Math. 238, 135–147; Uchida 1976 cites its Satz 7 beside Satz 12 of the Inventiones paper) and in the closing remark of Neukirch 1977 (p. 78).

The docstring of `map_eq_of_isOpen_of_normal` and the Layer 0 line of the pull request's description both give "[Neukirch 1969, Theorem 2]" for the characteristic-subgroup statement over a solvably closed `Ω`. It would be right as "[Neukirch 1969, Theorem 2 and Satz 14, for `Ω = ℚ̄`; Neukirch 1977, Lemma 4 and the closing remark, for solvably closed `Ω`]". The statement itself is correct and §0.3 derives it.

## C02 — Uchida 1976 is cited for the general theorem and for the coefficient count, and contains neither

Two places send the reader to a paper that does not have what is cited.

In the Summary and in §3.1, "[NSW 12.2.1; Uchida 1976, Theorem; Neukirch 1977, Theorem]" stands beside the theorem for two solvably closed extensions `Ω₁/k₁`, `Ω₂/k₂` with no common ambient field. Uchida's Theorem is the ambient form of §3.3: one `Ω`, normal over `ℚ` with no abelian extension, and open subgroups `G₁, G₂` of `G(Ω/ℚ)`. Neukirch's Theorem (p. 74) is for absolute Galois groups, with the solvably closed case in a remark. Neither covers, for instance, `Ω_i = k_i^sol` when `k_i/ℚ` is not Galois. §3.3 already cites Uchida 1976 correctly for the ambient form.

In §1.2 and §2.1, "Uchida 1976, proof of the Theorem" is given for the coefficient count and for the construction with the subgroups `S_{j,i}`, the characters `χ_i` and the fields `M_{2,i}`. Uchida's 1976 proof (pp. 618–619) does not have them. It works with the idempotents of `𝔽_p[H₁]`, one copy of `𝔽_p[H]`, and Neukirch's invariance of normal subgroups. The count as written is Corato–Saïdi, p. 27. Saïdi–Tamagawa 2022 attribute the method to Uchida's later paper, *Isomorphisms of Galois groups of solvably closed Galois extensions*, Tôhoku Math. J. 31 (1979) 359–362, and Corato–Saïdi also name his J. Math. Soc. Japan 33 (1981) paper. I could not read either.

The smallest change: add Uchida 1979 to the References and cite it for the general form in the Summary and §3.1 and for the method in §§1.2 and 2.1; keep Uchida 1976 for Lemma 3 (§1.3), the ambient form (§3.3) and Corollaries 1–2 (§3.4); and call the count of §1.2 something other than "Uchida's count" in the Summary, the scope list and the description, or say it is his 1979 method.

## N01 — `Suggested.lean` imports another roadmap's module

The header imports `TauCetiRoadmap.DecompositionGroupsOfNumberFields.Suggested` to reuse `IsSolvablyClosed`. The file's imports are meant to be Mathlib and `TauCeti.*` modules only, and that roadmap is still an open pull request. The file builds as it stands. If the import is to go, the definition could be restated here with a real body, at the cost of a second copy.

## N02 — In the opening of Layer 1 the condition `p > #H` follows from `p ≡ 1 mod #H`

A prime `p = 1 + m·#H` has `m ≥ 1`, so `p > #H` already. The sentence comparing with Corato–Saïdi's `p > (#H)²` could say that no size condition beyond the congruence is needed.

## Questions for the author

- The Check of §3.3 says `Out(G_{ℚ_p}) ≠ 1` for every `p`, citing NSW XII §2 and VII §5. Does NSW make the remark for all `p` or only for odd `p`, where VII §5 gives the presentation of `G_{ℚ_p}`? I could not read NSW. If it is for odd `p`, the Check would say so.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 correspondence `F ↦ F^σ` | `σ = id`; `σ` = conjugation by `g` on `G(Ω/ℚ)` | `F^id = F`; `g·G(Ω/F)·g⁻¹ = G(Ω/gF)`, so `F^σ = g(F)` | both Checks true | none |
| 0.2 Galois closures, conjugate elements | `ℚ(√2)`, `ℚ(√3)`; Gassmann pair in `N/ℚ` | closures `ℚ(√2) ≠ ℚ(√3)`; equal class counts give a conjugate in the other subgroup | follows from FiniteGroupInvariants §7.4 | none |
| 0.3 normal fields | `K₁/ℚ` Galois in `Ω`; `ℚ(∛2)` vs `ℚ(ω∛2)` | `K₂ ⊆` closure `= K₁`, equal degrees, so `K₂ = K₁`; non-normal pair conjugate and distinct | true; Lean form matches | C01 (attribution) |
| 1.1 membership `x ∈ I(S,χ) ⇔ e_χ x = 0` | `S = 1`; `S = H, χ = 1`; `p ∣ #S` | `e_χ(s − χ(s)) = 0`; on `𝔽_p[S]` both sides have dimension `#S − 1` since `e_χ·1 ≠ 0` | true for every prime `p` | none |
| 1.2 augmentation part | `H = C₂`; `h ∈ N_H(T)`; `H = T₁ = C_p²`, `T₂ = C_p` | coefficient at `h` is `#(T₁ ∩ h⁻¹T₂h) − #T₁`, absolute value `< #T₁`; for `C_p²` sum lies in `I` and `T₁ ⊄ T₂` | true with `#H < p`; bound needed | none |
| 1.2 twisted part | `hs ∉ S₂h`; `hs = s'h`; `S₂` infinite | coefficient `1` at `hs`; else `(χ₂(s') − χ₁(s))e₂h = 0` | true, no bound on `p` | none |
| 1.3 auxiliary extension | `H = 1, n = 0` | `M/ℚ` cyclic of degree `p`; `⊕_{j≠i}𝔽_p[H]u_j` is `H`-stable so `M_i/ℚ` Galois | instance of InverseGalois… §IG.4.3 | none |
| 2.1 finite level | `n = 0`; `σ` induced by `α` | `⊕B_{1,i} = Gal(M/N∏M_{1,i})`; `hT₁h⁻¹ ⊆ T₂` gives `h⁻¹L' ⊆ K'`; `h⁻¹s' = s_{1,i}h⁻¹` | all seven steps hold | C02 (attribution) |
| 2.2 limit; `exists_ringEquiv_of_dedekindZeta_eq` | `Ω' = ⊥`; `σ = id` | restriction maps `A(L''') → A(L'')`; `τ⁻¹gτ = σ'(g)`; for `Ω' = ⊥` gives `L ≅ K` | true; Lean hypotheses (A), (E) match README | none |
| 3.1 existence | `Ω = ℚ^ab`, inversion | induced automorphisms of abelian `G` are trivial; `Ẑ^×` not of exponent 2 | Check true; (A), (E) supplied | C02 |
| 3.2 uniqueness; `existsUnique_ringEquiv` | `Ω = ℚ(i)` | `τ⁻¹G_Pτ` is the stabilizer of `P.comap τ`; two automorphisms, one `σ` | true | none |
| 3.3 absolute, outer, ambient forms | `ℚ(i)`; `G₁ = G₂ = G` | `Aut(ℚ(i)) = ℤ/2`; inducing element is `τ⁻¹ ∈ G(Ω/ℚ)` | true; Lean forms match | question on `ℚ_p` |
| 3.4 corollaries; `existsUnique_conj` | `Ω = ℚ^ab` | map to `Aut` trivial, `Aut(Ẑ^×) ≠ 1` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | FiniteGroupInvariants §7.4 | yes, on main | yes | Bauer and Perlis, with the two declaration names |
| 0.3 | DecompositionGroupsOfNumberFields §4.3 | yes, this pull request | yes | same hypotheses on `Ω_i`, `K_i` |
| 1.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.4.3 | yes, on main | yes | *Induced abelian proper solutions*, any `p`, `n ≥ 0` |
| 2.1 (Check), 3.1, 3.3 | DecompositionGroupsOfNumberFields §0.1 | yes | yes | solvable extensions of subfields embed |
| 2.2 (Check), 3.2 | DecompositionGroupsOfNumberFields §0.6 | yes | yes | isomorphisms determined by primes |
| 3.2 | DecompositionGroupsOfNumberFields §4.1 | yes | yes | unique bijection `σ_*` |
| 3.1 | DecompositionGroupsOfNumberFields §4.3 | yes | yes | hypothesis (E) |
| 3.4 | DecompositionGroupsOfNumberFields §1.3 | yes | yes | trivial centre |

- Source locators checked against the text: 14 (Uchida1976 lines 17–19, 52–55, 78–104, 105–108; CoratoSaidi lines 940, 962, 988, p. 25, p. 27; Neukirch1977 lines 208, 299, 426–432; Neukirch1969 lines 662, 683).
- Library declarations opened at the pin: 10 (`InfiniteGalois.IntermediateFieldEquivClosedSubgroup`, `normalAutEquivQuotient`, `isOpen_iff_finite`, `normal_iff_isGalois` in `Mathlib/FieldTheory/Galois/Infinite.lean`; `Nat.forall_exists_prime_gt_and_eq_mod`; `nonempty_sections_of_finite_inverse_system`; `IsSepClosure.equiv`; `MonoidAlgebra.basis`; `IsAlgClosed.lift`; Tau Ceti `Subgroup.almostConjugate_iff_forall_natCard_isConj`).
- Cross-roadmap citations resolved: 8, all found.
- Dependency check: `depcheck: 41 roadmaps, 141 edges, 0 problem(s)`.
- Targeted build of the module: succeeded, `sorry` the only warning. `#check @name` on all 11 declarations: each elaborated type agrees with its README statement; nothing changed. One-tactic probe (`simp`) on the membership criterion and on `existsUnique_conj`: neither closes.
- Duplication: no declaration or roadmap on main, at the open heads or in the pinned libraries states the theorem, Uchida's lemma or the twisted ideals.
- Downstream use: absolute form (the statement the README names as its external test), 5 clauses: number fields → Mathlib `NumberField`; separable closures → Mathlib `IsSepClosure`; topological isomorphism → `IsHomeomorph`; solvably closed → DecompositionGroupsOfNumberFields §0.1; existence and uniqueness → §§3.1–3.2.
- Downstream use: Uchida's lemma for the `m`-step solvable theorems, 4 clauses: pair `Ω' ⊆ Ω` → Layer 2 data; (A) → holds for `Ω' = K_m`, `Ω = K_{m+1}`; (E) → the consumer's local theory; conclusion → §2.2.

Overlap check: read DecompositionGroupsOfNumberFields, FiniteGroupInvariants, PolynomialGaloisGroupsPartIII, FilteredLocalGaloisGroups; nothing shared (arithmetic equivalence of corresponding fields: DecompositionGroupsOfNumberFields §4.3; Bauer and Perlis: FiniteGroupInvariants §7.4; both cited here, not restated).

Source independence: 10 passages compared with 4 sources (Uchida1976, CoratoSaidi, Neukirch1977, Neukirch1969), none shared; §2.1 keeps the notation and step order of CoratoSaidi's proof of Theorem 4.10 in its own wording; largest share NSW, 10 of 36 locators; NSW's text and contents could not be read; contents compared with CoratoSaidi §4: independent.

Research link: The headline is the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976). Layer 2 is the step that Saïdi–Tamagawa 2022 and Corato–Saïdi 2023 use for the m-step solvable forms; rests on the README and on the texts read.

Scope: mainstream mathematics — Uchida, J. Math. Soc. Japan 28 (1976), and Neukirch, Astérisque 41–42 (1977) and Invent. Math. 6 (1969), read on the papers; Saïdi–Tamagawa, J. reine angew. Math. 789 (2022), by Crossref; NSW (Springer) not read; Corato–Saïdi is an arXiv preprint.

## Not verifiable

- NSW 12.2.1, 12.2.2, 12.2.3, 9.2.9, pp. 792–798 and 796–797, the closing remark of XII §2 and VII §5: the authors' page returned its index page instead of the book's file, and no other legal copy was found. Corato–Saïdi (p. 25) cite Proposition 9.2.9 for the same extension.
- Uchida 1977, Ikeda 1977: cited for scope only, not opened.
- Uchida 1979 and 1981, named in C02: not readable; the attribution is from the bibliographies of Saïdi–Tamagawa and Corato–Saïdi.

## Source issues

- **Misprint** in CoratoSaidi at the proof of Theorem 4.10, p. 27: the source says the conjugate of `T₂` by `h⁻¹` lies in `T₁`; it should be that `T₁` lies in `h⁻¹T₂h`, which is what makes `h⁻¹` map `L'` into `K'`; affects nothing.
- **Misprint** in CoratoSaidi at the proof of Theorem 4.10, p. 26: the sum defining the element `a` runs to `m`; it should be to `n`, the number of generators; affects nothing.

## For the human reviewers

- Provenance (README, last section before References): it says the author of `adamtopaz/NeukirchUchida` (Apache-2.0) agreed to its use and that no code is taken; the absolute form in `Suggested.lean` is said to be the lean-eval statement `neukirch_uchida`. Neither repository was read.
- Corato–Saïdi, which carries Layer 2's relative form, is arXiv:2307.07834v1; Crossref lists no journal version. Saïdi–Tamagawa 2022 (refereed) uses the same step.
- Not tested: NSW has the largest share of the locators (10 of 36) and could not be read, so wording and arrangement were not compared with it.
