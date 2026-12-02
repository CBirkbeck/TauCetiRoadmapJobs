# Review of PadicHodgeRegulators (pull request #3432 at e412571)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 119 changed lines since `059d4e2`. The extension of §§1.0–1.4 and 1.7 to complete discretely valued bases with perfect residue field was checked statement by statement (exactness of the three period sequences, the cup-product isomorphism on Tate twists, the kernel of the dual exponential, the excluded case ℂₚ), against Kato2004 §§9.1–9.3 at its locator and against the supplier sections it names; no finding. There are three small corrections (one untouched Check in §4.3 that the change now contradicts) and one format note, none blocking; nothing is left for a human to decide.

## C01 — The second Check of §4.3 still says the completed maximal unramified extension is outside §1.3's logarithm

The Check (README line 663) reads "K/ℚ_p is infinite and outside the Bloch–Kato logarithm of §1.3; no étale conclusion is drawn there". At this head §1.3 is stated for the general base, and the first Check of §1.0 (line 102) admits exactly this field; for V=ℚₚ(2) the hypothesis of §1.3 even holds there (φ=p⁻²σ has no nonzero fixed vector on K·d₂, and H⁰=0). A reader is told in one place that the field is admitted and in another that it is excluded.

What still fails for this K is §4.2's comparison, which is stated for finite K/ℚₚ. The smallest change: "…but K/ℚₚ is infinite, so §4.2's comparison, stated for finite K/ℚₚ, does not apply; no étale conclusion is drawn there."

## C02 — The last Check of §1.2 compares two dimensions that coincide on the general base

Section 1.2 is now stated for the general base, but its last Check (line 156) separates H¹_e=H¹_f from H¹(K,ℚₚ(1)) by the dimensions [K:ℚₚ] and [K:ℚₚ]+1. For K=Frac W(F̄ₚ) both are the same infinite cardinal, so the count no longer shows that the exponential misses the valuation direction (it still does: the Kummer class of a uniformizer is not crystalline). §1.1 received the sentence "The checks below use K/ℚₚ finite"; the same sentence on §1.2's *Needs* line, or "For K/ℚₚ finite" at the head of this Check, repairs it.

## C03 — The continuous-cochain machinery of §§1.0 and 1.4 has no named owner

The *Needs* line of §1.0 (line 97) lists "continuous cochains, tensor products and connecting maps" without a supplier, and §1.4 asks to "justify passage to the inverse limits, including the required control of cohomology and lifts" with none either, while the change removes the citation of ArithmeticGaloisDuality §R02.1.2 from §1.1. That section (continuous cochains into inverse limits, lifting along surjections; supplied by PerfectoidTowers §P9.0 and stated for profinite groups with jointly continuous action, with no finiteness of K) is what both routes use, and §7.7 of this README already cites it. Naming it on the two *Needs* lines lets an implementer see that the limit and lifting steps are imported and not new targets.

## N01 — One formula of §1.4 has a TeX subscript outside a code span

In the second Check of §1.4 (line 218), `c⁺_{K,ℚₚ}` stands in running text; put it in a code span as the definition above it does, or write c⁺ for K and V=ℚₚ.

## Questions for the author

- Kato1993, Chapter II, §1.2, "especially Proposition 1.2.3" (§§1.0, 1.4 and the References): could the proposition number be confirmed against the printed text? The volume is not legally readable here; LZ2014 line 214 cites the same lectures at §II.1.4 for the dual exponential as the Tate dual of exp, which is the other description, so the two locators are at least distinct subsections.

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| §1.0 companion sequence `0→ℚₚ→B_cris⊕B_dR⁺→B_cris⊕B_dR→0`, arrow ((1−φ)x, x−y) | kernel; surjectivity at (a,b) | Kernel: φx=x, x=y∈B_dR⁺, so x∈B_e∩B_dR⁺=ℚₚ. Surjective: solve (1−φ)x=a, correct x by B_e using B_e+B_dR⁺=B_dR | Exact; agrees with NoncommutativeAndEquivariantIwasawa §F.6's arrows |
| §1.0 ι_V bijective for de Rham V; im ∂_V=H¹_e | V=ℚₚ, ℚₚ(1), any perfect k | V=ℚₚ: D_dR/Fil⁰=0 and (B_dR/B_dR⁺)^G=0 since H¹(B_dR⁺)=K·log χ injects into H¹(B_dR). V=ℚₚ(1): both sides K | Holds; needs only H⁰,H¹ of C_K(i), which PadicPeriodRings §2 states on this base |
| §1.4 c⁺: Fil⁰D_dR(V)≃H¹(K,B_dR⁺⊗V) | V=ℚₚ, ℚₚ(1), ℚₚ(−1) | ℚₚ: K ≃ K·log χ, c⁺(1)=log χ. ℚₚ(1): Fil⁰=0 and H¹(tB_dR⁺)=0. ℚₚ(−1): Fil⁰=K and H¹(t⁻¹B_dR⁺)=K | Holds in all three; dualExp(log χ)=1, dualExp=0 on ℚₚ(r), r≥1 |
| §1.0 negative control K=ℂₚ | V=ℚₚ | G trivial: H⁰=ℂₚ, H¹=0; no isomorphism | Check true; discreteness needed (χ has infinite image on a discretely valued K) |
| §1.4 ker dualExp=H¹_g | V=ℚₚ(1); de Rham V | H¹(B_dR⁺⊗V)→H¹(B_dR⊗V) is Fil⁰D_dR→D_dR under c⁺, c: injective, so both kernels agree. ℚₚ(1): ker=H¹=H¹_g, κ(π)∉H¹_f | Holds |
| §1.2 crystalline sequence on the general base | V=ℚₚ; K=ℚₚ and K=Frac W(F̄ₚ) | ℚₚ: 1−σ=0, H¹_f has dimension 1=H¹_ur. Frac W(F̄ₚ): 1−σ surjective on K, kernel ℚₚ=H⁰, H¹_f=0=H¹_ur (no unramified extensions) | Exact in both; D_cris^(φ=1)=ℚₚ for every perfect k (W(k)^(σ=1)=ℤₚ) |
| §1.3 (sampled) logarithm under D_cris^(φ=1)=H⁰ | V=ℚₚ, ℚₚ(2), K=Frac W(F̄ₚ) | ℚₚ: source H¹_e=0. ℚₚ(2): σa=p²a forces a=0=H⁰, hypothesis holds; H¹_e≅K. Isomorphism with all of H¹ kept for finite K only | Holds; HK2011 §1.3 p. 8 (line 305), Remark 1.3.3 p. 9 (line 352), LZ2014 §2.4 pp. 4–5 (lines 178–215) |
| §1.7 on the general base | identity extension; finite L/K | L=K: cor, res, Tr identities. Relative trace Tr_(L/K) only; no trace to ℚₚ used; supplier res/cor stated for open subgroups of profinite groups | Holds |
| §4.3 Check, line 663 (C01) | K=completion of ℚₚ^ur | Head §1.0 line 102 admits K; §4.3 says outside §1.3 | Contradiction of commentary: C01 |
| §1.2 Check, line 156 (C02) | K=Frac W(F̄ₚ) | [K:ℚₚ] and [K:ℚₚ]+1 equal as cardinals; valuation class still outside H¹_f | Degenerate, not false: C02 |
| Kato2004 §§9.1–9.3, pp. 186–188 | field hypothesis, definition of exp* | Lines 2732–2733: complete discrete valuation field, characteristic 0, perfect residue field of characteristic p. Lines 2770–2781: exp* as H¹(V)→H¹(B⁰_dR⊗V)≅D⁰_dR(V) by product with log χ | Supports §1.4 as written; printed pages 186–188 confirmed |
| Description: "Suggested.lean has unchanged executable content" | diff of the Lean file | 7 changed lines, all inside the module docstring; 7 declarations, 0 added, removed or restated | Agrees with head |

- Source locators checked against the text: 4 (Kato2004 §§9.1–9.3; HK2011 §1.3 and Remark 1.3.3; LZ2014 §2.4). Of the seeded sample only §1.3 lies in changed or affected text.
- Supplier sections opened on main: PadicPeriodRings §§2, 4.2, 4.3 (general base; §4.3 leaves sections and connecting maps to the consumer), NoncommutativeAndEquivariantIwasawa §F.6 (finite K only), PhiGammaModulesAndIwasawaCohomology §5.7, SelmerIwasawaCohomology §4.9, ArithmeticGaloisDuality §R02.1.2 and its corestriction descent, PerfectoidTowers §P9.0.
- Library at the pin: `TauCeti.hasSum_log_of_mem_unitFiltration_one` exists (`TauCeti/NumberTheory/LocalField/ExpLog.lean`); Mathlib has `BDeRham` only in `Mathlib/RingTheory/Perfectoid/BDeRham.lean`, with no Galois action or period cohomology, so the docstring's "not statable" for the Bloch–Kato maps stands.
- Record: README at the merge base compared with the head for Layer 1 item by item; no layer or item removed, §1.0 is a new id, §1.2 keeps id and subject under a changed heading and no roadmap on main or open links to the old anchor.
- Automatic checks at this head: all pass except the TeX-syntax scan (one hit, N01). Elaboration of `TauCetiRoadmap/PadicHodgeRegulators/Suggested.lean` exits 0 with `sorry` at lines 48, 86, 107 as the only warnings; one `import Mathlib`, no `set_option`. Signatures: 7 declarations, none lost a binder; no declaration changed, so the one-tactic probes of the earlier reviews stand.
- Dependency check: `depcheck: 42 roadmaps, 371 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside-folder diff against the merge base: 0 paths.
- Title and description read sentence by sentence against the head: no sentence contradicted, no removed section, declaration or supplier left unstated.

Overlap check: read CohomologyComparisonsPartII, ColemanIntegration, PadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, KatoEulerSystems, PadicFamilies, and NoncommutativeAndEquivariantIwasawa §F.6; nothing shared. The finite-K period boundaries and dual exponential stay §F.6's; the general-base extension is owned nowhere else (PadicPeriodRings §4.3 leaves it to consumers; PadicFamilies §4.0.2 builds only the modular dual exponential over finite K). No conflicting head, dropped id or second copy.

Source independence: changed passages only; 6 passages compared with 3 sources (Kato2004, HK2011, LZ2014), none shared beyond the eight-word field hypothesis the mathematics forces; largest share LLZ2011, 43 of 297 keyed mentions as counted in the earlier review; no layer added, removed or reordered, so the contents were not compared again.

Research link: The Bloch–Kato maps (Bloch–Kato 1990; Kato 2004 on the general base) feed the K₃ regulator comparison of Huber–Kings 2011 and Besser–de Jeu 2003, used by Garoufalidis–Scholze–Wheeler–Zagier 2024, and the Perrin-Riou regulator and Coleman maps of Lei–Loeffler–Zerbes 2011; README summary and sources.

## Not verifiable

- Kato1993 (Lecture Notes in Math. 1553), Chapter II, §1.2, Proposition 1.2.3: paywalled; not read. The statements it is cited for were checked against Kato2004 §§9.1–9.3 and by computation.
- BK1990: cited by locator only, as before.

## Source issues

- none

## For the human reviewers

- none
