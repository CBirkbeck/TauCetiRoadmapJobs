# Review of PadicPeriodRings (pull request #7290 at adf6ae5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 41 changed lines since `ead5979`. The two statements the change adds (the comparison `D_cris(V) ≃ D_max(V)` with injectivity of the maximal comparison map in §7.2, and the maximal-period criterion for crystallinity in §7.3), their proof routes, the reworded Check of §5.6 and the `*Needs:*` line of §7.3 were recomputed step by step and hold as written, including at `p=2`, for arbitrary perfect residue field and for the pulled-back actions. Accepted; one small correction and one format note, neither blocking. One point is left for the human reviewers: the source cited most was not read.

## C01 — The comparison `D_cris(V) ≃ D_max(V)` of §7.2 assumes continuity, which neither the statement nor its route uses

The paragraph "Crystalline and maximal invariant periods" of §7.2 (line 760) is stated for a finite-dimensional continuous `V`, while the criterion of §7.3 that sits beside it is stated for every linear action and for the pulled-back action of a group `Γ` surjecting onto `G_K`. A reader who wants the invariant comparison for a finite-dimensional `V` with a merely linear action, or for `Γ`, finds it excluded although the route gives it.

The route uses three things only: injectivity of `φ⊗1` on `B_max⊗_{ℚ_p}V` (§§5.2–5.3, any `V`), `φ(B_max)⊆B_cris` (§5.2), and `dim_{K₀}D_cris(V)<∞`. The last follows from the injectivity of `α_cris,V` proved in the first paragraph of §7.2 for every linear action: `B_cris⊗_{K₀}D_cris(V)` embeds in the free `B_cris`-module `B_cris⊗_{ℚ_p}V` of rank `dim V`, so `dim_{K₀}D_cris(V)≤dim_{ℚ_p}V` with no continuity. Finite dimension is needed (surjectivity of the semilinear Frobenius on `D_cris(V)` is a dimension count); continuity is not.

The statement would be at the generality of its route as "For a finite-dimensional `ℚ_p`-vector space `V` with a linear action of `G_K` (or the pulled-back action of `Γ` as in §6.1)". Keeping "continuous" is also consistent, since the consumer, ShortGRH/CrystallineRepresentationsAndKisinModules §3.5 (c), applies it to continuous `V` only; this is an offer.

## N01 — The two new statements carry no locator, although the README's own sources give one

§5.2 already cites Colmez, *Théorie d'Iwasawa des représentations de de Rham d'un corps local*, §III.2, p. 24, for `φ(B_max)⊆B_cris⊆B_max`; the same paragraph of that text says that `B_max` may replace `B_cris` for `p`-adic representations for this reason, which is the comparison of §7.2. Brinon's Theorem 1 (cited in §5.3) is the injectivity both routes use. Naming these two locators at the new paragraphs of §§7.2 and 7.3 would let a reader place them.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §7.2 `D_cris(V) ≃ D_max(V)` (new) | `V=ℚ_p`; `V=ℚ_p(1)`; a ramified finite-order character | `V=ℚ_p`: `B_max^{G_K}=B_cris^{G_K}=K₀`. `ℚ_p(1)`: both sides `K₀t⁻¹`. Ramified character: `D_cris=0`, so `D_max=0` | holds | none |
| §7.2 route: `φ` bijective on `D_cris(V)` | injective `σ`-semilinear map on `K₀^d`, `σ` an automorphism | image is a `K₀`-subspace (`σ` onto) of dimension `d` | holds; needs `d<∞` only | C01 |
| §7.2 route: `x∈D_max ⇒ x∈D_cris` | `x` invariant in `B_max⊗V` | `φ(x)∈(B_cris⊗V)^{G_K}`; `y` with `φ(y)=φ(x)`; `φ⊗1` injective, so `x=y` | holds | none |
| §7.2 injectivity of `B_max⊗_{K₀}D_max(V)→B_max⊗V` (new) | relation `Σb_i d_i=0`, `d_i` independent | `Σφ(b_i)φ(d_i)=0`, `φ(b_i)∈B_cris`, `φ(d_i)` independent; so `φ(b_i)=0`, `b_i=0` | holds | none |
| §7.3 maximal-period criterion (new), both directions | `V=0`; trivial `V=ℚ̄_p` (infinite-dimensional); ramified finite-order character; `Γ` pulled back | `V=0`: both true. `ℚ̄_p`: invariants `K₀⊗ℚ̄_p` span, `α_cris` is tensor associativity. Ramified character: invariants `0`, not crystalline. `Γ`: fixed fields unchanged | holds, no finiteness used | none |
| §7.3 converse route | `1⊗v=Σb_i d_i` in `B_max⊗V` | after `φ⊗1`: left side `1⊗v`, right side in the image of `B_cris⊗_{K₀}D_cris(V)`; `B_cris⊗V→B_max⊗V` injective (`V` free over `ℚ_p`) | `α_cris,V` surjective; injective by §7.2 | none |
| §5.6 Check, "`φ(B_max)⊆B_cris⊆B_max⊆B_dR`" (reworded) | Colmez, §III.2, p. 24 | the source states the first two inclusions; §7.3's route uses the first | true | none |
| §5.2 (affected, cited by both new routes): `φ(B_max)⊆B_cris`, `φ` injective on `B_max` | Colmez §III.2 p. 24; Brinon Proposition 1 and Theorem 1 | both read in the source at the locator | supported | none |
| §7.3 `*Needs:*` gains §5.2 | the inputs of the new route | §5.2 (embedding, Frobenius factorisation), §6.1 (`Γ`), §7.2 (injectivity); §5.3 not used in §7.3 | complete | none |

- Source locators checked against the text: 4 (Colmez98 lines 1236–1259 and 1262–1266 for §III.2, pp. 24–25; Colmez02 lines 2605–2656 for §8.5, pp. 61–62, Remark 8.13 and Proposition 8.14; Brinon22 lines 174–188 for Proposition 1 and Theorem 1).
- Library searched at the pin for the carriers of the new statements: no `BMax`, `BCris` or period-functor declaration in the pinned Tau Ceti or Mathlib; the module docstring of `TauCetiRoadmap/PadicPeriodRings/Suggested.lean` says the period-carrier signatures are not statable, which covers both new statements. No Lean declaration is added, removed or restated.
- Cross-roadmap citations: the changed passages cite no other roadmap (the one removed sentence cited ShortGRH/CrystallineRepresentationsAndKisinModules §7.2), so there is no table of supplier citations. Read in the other direction, that roadmap at this head cites PadicPeriodRings §7.2 for `D_max` and the invariant comparison (its §§1.4, 3.5, 7.2) and §7.3 for the criterion (its §§3.1, 3.5, 7.2): both exist and state what is cited.
- Record: 8 layers at the merge base and at the head, none removed, retitled or added; no heading removed; both new units are bold-labelled paragraphs inside §§7.2 and 7.3.
- Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ead597911165 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`: exit 0, `sorry` warnings only. The automatic checks all passed.
- Pull request text: the title and the two bullets about this folder (§7.3 criterion; §7.2 comparison "for finite-dimensional continuous representations") agree with the head; no section, declaration or supplier of this folder is removed.
- Previous report: it reviewed another pull request's revision of this folder and has no finding; its deferred item on the Teichmüller logarithm (§5.7 against PadicHodgeTheory §0.5) concerns text this change does not touch and stands as it was.

Overlap check: read PadicHodgeTheory, CrystallineRepresentationsAndKisinModules and FiniteFlatGroupsAndIntegralPadicHodgeTheory. `D_max(V)`, its comparison with `D_cris(V)` and the maximal-period criterion were stated in CrystallineRepresentationsAndKisinModules; this pull request moves them here and that roadmap now cites §§7.2–7.3, so PadicPeriodRings is the single owner. PadicHodgeTheory and FiniteFlatGroupsAndIntegralPadicHodgeTheory use `B_max` only through §§5.1–5.6; nothing else is shared.

Source independence: changed passages only; 4 passages compared with 2 sources (Colmez98, Brinon22), none shared. Largest share Brinon–Conrad, 26 citing lines, text not read. No layer added, removed or reordered, so contents not compared.

Research link: Layers 5–7 are the period rings and admissibility predicates of Fontaine (1994) and Colmez (1998, 2002); the new statements are Colmez's remark (1998, §III.2) that `B_max` may replace `B_cris` for `p`-adic representations, used by ShortGRH/CrystallineRepresentationsAndKisinModules. Rests on the README and the texts read.

Scope: mainstream mathematics — the added statements are in Colmez, Théorie d'Iwasawa des représentations de de Rham d'un corps local (Annals of Mathematics 148, 1998; read in the author-posted copy, venue from memory of the published record) and rest on Brinon, Proc. Amer. Math. Soc. 150 (2022), venue read on the HAL cover sheet.

## Not verifiable

- The *Source* lines of §§7.2 and 7.3 (Brinon–Conrad, Propositions 9.1.6, 9.1.9, 9.2.11, Lemmas 9.2.12–9.2.13; Fontaine, Représentations `p`-adiques semi-stables, §5.1.7) are untouched and their texts are not among those held; they were not opened.
- The targets of the seeded sample outside the changed and affected passages (§§0.3–0.5, 1.1, 2.4–2.6, 3.2, 3.3, 4.3, 6.1, 7.5) lie in text the change does not affect and were not reopened.

## Source issues

- none

## For the human reviewers

- Not tested: the source cited most, Brinon–Conrad's CMI notes (26 citing lines in `TauCetiRoadmap/PadicPeriodRings/README.md`), was not read. The change cites no new source and adds no layer.
