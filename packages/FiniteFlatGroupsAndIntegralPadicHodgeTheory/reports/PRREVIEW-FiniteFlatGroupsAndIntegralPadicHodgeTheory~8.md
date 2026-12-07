# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #4172 at 1218a13)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `f141f54`. The change adds ModularCurves §0.10 (the quotient by a closed finite locally free subgroup, which this pull request moves there from ModularCurves §0.2) to the needs of §§R07.1.10 and R07.G8 and to the ModularCurves bullet of Scope and ownership. Each new citation was checked against ModularCurves at this head, the source sentence of §R07.G8 against Mazur 1977, II §17, and the ranks in §§R07.G8 and R07.1.10 were recomputed. Accepted with no finding. There are two small corrections: the layer Dependencies and the supplier contract leave out §0.10, and, in untouched text, four other quotient citations still name 0C alone. There is also one format note. None of these blocks acceptance, and nothing new is left for a human to decide.

## C01 — The Dependencies of Layers R07.1 and R07.G, and the ModularCurves supplier contract, do not name ModularCurves §0.10, although the changed *Needs:* lines now cite it

A reader who takes a layer's suppliers from its Dependencies paragraph, or from the supplier contracts, misses the one section this change adds. §R07.1.10 (line 685) and §R07.G8 (line 2636) now need ModularCurves §0.10, and Scope and ownership (line 8712) lists it. Three summaries still omit it:

- the Dependencies of Layer R07.1 (line 2320) name "ModularCurves Layers 0B, `0C, 0D, 0E`, `2B` and `7E`";
- those of Layer R07.G (line 2666) name "Layers 0B–0E and `7E`", and that lettered range is §§0.2–0.5 only;
- the ModularCurves bullet under *Exact supplier contracts* (line 8915) names "Layers 0B, `0C, 0D, 0E` and `7E`".

Adding "and 0.10" in these three places would make them agree with the *Needs:* lines.

## C02 — Untouched text: four other targets that form the quotient of a finite locally free group by a closed subgroup still cite ModularCurves Layer 0C alone

The targets are:

- §R07.1.5, line 465 (`G_{v+t}/G_v`);
- §R07.1.20, line 1353 (`𝒢/ℋ`);
- §R07.1.20a, lines 1395, 1399 and 1401 (`P_n/H`);
- §R07.6.7, line 8295.

None of these citations is wrong. ModularCurves §0.3, which this pull request leaves unchanged, still states the quotient by a finite locally free equivalence relation, and that gives representability. But at this head the group quotient with its exact sequence, which these targets use, is §0.10. §R07.G8 now cites 0C and 0.10 for the same construction. If citations are to follow the material to its new number, as the change does elsewhere, §0.10 would be added at these four places. It would also go in the *Needs:* lines of §§R07.1.5, R07.1.20 and R07.1.20a; §R07.6.7 cites ModularCurves only in its sources sentence.

## N01 — The changed citations mix ModularCurves' former lettered labels with its new numbering

Examples are "Layers 0B, 0C and 0.10" (line 685) and "Layers 0B–0C and 0.10" (line 2636). §0.10 has no letter in ModularCurves' label table, so one citation uses two schemes. "§§0.2, 0.3 and 0.10" would use one.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §R07.G8 `dyadic_amalgam`, quotient now cited to ModularCurves §§0.3, 0.10 (lines 2634–2636) | `M = μ₂`; rank-four `M`; `M = 0`; base `U = Spec ℤ[1/P]` | `rk((M×D)/μ₂) = 4·rk M/2`: `4 = rk D` for `μ₂`, `8` for rank four; `M = 0` has no `μ₂`; `M×D` finite over affine `U`, so §0.3 item 3 applies | pass |
| §R07.1.10 `TruncatedBT.of_exact` (*Needs:* changed, line 685) | `μ_{p^n} ⊂ μ_{p^n}×ℤ/p^n`; `μ_{p^n} ⊂ μ_{p^{2n}}` over `𝔽_p`; `α_p ⊂ E[p]` supersingular | ranks `p^n·p^n = p^{2n}`, heights `1+1 = 2`; middle term killed by `p^{2n}`, not `p^n`; `α_p`: `ker F = α_p ≠ im V = 0`, not `BT₁` | pass |
| ModularCurves §0.10 as cited (quotient by a closed finite locally free subgroup, exact) | `μ_p ⊂ μ_{p²}` over `ℤ`; kernel of `ℤ/p → μ_p`, `1 ↦ ζ_p`, over `ℤ_p[ζ_p]` | `x ↦ x^p` gives `μ_{p²}/μ_p ≅ μ_p`, `p² = p·p`; that kernel has generic rank `1`, special rank `p`: not flat, outside §0.10 | pass |
| Mazur 1977, II §17, amalgam and Lemma 17.3, pp. 130–131 (source sentence of the changed paragraph) | printed page heads | amalgam `G = G° ∨_{μ₂} D` on printed p. 130; Lemma 17.3 (connected part over `ℤ₂` is `G°`) on p. 131 (`mazur1977` lines 3962–3985) | locator correct |
| `admissible-cohomology-bound` (sample; Mazur I §1(g), Prop. 1.7) | four elementary groups; `P ≡ 1, 3 mod 4`; `ℓ = 2` and odd | `ℤ/ℓ`: `−1 ≤ −1`; `μ₂`: `0 ≤ 0`; minimal `ℤ/ℓ`: `0 ≤ 0`; minimal `μ₂`: `h¹ = 1, 0 ≤ 1`; agrees with Mazur's table, p. 48 | pass (untouched) |
| `admissible-geometric-lengths` (sample; I §1(f)–(g), pp. 47–49) | `ℤ/ℓ`, `μ_ℓ` over `ℤ_ℓ`; full and extension-by-zero `ℤ/ℓ` | `α = 1, 0`; `δ = 0, 1` with `α = 1`; Mazur's `α` counts `ℤ/p` factors, equal to `log_p #G(𝔽̄_p)` (remark, p. 48) | pass (untouched) |
| `admissible-rank-one-global` (sample; I §1(e), Prop. 1.5, pp. 46–47) | `k = 𝔽_ℓ, 𝔽_{ℓ²}`; quadratic character of `ℚ(√5)` at `ℓ = 3` | rank `ℓ²` with `ℓ²` resp. `1` geometric points; twisted `ℤ/3` étale over `ℤ[1/5]`, neither constant nor `μ₃` (`μ₃` ↔ `ℚ(√−3)`) | pass (untouched) |
| `admissible-global-ext-vanishing` (sample; I Prop. 2.1, pp. 49–54; Prop. 4.5 Step 1, pp. 59–60) | `ℓ = 2`: extensions of `μ₂` by `ℤ/2` versus `D` | Ext¹ is the primitive part of `H¹(Sch μ_p, ℤ/p)`, zero; `D` is the nonsplit extension in the other direction (Prop. 4.2) | pass (untouched) |
| Headline `prolongation_unique_of_lt`, `genericFibre_map_bijective` (Lean unchanged) | `ℤ₃` (`e = 1 < 2`); `ℤ_p[ζ_p]` (`e = p − 1`) | `e = 1`: one model; `e = p − 1` excluded: `ℤ/p`, `μ_p` have isomorphic generic fibres, distinct models | pass |
| Headline `globalPrimeOrderClassification` | `ℓ = 2` | `ℤ/2`, `μ₂`: generic fibres isomorphic; geometric special fibres `2` and `1` points | pass |
| Headline `dieudonneEquivalenceFinite` | `ℤ/p`, `μ_p` over `𝔽_p` | both length `1`; `F` bijective for the étale `ℤ/p`, `F = 0` for `μ_p` | pass |
| Headline `flFiniteFlatDictionary` | `p = 2`; `p = 3`, length one | `p = 2` excluded by `2 < p`; the two length-one objects have `Fil¹ = 0` and `Fil¹ = M`, matching `ℤ/p`, `μ_p` | pass |
| Headline `finiteFlatClassification` | `K = ℚ_p`, `E = u − p`, length one | `𝔖/p·e` with `φ(e) = e` (cokernel `0`) or `φ(e) = u·e` (cokernel `k`, killed by `E ≡ u`): two objects, two groups | pass |
| Headline `fontaineRamificationBound` | `μ_p` over `ℤ_p`, `n = 1` | `v(𝔇_{ℚ_p(ζ_p)/ℚ_p}) = (p−2)/(p−1) < e(n + 1/(p−1)) = p/(p−1)` | pass |

- The previous review of this folder left no finding open. The README at the merge base and at this head have the same seven layers. No heading, item or Lean declaration was removed, retitled or added.
- Automatic checks: in the worker's run every check passed. In a rerun of the gate every scanner was `0` except the files-outside-the-folder check (set aside below). Dependency check: `depcheck: 49 roadmaps, 239 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The diff restricted to paths outside the pull request's own folders is empty.
- Elaboration of `Suggested.lean`, which the change leaves untouched, gave seven `declaration uses sorry` warnings (lines 94, 103, 113, 170, 257, 318, 347) and nothing else. The diff adds no backticked name. One elaborated signature was flagged: `BreuilKisin.frob` lacks `[CharP k p] [PerfectRing k p]`. Its body (`PowerSeries.map WittVector.frobenius` composed with `expand p`) needs neither, so its meaning is unchanged.
- Cross-roadmap citations resolved at this head: ModularCurves §0.10, "Quotients by finite locally free subgroups", whose *Needs:* are §§0.2 and 0.3; label table rows 0B → §0.2 and 0C → §0.3; §0.2's former sentence now points to §0.10; §0.3 is unchanged by this pull request.
- Source locators checked against `mazur1977` (Numdam open copy), 8 in all: II §17, pp. 130–131 (lines 3962–3985); I Prop. 1.5, pp. 46–47 (767–786); I §1(f)–(g), pp. 47–49 (793–864); Prop. 1.7, p. 49 (865–880); Prop. 2.1, p. 49 (883–899); Prop. 2.8 and Cor. 2.9–2.10, pp. 53–54 (1028–1050); Prop. 4.5 Step 1, pp. 59–60 (1254–1272).
- Five other open pull requests change this README: the two published-goal pull requests, the generated-lists pull request, the citation-id pull request and the one that divides the goals' layers. All carry the changed citations of §0.10, and all merge cleanly with this head.
- Overlap check: read PadicHodgeTheory, PadicLocalLanglandsForGL2Qp and PadicDifferentialEquationsAndRigidCohomology (on main). The open lists name only PadicHodgeTheory, at the heads of the pull requests above. The changed text cites the quotient by a finite locally free subgroup (owner: ModularCurves §0.10) and owns nothing new. The shared objects keep their owners: `B_HT` and the period sequences are this roadmap's, consumed by PadicHodgeTheory; the Robba carriers are NoncommutativeAndEquivariantIwasawa §F.6's. Ownership against open pull requests: the change states no construction, so there was nothing to check.
- Source independence: changed passages only. Five passages were compared with one source (`mazur1977`): the §R07.G8 source sentence against II §17, and the four sampled R07.G targets against I §§1–2 and 4. Nothing is shared beyond forced definitions; the longest run is "killed by a power of", 5 words, in the definition of an admissible group. The largest share of citations is `kisin2006`, 74 of 549 author–year mentions, which is unread. The diff adds, removes and reorders no layer, so the contents were not compared this round.
- Research link: Layer R07.G supplies the finite-flat inputs to Mazur's Eisenstein-ideal theorem (Mazur 1977, II §17 for the dyadic amalgams). The headline classifications are Raynaud 1974, Fontaine–Laffaille 1982 and Kisin 2006 (with Kim at `p = 2`), which modularity roadmaps consume. This rests on the README summary, the Layer R07.G sources and `mazur1977` II §17.

## Not verifiable

- The eleven seeded targets in Layers R07.2–R07.4 (crystalline evaluation, the two de Jong targets, tame connected–étale rank one, the crystalline comparison, the Tate-module pairing, the three cyclotomic-window targets and the two Breuil targets) lie outside the changed and affected passages and were not reread this round.
- `kisin2006`, the largest share of citations, has no open text the sources service reads (as in the previous rounds). The changed passages do not cite it.

Automatic checks set aside as false positives: when the automatic checks were run again for this review, the rule that a pull request may change nothing outside the roadmap folder under review (it protects other roadmaps from unreviewed edits) reported the forty-one other roadmap folders this pull request revises. Those folders are this pull request's own, and each has a review of its own, so nothing was changed outside the pull request.

## Source issues

- none

## For the human reviewers

- **Not tested.** `kisin2006` (74 of 549 author–year mentions, the largest share) has not been read in any round. The changed passages do not cite it, and the arrangement was not compared this round.
- **Licence.** The previous review's notes (lecture notes read from their authors' pages; two external Lean repositories linked in §R07.G5) concern untouched text and still apply.
