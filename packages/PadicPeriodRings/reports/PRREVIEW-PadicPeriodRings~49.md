# Review of PadicPeriodRings (pull request #7290 at 56452b5)
**Verdict:** accepted

**Summary.** An incremental re-review of the 20 lines changed since `adf6ae5`: the comparison `D_cris(V) ≃ D_max(V)` of §7.2 is now stated for finite-dimensional linear actions with the dimension bound derived in its route, and §§7.2 and 7.3 carry source lines. The changed statement and route were recomputed and hold, including for the pulled-back action; both locators were read in the sources and support what they are cited for. Accepted; one small correction and one format note, neither blocking. One point remains for the human reviewers: the source cited most was not read.

## C01 — The source line of §7.3 asks for Frobenius injectivity from §5.3, which the route of §7.3 does not use and its `*Needs:*` line does not list

The new line under the maximal-period criterion (line 846) ends "Use §7.2 for comparison-map injectivity and §5.3 (Brinon, Theorem 1) for Frobenius injectivity", while the `*Needs:*` line of §7.3 reads "§§5.2, 5.4–5.5, 6.1–6.2, 7.1–7.2". A reader scheduling §7.3 from its needs is told in prose of an input the needs omit, and an implementer looks for a step where injectivity of `φ` enters and finds none.

The converse route applies `φ⊗1` to an equality `1⊗v=Σb_i d_i` and then uses injectivity of `B_cris⊗_{ℚ_p}V→B_max⊗_{ℚ_p}V` (the inclusion, not Frobenius) and of `α_cris,V` (the regularity argument of the first paragraph of §7.2, which uses no Frobenius). Injectivity of `φ` is used in §7.2's invariant comparison, where the source line already names it.

Either drop the clause about §5.3 from the line in §7.3, or, if the criterion is meant to be read through `D_cris(V) ≃ D_max(V)`, say so and add §5.3 to the `*Needs:*` line.

## N01 — "by equality of invariants under a surjection" in §7.2 does not say which invariants

In the last sentence of the route of §7.2 (line 777) the equality that holds and is used is `B^Γ=B^{G_K}` for the period rings and their fraction fields; `V` carries its own `Γ`-action in §6.1, so `(B⊗V)^Γ` is not a `G_K`-invariant module. §7.3 says it exactly ("the coefficient fixed fields are unchanged"); the same words would serve here.

## Previous findings

- C01 — repaired: "For a finite-dimensional `ℚ_p`-vector space `V` with a linear action of `G_K`", with the bound on `dim_{K₀} D_cris(V)` now derived from comparison-map injectivity and the pulled-back action named.
- N01 — repaired: source lines added in §§7.2 and 7.3 citing Colmez, §III.2, author-posted p. 24, and Brinon, Theorem 1; the surplus clause in §7.3 is C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §7.2 `D_cris(V) ≃ D_max(V)`, now for linear actions | `V=0`; `V=ℚ_p`; `V=ℚ_p(1)`; ramified finite-order character; `Γ→G_K` with `V` a non-pulled-back `Γ`-module | `0≃0`; `K₀=K₀`; both `K₀t⁻¹`; both `0`; for `Γ`: `B_cris^Γ=B_max^Γ=K₀`, argument unchanged | holds | none |
| §7.2 route: `dim_{K₀}D_cris(V)≤dim_{ℚ_p}V` without continuity (new sentence) | `α_cris,V` injective, localised at `Frac(B_cris)` (flat; `B_cris` a domain in `B_dR`) | `Frac⊗_{K₀}D_cris(V)` embeds in `Frac⊗_{ℚ_p}V` of dimension `dim V`; `V=ℚ_p`: `1≤1`; ramified character: `0≤1` | holds | none |
| §7.2 route: `φ` bijective on `D_cris(V)` | injective `σ`-semilinear on `K₀^d`, `d<∞`, `σ` bijective (`k` perfect); `d=∞` control | image a `K₀`-subspace of dimension `d`; for `d=∞` the count fails, so finite dimension is needed and is assumed | holds | none |
| §7.2 source line | Colmez, §III.2, p. 24; Brinon, Theorem 1 | Colmez states `φ(B_max)⊂B_cris⊂B_max` and that `B_max` may replace `B_cris` for `p`-adic representations; Brinon: `φ` injective on `B_cris`, `B_max`, `B_st` | supported | none |
| §7.3 source line | the same two locators against the converse route | inclusion chain used (Frobenius factorisation); injectivity of `φ` not used: `φ⊗1` is applied to an equality only | locators true; one clause surplus | C01 |

Statements the change does not touch stand as in the previous review, of `adf6ae5`.

- Source locators checked against the text: 2 (Colmez98 lines 1252–1259, on the page before the one headed 25; Brinon22 lines 174–188).
- Library declarations: none opened; the change adds, removes or restates no Lean declaration, and the module docstring of `TauCetiRoadmap/PadicPeriodRings/Suggested.lean` still covers the period-carrier statements as not statable.
- Cross-roadmap citations: the changed passages cite no other roadmap, so there is no table of supplier citations. In the other direction, ShortGRH/CrystallineRepresentationsAndKisinModules at this head cites PadicPeriodRings §7.2 for `D_max(V)`, the bijection and the injective maximal comparison map and §7.3 for the criterion; both state what is cited, and the widened hypothesis of §7.2 covers its use.
- Record: 8 layers at the merge base and at the head; no heading removed or added. Fingerprint kinds: §5.6 editorial (a Check reworded, no hypothesis or conclusion changed), §§7.2 and 7.3 strengthened (each gains a statement): all three correct.
- Dependency check: `depcheck: 55 roadmaps, 190 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ead597911165 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`: exit 0, 14 `sorry` warnings, no error. The automatic checks all passed; no change outside the folders the pull request owns.
- Pull request text: the title and the bullet on this folder ("finite-dimensional linear actions, including actions pulled back along a surjection to `G_K`. Cite Colmez and Brinon") agree with the head. `metadata.toml` has `core = true`.
- Seeded sample: none of its targets lies in the changed passages.

Overlap check: read PadicHodgeTheory, CrystallineRepresentationsAndKisinModules and FiniteFlatGroupsAndIntegralPadicHodgeTheory. `D_max(V)`, its comparison with `D_cris(V)` and the maximal-period criterion are owned here and cited from CrystallineRepresentationsAndKisinModules; the other two use `B_max` only through §§5.1–5.6; nothing else is shared.

Source independence: changed passages only; 3 passages compared with 2 sources (Colmez98, Brinon22), none shared. Largest share Brinon–Conrad, 26 citing lines, text not read. No layer added, removed or reordered, so contents not compared.

Research link: Layers 5–7 are the period rings and admissibility predicates of Fontaine (1994) and Colmez (1998, 2002); the new statements are Colmez's remark (1998, §III.2) that `B_max` may replace `B_cris` for `p`-adic representations, used by ShortGRH/CrystallineRepresentationsAndKisinModules. Rests on the README and the texts read.

Scope: mainstream mathematics — the added statements are in Colmez, Théorie d'Iwasawa des représentations de de Rham d'un corps local (Annals of Mathematics 148, 1998; read in the author-posted copy, venue from memory of the published record) and rest on Brinon, Proc. Amer. Math. Soc. 150 (2022), venue read on the HAL cover sheet.

## Not verifiable

- The *Source* lines of §§7.2 and 7.3 that the change does not touch (Brinon–Conrad, Propositions 9.1.6, 9.1.9, 9.2.11, Lemmas 9.2.12–9.2.13; Fontaine, Représentations `p`-adiques semi-stables, §5.1.7): their texts are not among those held and were not opened.

## Source issues

- none

## For the human reviewers

- Not tested: the source cited most, Brinon–Conrad's CMI notes (26 citing lines in `TauCetiRoadmap/PadicPeriodRings/README.md`), was not read. The change cites no new source and adds no layer.
