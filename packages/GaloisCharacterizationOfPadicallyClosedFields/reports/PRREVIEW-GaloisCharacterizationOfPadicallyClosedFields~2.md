# Review of GaloisCharacterizationOfPadicallyClosedFields (pull request #7245 at bc39a71)
**Verdict:** needs changes

**Summary.** Changes are needed: two findings, both P2, both a missing hypothesis that makes a sentence false. The Check of 2.5 fails for `p = 2`, `q ≡ 3 mod 4`, because 2.5 does not carry the "`p` odd" of 2.3–2.4; and the generalised degree formula of 4.1 (Rem. 3.16) fails when `(vK : pvK) > p`, for instance on `ℚ_p(ζ_p)((t))`. All eight findings of the previous review are repaired. There are four small corrections and three format notes, none blocking. The two Koenigsmann papers could again not be read, so Layers 1 and 2.3–2.5 were checked by computation only; nothing is left for a human to decide.

## R01 (P2) — Section 2.5 is stated for every prime `p`, and its Check is false for `p = 2`, `q ≡ 3 mod 4`

The standing hypothesis "`p` is odd" is made in 2.3 for "this section and the next", so it stops at 2.4. Section 2.5 (lines 420–432) assumes only `char K ≠ p` and `ζ_p ∈ K`, and its Check says that on `ℚ_q(ζ_p)`, `q ≠ p`, "every non-`p`-th power is `p`-rigid". Take `p = 2`, `q = 3`, so `K = ℚ_3`, with `(K^× : K^{×2}) = 4`. The element `a = 3` is not a square, and the norm of `√3` from `ℚ_3(√3)` is `−3`. This is not in `K² ∪ 3K²`: its valuation is odd, and `−3/3 = −1` is not a square in `ℚ_3`. So `3` is not `2`-rigid in the sense 2.3 defines (norms from `K(a^{1/p})` in `⋃ aⁱK^p`). It is the same failure as the Check of 2.2 had, which now carries the clause "`p` odd or `p = 2` and `q ≡ 1 mod 4`".

The sentence "Combined with 2.4, a field with `[K^× : K^{×p}] = p²` all of whose non-`p`-th powers are `p`-rigid carries a `p`-henselian valuation …" also needs `p` odd, since 2.4 is proved only for odd `p`.

The smallest change: open 2.5 with "`p` odd, as in 2.3" (Koenigsmann's Setting), which makes both the last sentence and the Check true. For odd `p` I checked the Check: `−1` is a `p`-th power, the norms from `K(a^{1/p})` are `x^p + a y^p`-type values, and the valuation argument of 2.3 with `1 + 𝔪 ⊆ K^p` gives rigidity for `v(a) ∉ pvK`, the finite residue field for unit `a`.

## R02 (P2) — The degree formula of 4.1 after Rem. 3.16 is false without `(vK : pvK) = p`

Line 595 states: for `(K, v)` henselian of characteristic `0` with `ζ_p ∈ K`, least positive value `1`, `v(p) = e(p − 1)` and residue field `𝔽_{p^f}`, `dim_{𝔽_p}(K^×/K^{×p}) = e(p − 1)f + 2`. Take `K = F((t))` with `F = ℚ_p(ζ_p)` and the composite of the `t`-adic and `p`-adic valuations. It is henselian of characteristic `0`, contains `ζ_p`, has value group `ℤ × ℤ` (lexicographic) with least positive element `1 = (0, 1)`, `v(p) = (0, p − 1) = (p − 1)·1`, so `e = 1`, and residue field `𝔽_p`, `f = 1`. The formula gives `(p − 1) + 2 = p + 1`. But `K^× = t^ℤ × F^× × (1 + tF[[t]])` with the last factor `p`-divisible, so the dimension is `1 + dim F^×/F^{×p} = 1 + (p − 1) + 2 = p + 2` by the Degree Lemma. The count `+2` contains one dimension for `vK/pvK`, which here has dimension `2`. The source's remark has the same gap (see Source issues).

Add the hypothesis "`(vK : pvK) = p`" (or "`vK` a `ℤ`-group"). The only use, Step 3.3 of 6.2, is unaffected: Step 3.2 has shown `v_KK` is a `ℤ`-group, and so is the value group of the finite extension `L`. With the hypothesis the formula holds: `vK/pvK` contributes `1`, and `Oˣ/Oˣᵖ` is that of the `p`-adic field of degree `e(p − 1)f` obtained from the core field of the standard decomposition, which contributes `e(p − 1)f + 1`.

## C01 — `metadata.toml` lacks `core = true`

The file has only `topic = "math.LO"`. The roadmap is valuation theory, Galois theory and model theory of fields, which are core areas; PadicallyClosedFields, in the same series and topic, has the key. Without it, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## C02 — The description's supplier table still lists LocalFieldsRamificationPartII §3.2 and §4.2

The description says "LocalFieldsRamificationPartII | §1.3, §2.2, §3.2, §4.1, §4.2, §5.1". The head cites §§1.3, 2.2, 3.3, 4.1 and 5.1: the tame complement is taken from §3.3, and §4.2 is no longer used, since Layer 5 now states the comparison `G_K ≅ G_K̂` itself. The row would read "§1.3, §2.2, §3.3, §4.1, §5.1", and the ownership list would gain "the comparison `G_K ≅ G_K̂` in height one".

## C03 — Two citations in the text are not in the References

3.3 (line 493) cites "Koenigsmann 2003 Prop. 3.1", and no entry for Koenigsmann 2003 is in the References (the source's bibliography has it: Encoding valuations in absolute Galois groups, in *Valuation Theory and Its Applications*, Vol. II, AMS, 2003, 107–132). The Check of 2.5 (line 431) cites "Koenigsmann 1995 Example 3", while the reference entry lists "Examples 1–2". Add the entry, marked as not consulted if that is the case, and list Example 3.

## C04 — The completion comparison of Layer 5 is also what PadicallyClosedFields Layer 7 uses

PadicallyClosedFields Layer 7 (on main) obtains `G_{K₀} ≅ G_F` as "the decompletion of LocalFieldsRamificationPartII §4.1 for the henselian field `K₀` of height one", which is the statement this roadmap now owns in Layer 5 (`G_K ≅ G_K̂`, Prop. 2.34). With the owner here, the supplier's route rests on a statement of its consumer. The statement is correct and owned where it stands, so this does not block; it would sit better as a new unit at the end of LocalFieldsRamificationPartII Layer 4, cited from both roadmaps.

## N01 — `isCyclic_charP_tfae` is in code font in 0.2 and is declared nowhere

Line 111 says Artin–Schreier theory "is built here as `isCyclic_charP_tfae`". `Suggested.lean` has no such declaration, so a reader cannot tell a proposed name from an existing one. Write it as a proposed name in prose.

## N02 — The Dependencies line of Layer 6 writes "PadicallyClosedFields §1.1, §3.3 and Layer 7"

A bare "Layer 7" on a Dependencies line is read as this roadmap's own. Write `PadicallyClosedFields §§1.1 and 3.3 and PadicallyClosedFields Layer 7`.

## N03 — `[K : K^p]` in 2.3 and 2.5 is not defined

Prop. 1.1 is stated "for `[K : K^p] > p`" and 2.5 assumes "`[K : K^p] < ∞`", while `K^p` is a set of powers and not a subfield when `char K ≠ p`; 2.5 also writes `[K^× : K^{×p}]`. Say in the Conventions what the symbol means, or use the index of `K^{×p}` in `K^×` throughout.

## Questions for the author

- The reference entry for Koenigsmann 1995b still gives pages 89–99; the previous review read 89–100 on the EuDML record. I could not reach a page that shows the range this round. Which is right?
- 1.1 (line 191): "`(F', v|F')` is `F' ∩ F(p)`-henselian". I could not read Koenigsmann 1995b Obs. 1.1 and cannot tell what "`F' ∩ F(p)`-henselian" means; is the statement that `v|F'` extends uniquely to `F' ∩ F(p)`?

## Verified sound

Earlier findings at this head: R01 (action on the Sylow pro-`q` subgroup) repaired, 3.1 now has "the component `u` of `p` in `1 + qℤ_q`"; R02 repaired, Layer 5 states "Completion in height one" (Prop. 2.34) and cites only LocalFieldsRamificationPartII §4.1; R03 repaired, 0.3 cites the two Tau Ceti declarations and the Lean statement is proved and marked a sanity check; R04 repaired, "Two nontrivial valuations"; R05 repaired, "`p` odd or `p = 2` and `q ≡ 1 mod 4`"; R06 repaired, Neukirch's case is a Check and the scope disowns the theorem; R07 repaired, "§3.3 gives the tame complement"; R08 repaired, "`√x` positive in one". C01, C02, C04, C05, N01–N03 taken up; of C03 the author's initial is corrected, the page range is the first question above.

Supplier citations of the roadmap's sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | EtaleDualityAndPerverseSheavesPartII §5.9 | yes | yes | field input (ii): Artin–Schreier, elements of prime order |
| 0.1 Check | K3BlochGroups §5.8 | yes | yes | completeness of real closed fields; Check only |
| 0.3, 4.1 | Completed/LocalGaloisGroups Layer 7 | yes | yes | rank of `G_F`; realised by the Tau Ceti declaration |
| Conventions, 1.1, 4.4 | LocalFieldsRamificationPartII §5.1 | yes | yes | composed valuations, coarsening |
| 1.1 | LocalFieldsRamificationPartII §1.3 | yes | yes | bold unit 1.3, henselization of a valued field |
| 2.4 | SaturationAndQuantifierElimination §0.3 | yes | yes | existence of saturated elementary extensions |
| 3.1 | LocalFieldsRamificationPartII §2.2 | yes | yes | `D ⊇ I ⊇ W`, character group of `Γ ⊗ ℤ_(p′)/Γ` |
| 3.1 | LocalFieldsRamificationPartII §3.3 | yes | yes | bold unit 3.3, `Kᵘ ⊗_K K_rt ≅ Kᵗ` |
| 3.2, 5 | LocalFieldsRamificationPartII §4.1 | yes | yes | `K̂` henselian, Krasner over a henselian base, continuity of roots |
| 3.2, 4.4 | DefectOfValuedFields §1.5 | yes | yes | henselianity of composites |
| 4.4 | AxKochenErshov §5.6 | yes | yes | coarsening |
| 4.4, 6.2 | SaturationAndQuantifierElimination §3.3 | yes | yes | `ℤ`-groups, `IsPresburgerGroup` |
| 5 | PerfectoidSpaces §P1.11 | yes | yes | `IsPerfectoidField.iff` |
| 5 | PerfectoidSpaces §P3.8 | yes | yes | `Perfectoid.fontaineWintenberger_nonempty` is in its Lean file |
| 6.1 | AxKochenErshov §6.1 | yes | yes | four axioms; `y² = 1 + px²`, `y³ = 1 + 2x³` |
| 6.1, 6.2, 6.3 | PadicallyClosedFields §1.1, §3.3 | yes | yes | characterization; relative algebraic closure |
| 6.1 | PadicallyClosedFields Layer 7 | yes | yes | `G_K ≅ G_F`, `[F : ℚ_p]` the p-rank |

Adversarial table (GKS = arXiv:2602.08095v2):

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 0.1 torsion, Lem. 2.56 | `ℝ`; char `p` field with finite `G_K` | `G_ℝ = C₂` normal, `ℝ` real closed; element of order `ℓ` forces formally real, so char 0 | sound; GKS lines 83–89, 1124–1140 | none |
| 0.2 Lem. 3.25 route | `Tr(x^{p−1})` for `x^p − x = a` | `Σ_j (x+j)^{p−1} = −1`, so `Tr(b) = 1`, `σ^p(y) = y + 1` | sound | none |
| 0.2 Lem. 3.26 Check | `ℚ(i)/ℚ` | norm `a² + b² ≠ −1` | sound | none |
| 0.3 small, Lem. 3.19 | `ℤ̂`; free of rank `ℵ₀`; index 0 | one subgroup per index; `ℵ₀` maps to `C₂`; empty fibre | sound; GKS lines 1663, 1672–1686 | none |
| 0.4 topology, approximation | two trivial; `p`- and `q`-adic on `ℚ` | excluded by "nontrivial"; independent, different topologies | sound | none |
| 1.1 criteria | trivial `V`; `(ℚ, ℤ_(2))`; `ℚ_p(ζ_p)`; Thm. 1.5 in the three characteristics | unique `W = L`; `−7 ≡ 1 mod 8`; `[ℚ_p(ζ_{p²}):ℚ_p] = p(p−1)`; reduces to (a), (b) | sound (1995b unread) | none |
| 1.2 elementarity | `ℝ`, `p = 2`; dense `K ⊂ ℂ` with `K^{×2}` open | no 2-henselian valuation; `x/y² ∈ U` gives `K = K²`, 2-closed | sound (source unread) | none |
| 2.2 Def. 2.67, Thm. 2.69, Check | `𝔽_q`; `ℂ`; `ℚ_q`, `p` odd | index `≤ p`; index 1; index `p²`, all rigid | sound; GKS lines 1264–1338 | none |
| 2.3 strongly `p`-rigid | `𝔽₇`, `p = 3`, `a = 2`; `𝔽₄`, `a = ω`; char `p`; `p = 2` converse | `1 + 2 = 3 ∉ {0,1,6} ∪ {0,2,5}`; `1 + ω = ω²`; `1 + a ∉ K^p ∪ aK^p`; `x²(1+m)` | sound | none |
| 2.3 Check, `x^p + 2y^p = 4z^p` | `z = 0` | forces `−2 ∈ F^p`, excluded; `4z^p ∉ F^p ∪ 2F^p` for `p ≥ 3` | sound | none |
| 2.5 pairs, Check | `ℚ_3`, `p = 2`, `a = 3`; `ℚ_5`, `p = 2` | `N(√3) = −3 ∉ K² ∪ 3K²`; all three classes rigid | Check false for `p = 2`, `q = 3` | R01 |
| 3.1 Sylow pro-`q` | `p = 2, q = 3`; `q = 2`; normal `N ∋ (a, t)`, `t ≠ 0` | `u = −2`; `u = p`; commutator `(1 − u^t, 0) ≠ 0` not centralised | sound | none |
| 3.3 Henseling Down | `ℚᵃˡᵍ/ℚ`; `ℚ_p(ζ_p)/ℚ_p` | `L` separably closed, restriction not henselian; `p`-adic | sound; GKS lines 1044–1049, 1110–1116 | none |
| 3.4 tamely branching | `ℚ_q`; `ℂ((t))`; `ℝ((t))`, `p = 2` | `p² ∣ |ℤ̂|`; `(vK:pvK) = p`, `G_k = 1`; `|G_ℝ| = 2` | sound; GKS lines 1876–1880, 1938–1975, 2073–2106 | none |
| 3.5 Thm. 3.29 and Lean | `ℝ`; `𝔽_q`; `ℝ((t))`; `s = 1`; `g² = 1` | both sides false in each; procyclic; Klein four not in `G_K`, so `C₂` | README = Lean = source | none |
| 4.1 Lem. 3.2–3.6, Degree Lemma | `ℚ₅(ζ₅)`; `ℚ₅`; `q = 2` in Lem. 3.6 | `4 + 2`; `2`; subgroups of `{±1} × ℤ₂` | sound; GKS lines 1372–1423, 1579–1583 | none |
| 4.1 Rem. 3.16 | `ℚ_p(ζ_p)((t))`; `ℤ`-group value group | formula `p + 1`, actual `p + 2`; `1 + (n + 1)` | false without `(vK:pvK) = p` | R02 |
| 4.2 Lem. 3.27 | `p = 3`; `p = 2` | `−2(ζ₃ − 1)`; `ℚ₂(√−2)` | as source, GKS lines 1839–1842 | none |
| 4.3 Pop's lemma and Lean (iii) | `ℚ_p((t))`; least element `π` in any rank | finite classes, `𝔽_p`; `(1+πx)^p ∈ 1 + π²O`, so `Kv` a quotient of `(1+𝔪)/(1+𝔪)^p` | sound | none |
| 5 Prop. 2.34, Lem. 4.9, Transfer Lemma | `ℚ_p`; `ℚ_p(p^{1/p^∞})`; value group of height `> 1` inside the hull of `v(p)` | not `p`-divisible; not small; route passes to `v_p` | sound; GKS lines 651–660, 2385–2433 | none |
| 6.1 easy direction | `p` odd, `x ∉ ℤ_p`; `p = 2` | `v(px²)` odd; `v(2x³) ≡ 1 mod 3`, cubing bijective on `ℤ₂ˣ` | sound | none |
| 6.2 hard direction | Step 3.3, `v_K(p) = 1, 2`; `C_{p−1}²`-extension of `ℚ_p` | `(p−1)² + 2` against `2(p−1)² + 2`; `ℚ_pˣ/(p−1) ≅ (ℤ/(p−1))²`, unique | sound; GKS lines 2953–3063 | none |
| 6.3 Pop, Neukirch Check | `ℚ`; `ℚ_p ∩ ℚᵃˡᵍ` | infinitely many quadratic extensions; p-rank 1 | sound; GKS lines 142–144 | none |
| `IsPRigid`, `IsStronglyPRigid`, `IsTamelyBranching` | `s + xt = 0`; `x = y = 0`; `z = 0` | excluded by `≠ 0`; `z = 0`; forces `v(y) = 0`, excluded | README = Lean | none |
| `exists_charP_absoluteGaloisGroup_equiv` | `x = 0` in `hdiv`; `hconv` | `y = 0`; `v(p) < 1` from `CharP` of the residue field | README = Lean | none |
| `isSepClosed_of_henselian_of_independent` | `V = W` | `hind` with `U = V` contradicts `V ≠ ⊤` | vacuous there, as it should be | none |

- Downstream use: Main Theorem (Summary; 6.2), 4 clauses: `G_K` → Mathlib `Field.absoluteGaloisGroup`; isomorphism of profinite groups → Mathlib `ContinuousMulEquiv`; `K ≡ ℚ_p` → Mathlib `ElementarilyEquivalent` over `Language.ring` with `compatibleRingOfRing`; `ℚ_p` → Mathlib `Padic`. Stated as `nonempty_absoluteGaloisGroup_equiv_padic_iff`; elaborates.
- Downstream use: Galois characterization of henselianity (3.5), 5 clauses: henselian → `HenselianLocalRing`; tamely branching → 3.4, `IsTamelyBranching`; Sylow pro-`p` → `TauCeti.IsProPSylow`; the excluded shapes → intrinsic conditions of the Lean statement (row above); closed normal abelian `N` → Mathlib `Subgroup`.
- Source locators checked against the text: 47 in GKS (those of 0.1–0.4, 2.1, 2.2, 3.1, 3.3–3.5, 4.1–4.4, 5, 6.1–6.3), every heading number of the reference entry found in the text.
- Library declarations opened at the pin: 6 (`TauCeti.IsTopologicallyFinitelyGenerated.finite_openSubgroup_index_eq`, `TauCeti.isTopologicallyFinitelyGenerated_fieldAbsoluteGaloisGroup`, `TauCeti.exists_apply_sub_eq_iff_trace_eq_zero`, `TauCeti.IsProPSylow`, `isCyclic_tfae`, Tau Ceti's Artin–Schreier files, which have no analogue of `isCyclic_tfae`).
- Cross-roadmap citations resolved: 17 rows above, all stating what is used.
- Automatic checks: `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`; `sections: 0 finding(s)`; `Suggested.lean` elaborates with 15 `sorry` warnings and nothing else.
- One-tactic probe: none of the 15 sorried theorems closes with `rfl`, `simp`, `infer_instance` or `decide`. `isSmall_absoluteGaloisGroup_padic` is proved and marked as a sanity check.
- Signatures: the elaborated types of the 28 declarations were read against the README; the only section variables are `p` and `Fact p.Prime`, and no statement lost a hypothesis.

Overlap check: read PadicallyClosedFields (main and its open revision), AxKochenErshov, DefectOfValuedFields, CiFieldsAndArtinsConjecture, DecompositionGroupsOfNumberFields. Neukirch's theorem: owner DecompositionGroupsOfNumberFields §3.4, a Check here. The comparison `G_K ≅ G_K̂`: owner this roadmap, used in a route by PadicallyClosedFields Layer 7 (C04). F. K. Schmidt's theorem on independent henselian valuations: owner this roadmap; DefectOfValuedFields uses it in a Check and states it nowhere; the theorem of that name in DecompositionGroupsOfNumberFields §1.1 is a different statement. Nothing else shared.

Source independence: 12 passages compared with 1 source (GKS), none shared; largest share GKS, about 96 of 127 locators; contents compared with GKS §§1–5: independent (Layer 0 draws on its §§1, 2.3, 3.2, 3.3; Layer 3 on §§2.2, 2.3.3–2.3.4, 3.4; Layer 4 on §§2.3.2, 3.1–3.3; Layers 1 and 2.3–2.5 are from Koenigsmann's papers, which could not be read).

Research link: The Main Theorem is Efrat 1995 and Koenigsmann 1995 (Pop's conjecture, 1988); the route is Gitin–Koenigsmann–Stock 2026, which connects it to Jahnke–Kartas on perfectoid fields. Rests on GKS §1 and the README.

Scope: mainstream mathematics — Koenigsmann, J. reine angew. Math. 465 (1995), DOI resolves at the publisher; Koenigsmann, manuscripta math. 87 (1995), DOI record; Efrat, Israel J. Math. 91 (1995), from the GKS bibliography; GKS is an arXiv preprint restating these. No cited manuscript is the pull request author's.

## Not verifiable

- Koenigsmann 1995 (Crelle 465): the publisher page is not open; the Setting, Definition, Examples 1–3, Prop. 1.1, Lem. 1.2, Lem. 2.1, Main theorem, Cor. 2.2, Prop. 3.1 were not read.
- Koenigsmann 1995b (manuscripta math. 87): paywalled; Obs. 1.1, Props. 1.2–1.4, Thm. 1.5, Thm. 2.1, Cor. 2.2, Rem. 2.3, Prop. 3.1, Thm. 3.2 were not read.
- Efrat 1995, Jarden–Ritter 1979, Neukirch 1969, Arason–Elman–Jacob 1987, Ware 1981: not read; Thm. A, the Theorem of p. 2 and §2 Example (1), Theorem 1, Thms. 3.8–3.9, Lem. 4.3 and Thm. 4.4 rest on the README.

Automatic checks set aside as false positives: the report of TeX-only syntax at nine places, all inside inline code spans that wrap across a line break and render as code.

## Source issues

- **Error** in GKS at Remark 2.30, p. 17: the source says the generator of the right factor of the Sylow `q`-subgroup `ℤ_q ⋊ ℤ_q` of `G_{ℚ_p}` acts by raising to the power `p`; it should be the component of `p` in `1 + qℤ_q` (false for `p = 2`, `q = 3`); affects nothing.
- **Gap** in GKS at Fact 2.41, p. 20: the source says two valuations induce the same topology if and only if they are dependent; it should assume both nontrivial (two trivial valuations are independent with equal topologies); affects nothing.
- **Gap** in GKS at Remark 3.16, p. 42: the source says the dimension of `K^×/K^{×p}` is `e(p−1)f + 2` given `ζ_p`, a least positive value and finite residue field; it should also assume `(vK : pvK) = p` (fails for `ℚ_p(ζ_p)((t))`); affects nothing.
- **Gap** in GKS at Step 1.1 of §5, p. 75: the source lists the closed normal subgroups of `ℤ_q ⋊ ℤ_q` as products of subgroups of the factors; it should allow non-product extensions, all still non-abelian; affects nothing.

## For the human reviewers

- none
