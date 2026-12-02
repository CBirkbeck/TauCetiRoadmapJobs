# Review of PadicPeriodRings (pull request #3429 at c3e5d50)

**Verdict:** accepted

**Summary.** An incremental re-review of the 109 lines changed since `17964de`. The three small corrections and the question of the previous report are all repaired, and the new mathematics (the ramified presentation `A_max,K` with the `θ_v` injectivity proof, the Frobenius-injectivity route, the algebraic invariant functors for arbitrary `V`, and crystallinity defined by the comparison map) was recomputed on degenerate instances and holds. No finding; three small corrections (the injectivity route for arbitrary `V` leans on a regularity statement made only for continuous `V`; three pointers into ShortGRH do not name the sub-roadmap; one Caruso locator stops two pages short) and one format note. Nothing is left for a human to decide.

## C01 — The injectivity of `α_cris,V` for arbitrary `V` is routed through a regularity statement that §4.3 makes only for continuous `V`

In §4.3 (`TauCetiRoadmap/PadicPeriodRings/README.md`, lines 545–547) the route reduces to the finite-dimensional stable span of the support of the invariant tensors and says "the finite-relation regularity argument applies". The reduction is right: if `x∈(B⊗V)^G` has minimal support space `V_x`, then `x=gx∈B⊗gV_x` gives `V_x⊆gV_x`, hence equality by dimension. But the action on `V_x` need not be continuous, and the regularity paragraph just above (line 522) now opens "For finite-dimensional continuous `V`, prove regularity …", so an implementer who cites that target for `V_x` is stuck.

The argument itself needs neither continuity nor finite dimension: for a shortest relation `Σ c_i d_i=0` with `c_i∈Frac(B_cris)`, `c_1=1` and `d_i∈D_cris(V)` independent over `K₀`, subtracting its transform by `g` leaves a shorter relation, so every `c_i` is fixed, hence in `Frac(B_cris)^{G_K}=K₀`, a contradiction. Smallest change: one clause in line 522 or 545 saying that the injectivity half of regularity is proved for every linear action (it uses only `Frac(B)^{G_K}=B^{G_K}`), and that only the dimension bound and the period-line criterion are restricted to finite-dimensional `V`.

## C02 — Three pointers of the new text say "ShortGRH" where the object lives in ShortGRH/CrystallineRepresentationsAndKisinModules

In §4.1, line 430, "ShortGRH §§7.1(f), 7.2(a)" resolves to nothing: the ShortGRH index has no §7.1. The sections meant are ShortGRH/CrystallineRepresentationsAndKisinModules §7.1(f) (its line 1638, `B_max^{G_K}=K₀` by the injective Frobenius) and §7.2(a) (line 1688, `φ⊗1` injective), which do use the supplied injectivity. Likewise "ShortGRH's element `μ`" (line 425) and "ShortGRH's groups over `G_p` by taking `K=K_Γ`" (line 501) refer to that roadmap's Conventions (its lines 61–62: `j:Γ→G_p` with open image `G_{K_Γ}`); `K_Γ` is not defined here. The Check at line 484 already names the roadmap in full; writing the same name in these three places is enough, with "its fixed field `K_Γ`" at line 501.

## C03 — The identification `A_1=A_max` is not in the cited pages of Caruso

The Frobenius-injectivity paragraph of §4.1 (lines 423–427) cites Caruso §3.2.2, pp. 36–37, for the radius-indexed rings and then uses "At `r=1`, `A_1=A_max`". Pages 36–37 define `A_μ`, state `A_μ⊆A_μ′` for `μ≥μ′` and the Frobenius isomorphisms `A_μ→A_(pμ)` (Caruso19 lines 1782–1800, 1822–1824); the identification of `A_1` with `A_max` is in §3.3.1, p. 39 (lines 1913–1917). Add "and §3.3.1, p. 39" to the locator. The References entry gives pp. 35–37 for §3.2.2, which begins on p. 36.

## N01 — `IsCrystalline` is in code font but is declared nowhere

§4.3 (lines 525, 536, 548) writes `IsCrystalline` as code, and the module docstring of `Suggested.lean` says the predicate is not statable at the pins; a reader cannot tell a proposed name from a declaration. Write "a predicate we call crystalline" or say that the name is proposed.

## Questions for the author

- Caruso introduces `A_μ` as a set of series `Σ_{i∈ℤ}[ξ_i]pⁱ` and states the completion description, the inclusions and the Frobenius isomorphisms without proof (Caruso19 lines 1782–1788, 1800, 1822–1824), for `K` finite over `ℚ_p` (line 115; the footnote at line 138 says the results extend). The step the route needs is that the map from the completion of `A_inf[[p^♭]^p/p]` to `A_max` is injective. Does the intended proof use uniqueness of the Witt-series coefficients, and where is that proved? I found no proof in the cited pages and did not settle uniqueness myself; modulo `p` the map is `(R/p^♭ᵖ)[Y]→(R/p^♭)[X]`, `Y↦p^{p−1}Xᵖ=0`, so it is not injective on reductions, which is the difficulty the paragraph warns about. The statement itself is standard (Colmez98 line 1256 forms `⋂φⁿ(B_max)`).

## Previous findings

- C01 — repaired: "Colmez, *Espaces de Banach de dimension finie*, §8.4, p. 60 (`θ_v` expansion), and §8.5, pp. 61–62 … ; Colmez, *Théorie d'Iwasawa* …, §III.2, pp. 24–25"; both papers are in References with the author-posted copies.
- C02 — repaired: "The auxiliary `B_max`-admissibility criterion is compared with §4.3's crystalline predicate in ShortGRH/CrystallineRepresentationsAndKisinModules §7.2"; that section exists and states the comparison (its line 1722).
- C03 — repaired: the module docstring now reads "consumes from RamificationOfCompleteDiscretelyValuedFields §4a.3 (README §0.3)", as README §0.3 and the supplier table do.
- Question (locator or route for Frobenius injectivity on `B_max`) — answered: a route through Caruso §3.2.2 is given; see C03 and the question above.

## Verified sound

| Statement | Instances | Left side computed | Right side computed | Result / change |
| --- | --- | --- | --- | --- |
| `A_max,K` = `π`-adic completion of `A_inf,K[v]`, `v=([π^♭]−π)/π` (§4.1) | `K=K₀`, `π=p` | `v=([p^♭]−p)/p=ξ/p`; `A_inf,K=A_inf` | `A_max` = `p`-adic completion of `A_inf[ξ/p]` | Agree; Colmez02 lines 2612–2613 (algebra generated by `π⁻¹I_K`, `I_K=(π,[π^♭]−π)`) |
| Galois stability of `A_inf,K[v]` | `g[π^♭]=[π^♭][ε]^c` | `g(v)=v[ε]^c+([ε]^c−1)` | both terms in `A_inf,K[v]` | Stable; action extends to the completion |
| `B_max,K⁺≅K⊗_{K₀}B_max⁺` by norm comparison | `e=[K:K₀]`, `πᵉ=p·unit` | `([π^♭]/π)ᵉ = unit·[p^♭]/p` | `O_K⊗A_inf[[p^♭]/p] ⊆ A_inf,K[[π^♭]/π] ⊆ p⁻¹(O_K⊗A_inf[[p^♭]/p])` | Lattices commensurable; Colmez02 lines 2636–2652 |
| `θ_v` coordinates: `B_max,K⁺≅C_K{X}`, `B_dR⁺≅C_K[[X]]`, linear only | `x=v`; `x=v²` | `θ_v(v)=X`, `θ_v(v²)=X²` (Colmez02 Prop. 8.10); `s` is `K`-linear, not multiplicative | `C_K{X}⊂C_K[[X]]` injective | Injectivity of `K⊗B_max⁺→B_dR⁺` follows; Colmez02 lines 2554–2562, 2657–2669 |
| Ramified Frobenius has `σ`-twisted target | `K≠K₀` | `φ` is `σ`-semilinear over `K₀` | `1⊗φ` defined only `K⊗_{K₀}B→K⊗_{K₀,σ}B` | Statement right; no endomorphism claimed |
| Frobenius injective on `B_max` via `A_1→A_p⊆A_1` | `x=[p^♭]/p`; `x/tᵐ` | `φ(x)=[p^♭]ᵖ/p`, `v^♭=p`, in `A_p`; `p≥1` so `A_p⊆A_1` | `φ(x/tᵐ)=φ(x)/(pᵐtᵐ)`, zero iff `φ(x)=0` | Holds given the expansion step; Caruso19 lines 1800, 1822–1824; C03, question |
| "completion of `A_inf[φ(ξ)/p]` as image ring" | `ξ=[p^♭]−p`; `ξ′=uξ` | `φ(ξ)/p=[p^♭]ᵖ/p−1` | `A_inf[φ(ξ′)/p]=A_inf[φ(u)φ(ξ)/p]`, same ring | Equal to `A_inf[[p^♭]ᵖ/p]`; no change |
| `D_cris` for arbitrary `V`, `Γ↠G_K` (§4.2) | trivial `V=ℚ̄_p`; `V=0`; `Γ` over `G_p` | `(B⊗V)^G=⊕_basis B^G=K₀⊗V`; `0` | `B^Γ=B^{G_K}=K₀`; ShortGRH `j(Γ)=G_{K_Γ}` open | Scalar fields `K₀`, `K` as stated |
| `IsCrystalline V` := `α_cris,V` bijective (§4.3) | `V=ℚ̄_p` trivial; `V=0`; `ℚ_p(η)`, `η` finite order ramified | associativity iso; `0→0` iso; `D_cris=0`, `α` not onto | old predicate on finite-dim continuous `V`: `dim D=dim V` iff `α` iso (period-line criterion) | Non-vacuous; agrees with the earlier predicate on its domain |
| `D_cris(V⊗_E E′)=D_cris(V)⊗_E E′`, crystalline iff | `E′=⊕_I E`, `I≠∅` | `B⊗(V⊗_E E′)=⊕_I B⊗V`, invariants `⊕_I D_cris(V)` | `α` for `⊕_I V` is `⊕_I α_V`; iso iff `α_V` iso | Holds for arbitrary `E⊆E′` |
| `α_cris,V` injective for every `V` | support space `V_x`; shortest relation | `V_x⊆gV_x`, equal by dimension | fixed coefficients lie in `Frac(B_cris)^G=K₀` | True; hypothesis placement: C01 |

Rows for the untouched statements stand as in the previous review, of `17964de`.

- Source locators checked against the text: Colmez02 §8.4 p. 60, §8.5 pp. 61–62, Remark 8.13, Proposition 8.14 (lines 2532–2671); Colmez98 §III.2 pp. 24–25 (lines 1236–1262); Caruso19 §3.2.2 pp. 36–37 and §3.3.1 p. 39 (lines 1753–1828, 1913–1917). The untouched Brinon–Conrad and Fontaine locators of §§4.1–4.3 were not reopened.
- Library declarations opened: none new; no Lean statement changed (0 declarations added, removed or restated), and the changed docstring names only README sections.
- Cross-roadmap citations resolved at this head: PadicHodgeTheory §0.5 (line 176; imports the ramified presentation, norm comparisons and `θ_v` proof, keeps logarithms and the associated-graded comparison); ShortGRH/CrystallineRepresentationsAndKisinModules §3.1 (line 583, imports the predicate), §7.1(e),(f), §7.2(a) and the comparison at line 1722; RamificationOfCompleteDiscretelyValuedFields §4a.3 as README §0.3 records it.
- Record: no heading, layer or item of the README at the merge base is removed or renumbered; the semistable and de Rham dimension-equality predicates and their comparison equivalences are kept.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The pull request changes nothing outside the roadmap folders named as its own.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else. The one-tactic probe and the `#check @name` comparison were not rerun: only the module docstring changed.
- Pull-request text: the description states the §4.3 definition, the ramified presentations and `θ_v` proof in §4.1, the Caruso route, the corrected Colmez citations and that the Lean change is commentary only; each agrees with this head. No removed section, declaration or supplier.

Overlap check: read PadicHodgeTheory, ShortGRH/CrystallineRepresentationsAndKisinModules and RamificationOfCompleteDiscretelyValuedFields (FiniteFlatGroupsAndIntegralPadicHodgeTheory unchanged since the previous review); `A_max,K`, `B_max,K⁺`, the tensor identification and the `θ_v` injectivity: owner PadicPeriodRings §4.1 (PadicHodgeTheory §0.5 imports them); the crystalline predicate and `α_cris`: owner PadicPeriodRings §4.3 (CrystallineRepresentationsAndKisinModules §3.1 imports it and keeps `B_max`-admissibility). No `Suggested.lean` at this head declares `IsCrystalline`.

Source independence: changed passages only: 7 passages (Frobenius-injectivity paragraph, ramified presentation, `θ_v` paragraph, source line, new Check, §4.2 definition, §4.3 crystallinity) compared with 3 sources (Colmez02 lines 2532–2671, Colmez98 lines 1236–1262, Caruso19 lines 1753–1828), none shared beyond formulas and definitions the mathematics forces; locator shares not recounted and contents not compared, since no layer is added, removed or reordered.

Research link: the period rings of Fontaine (Astérisque 223, 1994) and the fundamental sequence of Colmez–Fontaine (2000), as in the README's sources; `B_max` is the variant Colmez (1998, 2002) uses in place of `B_cris`, with the same crystalline periods (Colmez98 lines 1245–1259). Rests on the README's references and the two texts read.

## Not verifiable

- Uniqueness of the Witt-series expansion in Caruso's `A_μ`, on which the literal form of the route in §4.1 rests: the source gives no proof and I did not settle it (see the question).
- The untouched locators of §§4.1–4.3 into Brinon–Conrad and Fontaine were not reread in this re-review; they stand as in the earlier reviews.

## Source issues

- **Misprint** in Colmez02 at Remark 8.13, printed p. 62: the source says the natural continuous map into `B_dR⁺` starts from `K⊗_{K₀}B_max ≅ B_max,K⁺`; it should be `K⊗_{K₀}B_max⁺ ≅ B_max,K⁺`, as two lines earlier; affects nothing.
- **Gap** in Caruso19 at §3.2.2, printed p. 37: the source says `A_μ` is a set of two-sided Teichmüller series, equal to a `p`-adic completion, with `A_μ⊆A_μ′` and Frobenius isomorphisms, giving no proof; it should be justified by proving well-definedness and injectivity of the transition maps; affects the proof.

## For the human reviewers

- none
