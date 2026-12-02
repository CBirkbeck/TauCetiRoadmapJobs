# Review of CrystallineRepresentationsAndKisinModules (pull request #3429 at edb49ec)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 122 lines changed since `17964de`. The one earlier finding is repaired: 1.3 now proves `log[ε] = μ·u` with `u` a unit of `A_max` directly from 1.1, 1.2 and the supplied `A_max`, so the presentation `B_max = B⁺[1/μ]` no longer rests on 1.5 (c); the new statements of 3.1 and 7.2 (f), (g) on the comparison-map predicate were recomputed and hold, and they match PadicPeriodRings §§4.2–4.3 at this head. One small correction and one format note remain, neither blocking; only the usual licence question is left for a human.

## C01 — After the change, 3.1 no longer says which predicate "potentially crystalline" denotes in the statements of Layers 3–6 on modules that are not finite-dimensional

The earlier text said that the crystalline hypotheses of Layers 1–6 on general coefficient modules refer to `MaxAdmissible` and `PotentiallyMaxAdmissible`. The new paragraph of 3.1 (lines 602–608) says instead that on rational representations "unqualified crystalline means the imported comparison-map predicate", and itself records that beyond finite dimension over a coefficient field the two potential notions differ ("a near-`1` spanning condition need not give one common extension"). But the statements were not reworded: 3.7 opens "Let `T` be potentially crystalline" for an arbitrary module (line 872), the linear-Frobenius bullet of 3.1 has "unique when `T` is potentially crystalline", and 4.4 (c) concludes "`ρ` is potentially crystalline" for an arbitrary commutative `ℚ̄_p`-algebra `T`. An implementer cannot tell whether 3.7 assumes the near-`1` spanning condition (what its proof uses) or the stronger single-extension condition.

No statement becomes false under either reading: the imported potential predicate implies the near-`1` spanning condition (the invariants of one inverse image of `G_L` are fixed near `1`), so hypotheses only get stronger; and for 4.4 (c) I checked the stronger conclusion, since `T` is a direct sum of copies of `ℚ̄_p(ν)`, invariants and comparison maps commute with direct sums, and one `L` making `ν` unramified serves all summands. The smallest change is one sentence in 3.1: where Layers 3–6 say "crystalline" or "potentially crystalline" of a module not assumed finite-dimensional over a coefficient field, `MaxAdmissible`, respectively `PotentiallyMaxAdmissible`, is meant.

## N01 — "not yet included in `Suggested.lean`" (3.1, line 600) and "now known" (7.1, proof route of (d)) describe a state of the text; "are not declared in `Suggested.lean`" and "are units" would be timeless.

## Previous findings

- R01 — repaired: 1.3, "Establish it here, before 1.4–1.5, by proving `log[ε]=μ·u` with `u∈A_maxˣ`, rather than by invoking the fundamental sequence of 1.5(c)"; 7.1 (d) keeps only `t=c·log[ε]`.
- C01 — repaired: the docstring now reads "The imported crystalline predicate instead uses the B_cris comparison map of PadicPeriodRings §4.3".
- C02 — repaired: the description names the other pull request and says that after either lands the other is rebased onto main.
- N01 — repaired: 3.1, "`MaxAdmissibleAlong`, `MaxAdmissible` and `PotentiallyMaxAdmissible` are proposed Lean names".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.3: `μ^(p−1) = ξ^p b + p a`, `μ^(p−1) ∈ p²A_max` | `p = 2`; general `p` | valuations in `O♭`: `μ̄^(p−1)` has `p`, `ξ̄^p` has `p`; `θ(a)=0`, `a=ξa'`; `ξ^p = p^p(ξ/p)^p`, `pξa' = p²(ξ/p)a'` | true | none |
| 1.3: `u = 1 + Σ_{n≥2} (−1)^{n+1} μ^{n−1}/n` is a unit of `A_max` | `p=2,n=2`; `n = p^k m` | bound `2⌊(n−1)/(p−1)⌋ − k ≥ 2(1+…+p^{k−1}) − k ≥ k`; `μ/2 ∈ 2A_max`; `(p,μ)^p ⊆ pA_max` | true | none |
| 1.3 → 1.4 (b) → 1.5 (c) → 7.1 (d): order of proof | the cycle of the previous review | 1.3 needs 1.1, 1.2, supplier only; 7.1 (d) uses 1.5 (c) only for `t/log[ε] ∈ ℚ_p^×` | no cycle | none |
| 7.1 (d): `t = c·log[ε]`, `c ∈ ℚ_p^×` | ratio `r = log[ε]/t` | `t = pμ·unit`, `log[ε] = μu`: `r ∈ B⁺ ⊆ B_max`; both uniformisers, `r ∈ (B_dR⁺)ˣ`; `φ(r) = r`; 1.5 (c) | true | none |
| 3.1: imported predicate, any `ℚ_p`-space, groups `(Γ,j)` | supplier text | PadicPeriodRings §4.3 defines `IsCrystalline` by `α_cris,V` bijective, no finiteness; §4.2 allows `Γ ↠ G_K`; `j(Γ) = G_{K_Γ}` as open subgroups are closed | matches | none |
| 7.2 (g): comparison map bijective ⇔ `MaxAdmissible` | `V = 0`; `V = ℚ̄_p` trivial; general `V` | ⇒: base change along `ι`; ⇐: `1⊗v = Σ φ(b_i)(φ⊗1)(y_i)` in `B_cris⊗V ↪ B_max⊗V`, so `α_cris` onto; injective by §4.3 | true | none |
| 7.2 (g) / 3.1: potential version, `V` finite over a field `E` | `E = ℚ̄_p`; infinite sum of characters of growing conductor | finitely many fixed `y_i` generate over `B_max⊗E`; `E·y_i` fixed by same subgroup; one `G_L`. Infinite sum: no common `L` | true; counterexample confirms the caveat | none |
| 7.2 (f): `Fix_F(B_max⊗W) = Fix_F(B_max⊗V)⊗_E E′`, arbitrary `E ⊆ E′` | `E′ = ℚ̄_p`, `E` infinite; arbitrary filter | finite expansion `w = Σ w_i⊗e_i`; fixed sets intersect finitely in `F`; span `S⊗_E E′` full ⇔ `S` full | true | none |
| 7.2 (b), sample: Caruso Thm 4.3.6 for index 1 | source at locator | `Caruso2019` lines 2663–2668 (p. 54): finite-dimensional `V`, crystalline ⇔ admissible for each ring of the family | supported; 7.2 (b) restricts the dimension form to that domain | none |
| 7.2, torsion remark | `T = ℤ/pⁿ` | `B_max⊗T = 0`; `T⊗ℚ = 0`, comparison map `0 → 0` bijective | true | none |
| 3.7, 4.4 (c): unqualified "potentially crystalline" on general `T` | both readings | imported ⇒ near-`1` spanning; 4.4 (c): direct sum of `ℚ̄_p(ν)`, one `L` | true under both | C01 |

Rows for untouched statements stand as in the previous review, of `17964de`.

- Source locators checked against the text: 3, in `Caruso2019` (lines 2201–2218, 2663–2668, 2693–2698).
- Library declarations opened: none new; `Suggested.lean` declares nothing and its only change is commentary.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §§4.1, 4.2, 4.3 (read in full); ArithmeticGaloisRepresentations §1.5 (on main, "Descent from `ℚ̄_ℓ`").
- Record: no layer or item added, removed or renumbered by the change; 7.2 gains part (g), parts (a)–(f) keep their letters and subjects.
- Automatic checks: all passed (the changes in the other folders are the pull request's own roadmaps and the family index). Elaboration of `Suggested.lean`: no error, no warning.
- Dependency check: `depcheck: 42 roadmaps, 352 edges, 0 problem(s)`.
- Overlap check: read SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicHodgeTheory; `A_max`, `B_max⁺`, `B_max` are owned by PadicPeriodRings §4.1, the crystalline predicate and its scalar-extension theorem by PadicPeriodRings §4.3; this roadmap owns the presentations, the auxiliary admissibility predicates and their comparison (7.2).
- Source independence: 5 passages compared with 1 source (changed passages only), none shared; largest share ShortProof, 37 file locators, text not read; arrangement not compared (no layer added, removed or reordered).
- Research link: the README's purpose is the p-adic Hodge theory used by the formal proof [ShortProof], related in Layer 7 to Fontaine (1994), Colmez (1998) and Bloch–Kato (1990); the `B_max` criterion is Caruso (2019), Theorem 4.3.6. Rests on the README and `Caruso2019`.

## Not verifiable

- Colmez (1998) and Fontaine (1994), named in the Origin lines of 1.4 and 1.5: not in the sources cache; the changed passages cite no locator in them.
- The files of [ShortProof] named under 1.3 and 3.1: not read; the change alters none of those lines.
- The sampled sections 2.1, 2.2, 4.2, 4.4, 5.2, 5.4, 5.5, 5.9, 6.1, 6.3, 7.4 are untouched (4.4 (c) and the citation of 7.2 (f) in 7.4 were read for C01 and for consistency); they were not re-reviewed.

## Source issues

- **Misprint** in Caruso2019 at Theorem 4.3.6, proof, p. 54: the source says the rings decrease with the index and places the crystalline ring between two of them for small index; it should be between the rings of index `p` and `p − 1`; affects nothing.

## For the human reviewers

- **Not tested.** The source with the largest share of locators is the repository [ShortProof] (37 file locators); its text was not read, so wording and arrangement were compared only with `Caruso2019`, on the changed passages.
