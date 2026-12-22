# Review of EllipticCurveModularityTotallyReal (pull request #4629 at 7bbc75a)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 10 changed lines since `05dde72`. The five re-pointed citations of AutomorphicGaloisRepresentationsPartII were checked against that roadmap on main: §AG2.0.8 defines `IsAttached` and §AG2.P.4 the weak predicate on the shared carrier, each with hypotheses that cover their use here. One finding remains. In §4.1's *Needs:* paragraph the rewritten citation leaves `AG2.P` without a sign of its own, and the repository's needs reader drops it, so §4.1 records no need of the Hilbert-member identification its route uses. Two small corrections and one format note concern untouched text and do not block; nothing is left for a human to decide.

## Previous findings

- none: the previous report had no finding, small correction or format note.

## R01 (P2) — §4.1's *Needs:* paragraph cites `AG2.P` with no sign after the singular `§AG2.0.8`, and the needs reader drops it, so §4.1 records no need of §AG2.P.5

The section graph is built from the *Needs:* lines. With this edge missing, §4.1 can be scheduled before AutomorphicGaloisRepresentationsPartII §AG2.P.5 ("Independent classical and Hilbert members"). Yet §4.1's route (line 913) uses exactly that section: "which is `ρ_{π_K,ι}` for type `(2,0)` by the AG2.P member identification".

The change rewrote this citation (lines 921–922) as "AutomorphicGaloisRepresentationsPartII §AG2.0.8 `IsAttached` and AG2.P". The content repository's citation reader (`read_citations` in `.github/scripts/gen_umbrella.py` at this head) reads the paragraph as PotentialAutomorphyInfrastructure §2.3, AutomorphicGaloisRepresentationsPartII §AG2.0.8, AutomorphicGaloisRepresentations §3.10 and GL2AutomorphicRepresentationsAndTransfer R16.6.3–R16.6.4, and returns nothing for `AG2.P`. Run on the README at the merge base, it dropped the same id after `AG2.0`. No other need of §4.1 reaches §AG2.P.5: §1.4 cites §AG2.P.4, which needs only §§AG2.P.1–AG2.P.2. By contrast, the reader does pick up "AG2.0 and AG2.P" in Layer 4's Dependencies (line 1128).

The smallest repair is to write "AutomorphicGaloisRepresentationsPartII §AG2.0.8 `IsAttached` and AutomorphicGaloisRepresentationsPartII §AG2.P.5". If the layer is meant, as the description says, write "AutomorphicGaloisRepresentationsPartII Layer AG2.P" instead. Either way, update the description's sentence on §4.1's *Needs:* paragraph to match.

## C01 — Untouched text: `Suggested.lean`, `realCyclotomic_isCMField`, and README §1.1: the pinned Tau Ceti proves this headline, so the sorry'd restatement asks an implementer for nothing

Both halves follow from Tau Ceti declarations: after `NeZero n` from `hn`, the proof is `⟨IsCyclotomicExtension.isCMField k M hn, hζ.toSubfield_adjoin_add_inv_eq_maximalRealSubfield⟩`, both in `TauCeti/NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.lean`. A copy of the file with that proof elaborated with no error at the pins. Two passages are therefore out of date: §1.1's sentence "the relative statement over an arbitrary totally real base is proved here", and the docstring's listing of this theorem under "Stated here".

By the record rules, §1.1 keeps its statement. A line `*In Tau Ceti:*` would name these two declarations, together with those realising the other items: `IsPrimitiveRoot.adjoin_add_inv_eq`, `IsPrimitiveRoot.finrank_adjoin_add_inv_eq_two`, `IsPrimitiveRoot.addInvCharacter_apply_eq_neg_one_of_isConj` and `IsPrimitiveRoot.adjoin_adjoin_add_inv_eq_top`. The theorem would then leave `Suggested.lean`, and its docstring would name the Tau Ceti theorems instead. This belongs in a separate pull request.

## C02 — Untouched text: three supplier gaps inherited from main remain, in the supplier contracts (lines 1380, 1468 and 1507) and in §§2.2, 2.4 and 4.3

The three gaps are `gap:totally-real-weight-two-lifting` (GL2ModularityLifting), `gap:totally-real-solvable-residual-cohomological-weight` (GL2AutomorphicRepresentationsAndTransfer) and `gap:cm-elliptic-endomorphism-field` (ComplexMultiplicationAndExplicitReciprocity). Each would be stated in its supplier as a new section at the end of the layer whose subject it is, and cited from here; one special to this roadmap would be stated here instead. Not blocking; for a separate pull request.

## N01 — Untouched text: README, 42 source locators end with line numbers of a text extraction

Examples are "LeHung26 lines 270–271" in §4.1 and "FLHS15 line 404" in §2.4. The References paragraph also says line references use the line-numbered extractions. A reader holding the paper cannot use these numbers. The theorem and page numbers beside each one suffice, so the line numbers can be dropped.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions **Modular**: for semisimple r, modular ⇔ `IsAttached` of §AG2.0.8 | 11a1 at 3; `V_ℓ(E)` as wrong model; trivial vs unipotent rank two on ℤ | `P₃(π₃;X)=∏(X−√3α_j)`, `α₁+α₂=−1/√3`, `α₁α₂=1` gives `X²+X+3` = H¹(E); `V_ℓ`: `X²+X/3+1/3`; both unipotent cases `(X−1)²` | holds; "semisimple" needed, present | none |
| §1.4: W_θ satisfies the weak predicate of §AG2.P.4 | Hodge sign; constant term; restriction to M at 5 | ε label −1 on both sides, det label `0+1=1`; `det(Frob_geom)=q_v`; `(1±2i)²=−3±4i`, `X²+6X+25`, `#E(𝔽₂₅)=26+6=32` | holds | none |
| Layer 1 Dependencies: §5.0d carrier and §AG2.P.4 predicate | K=ℚ, p=101 | §AG2.P.4 takes any number field, rank ≥1; `[L:ℚ]=φ(303)/2=100`, rank 2 | covered | none |
| §4.1 *Needs:* as the tools read it | reader on head and merge base | read: PAI §2.3, AG2.0.8 (AG2.0 at base), AutGal §3.10, R16.6.3–4; `AG2.P`: none; route uses §AG2.P.5 | edge lost | R01 |
| §4.1: non-CM E over totally real K is modular | S₃ descent Check; LeHung26 Lemma 5.1 | `disc(x³−4x+1)=256−27=229>0`, prime, not square: S₃, totally real; Lemma 5.1 needs absolute irreducibility, as stated | holds | none |
| §4.4 headline | 11a1/ℚ; `y²=x³−x+1` over ℚ(√5) | `t₃=−1`, `s₃=1`, factor `(1+3^{−s}+3^{1−2s})⁻¹`; `Δ=−16·23=−368`, `j=1728·(−4)/23=−6912/23`, non-integral | holds | none |
| `realCyclotomic_isCMField` (§1.1) | k=ℚ, n=3; k=ℚ(√2), n=8; Tau Ceti probe | `ζ₃+ζ₃⁻¹=−1`, M=ℚ(√−3); `ζ₈+ζ₈⁻¹=√2∈k`, `[ℚ(ζ₈):k]=4/2=2`; probe closes, one `exact` | true, already proved | C01 |
| `three_five_switch` (§2.3) | W=W′=11a1, α=id | `j=−2¹²·31³/11⁵=−122023936/161051`; mod-3 image GL₂(𝔽₃) (non-maximal only at 5): j in the set | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions **Modular** | AutomorphicGaloisRepresentationsPartII §AG2.0.8 | yes | yes: `IsAttached` for regular algebraic cuspidal π, continuous semisimple r | changed |
| 1.4 | EtaleCohomologyFoundations §0.11 | yes | yes: cup product and curve duality | untouched |
| 1.4 | EllipticCurveModularityImaginaryQuadratic §4.1 | yes | yes: `characterSystem θ`, `character_system_properties` | untouched |
| 1.4 | FaltingsFinitenessAndIsogenyTheorems R28.4 | yes (Layer R28.4) | yes: semisimplicity | untouched |
| 1.4 | AbelianSchemesAndArithmeticModuli A4.1, A6.11 | yes | yes: Tate module; its characteristic polynomial | untouched |
| 1.4 | NeronModelsAndSemistableAbelianVarieties §§5.1, 5.3 | yes | yes: Néron–Ogg–Shafarevich; p-adic comparison | untouched |
| 1.4 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes | yes: the shared raw carrier | untouched |
| 1.4 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes: Weak on that carrier, any number field, rank ≥1 | changed |
| 1.4 | ArithmeticGaloisRepresentations §4.1 | yes | yes: complex conjugation and oddness | untouched |
| Layer 1 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes | changed |
| 4.1 | PotentialAutomorphyInfrastructure §2.3 | yes | yes: part (2), soluble descent, irreducible restriction | untouched |
| 4.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.8 | yes | yes | changed |
| 4.1 | AutomorphicGaloisRepresentationsPartII AG2.P | yes (Layer AG2.P, §AG2.P.5 used) | yes, but not read by the tools | R01 |
| 4.1 | AutomorphicGaloisRepresentations §3.10 | yes | yes: twist compatibility | untouched |
| 4.1 | GL2AutomorphicRepresentationsAndTransfer R16.6.3–R16.6.4 | yes | yes: weight conversion | untouched |

Downstream use: the **Modular** predicate as §4.4 uses it, 4 clauses: continuous semisimple r → ArithmeticGaloisRepresentations, as §AG2.0.8 requires; cuspidal π of type (2,0) → AutomorphicGaloisRepresentations Conventions and §3.10; attachment → AutomorphicGaloisRepresentationsPartII §AG2.0.8 `IsAttached`; Hilbert normalisation `X²−t_vX+q_vs_v` → AutomorphicGaloisRepresentationsPartII §AG2.P.5 (not recorded in §4.1's needs: R01).

- Filed text: none found.
- Pull request text: the title and the paragraph on this roadmap read against the head. The five citations, their places and the target sections are as stated; no layer is divided; no heading or Lean declaration of this folder changed. Merge base against head: 4 layers, none removed or retitled, no item removed.
- Source locators checked against the text: 4 (LeHung26 Lemma 3.2 p.6, §3.4 p.7 and Lemma 5.1 p.9; OpenAI26 Proposition 5.1 p.12). The other fourteen sampled targets lie in untouched, unaffected text and were not re-read.
- Library declarations opened at the Tau Ceti pin: the six named in C01, in `NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.lean`, `FieldTheory/IntermediateField/Adjoin/AddInv.lean` and `NumberTheory/NumberField/ComplexConjugation/Cyclotomic.lean`. No Hilbert eigenform with attached Galois representation exists there, so the docstring's "not statable" list stands.
- Cross-roadmap citations resolved against main: 15 (the table above).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 74 roadmaps, 279 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 05dde72c24b2`. Elaboration: two `declaration uses sorry` warnings (lines 58 and 80), nothing else. `#check @` on both declarations matches §§1.1 and 2.3, with no binder lost. The note on the bare `import Mathlib` raises no remark.
- Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularity and EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared by the change. EllipticCurveModularityImaginaryQuadratic owns the covers and character systems imported here, and its Part II leaves totally real fields to this roadmap. #7218 and #7226 change this README without touching the five lines and do not conflict in it. No id cited here is dropped by an open pull request.

Source independence: changed passages only; 4 passages compared with 2 sources (the Conventions entry **Modular**, §1.4's assembly paragraph against OpenAI26 Proposition 5.1, Layer 1's Dependencies, §4.1's route against LeHung26 §3.4 and Lemma 5.1), none shared, since the change only re-points citations. Largest share: LeHung26, 17 of 44 linked locators. Contents were not compared, as no layer was added, removed or reordered.

Research link: §4.4 is Le Hung's theorem (2026, Theorem 1.1) that elliptic curves over totally real fields are modular. It extends Freitas–Le Hung–Siksek (2015, real quadratic fields) and Breuil–Conrad–Diamond–Taylor (2001, ℚ). §4.1 is LeHung26 §3.4 with Lemma 5.1. This rests on the README overview and LeHung26 pp. 2, 7 and 9.

Scope: mainstream mathematics — the change adds no section, target or source (five citations re-pointed); the headline rests on LeHung26 (2026 discussion draft) with refereed FLHS15 (Invent. Math. 201, 2015, per LeHung26's references), Kisin09 (Ann. of Math. 170, 2009, publisher's copy) and BCDT01 (J. Amer. Math. Soc. 14, 2001, per FLHS15's references).

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint changes: no report could be made, because the head conflicts with the branch it merges into, so there is no merge to check.

## Source issues

- none

## For the human reviewers

- none
