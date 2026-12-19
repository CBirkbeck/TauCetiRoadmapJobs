# Review of ClassFieldTheory (pull request #1813 at 4936ba9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 62 changed lines since `50e96f1`. The change adds §7.3 (uniqueness of the local Artin map), one consumer sentence and one `Suggested.lean` theorem; the statement, its proof route, both Checks, the Milne locators, the pinned Tau Ceti declarations it names and the Lean signature were checked and hold, so the folder is accepted. There are three small corrections and one format note, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The first Check of 7.3 shows that the Frobenius condition cannot be dropped, not that "neither condition can be dropped"

In the first Check of 7.3 (`TauCetiRoadmap/ClassFieldTheory/README.md`, line 1195) the geometric Artin map satisfies the norm condition and fails the Frobenius condition, so it shows only that the Frobenius condition is needed. The second Check (the trivial homomorphism) fails both conditions, so nothing in the section exhibits a map that satisfies the Frobenius condition, fails the norm condition and differs from `artinMap`. The conclusion is true, but a reader has no witness for half of it.

A witness: choose a unit `ε` of `𝒪_K` with `artinMap K ε ≠ 1` (one exists: the norm group of a totally ramified quadratic extension has index 2 and contains a uniformizer, so it omits a unit), and put `r(x) = artinMap K (x · ε^{v(x)})`. Then `r` is a homomorphism, `π ↦ πε` permutes the uniformizers, so `r` satisfies the Frobenius condition, and `r(π) = artinMap K π · artinMap K ε ≠ artinMap K π`; by 7.3 itself it fails the norm condition. Either add this as a Check, or end the first Check at "the Frobenius condition cannot be dropped".

## C02 — The route of 7.3 uses only one direction of the norm condition

The norm condition is stated as an equivalence for every `x`, but the argument uses it once, in one direction: a lift of `r(π)` that is trivial on `M` forces `π ∈ N_{M/K}Mˣ` (README line 1188). The converse direction, and the condition at elements other than uniformizers, enter neither the route nor the conclusion. The theorem would therefore hold with the hypothesis "if the restriction of `σ` to `L` is trivial then `x ∈ normGroup K L`", which is easier for the two consumers to verify. Would the author state it so (in the README and in `_hnorm` of `eq_artinMap_of_isArithFrobeniusLift_of_normGroup`), or say in one clause that the equivalence is kept to match the form of Milne's condition (b)? Either is fine.

## C03 — This head and the head of pull request #6714 conflict in the README, and no order is stated

Pull request #6714 (Class field theory and function-field arithmetic: seven definition sections) also changes `TauCetiRoadmap/ClassFieldTheory/README.md`; a trial merge of the two heads reports a content conflict in that file. The description does not say which merges first. The change here is an appended section and three appended lines in the consumers paragraph, so the cheaper order is for this branch to be rebased after #6714 merges; say so in the description.

## N01 — The *Needs:* line of 7.3 omits three pinned declarations its text relies on

The route uses the unramified extension `K_d` of each degree (Tau Ceti `existsUnique_isUnramified_finrank_eq`, in `NumberTheory/LocalField/Unramified/Existence.lean`) and names `normResidue_mk`; neither is on the *Needs:* line. The norm condition for `artinMap K` itself is one pinned theorem, `TauCeti.ClassFieldTheory.mem_normGroup_iff_restrictNormalHom_eq_one_of_mk_eq_artinMap` (`NumberTheory/ClassFieldTheory/Local/ArtinMap.lean`), which could be named in place of the three-step derivation.

## Verified sound

Scope: mainstream mathematics — §7.3 is the uniqueness clause of the local reciprocity law, stated in Milne, *Class Field Theory* v4.03, I Theorem 1.1 and Theorem 1.13 (author's notes, read), and in the roadmap's refereed sources (Neukirch, *Algebraic Number Theory*, Springer 1999; Serre, *Local Fields*, Springer 1979; venues from the manifest, texts not read). No source is the pull request author's.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.3: Frobenius + norm conditions ⇒ `r = artinMap K` | route recomputed: `L` abelian, `[L:K] ∣ d`, `M` = fixed field of `r(π)` in `LK_d` | order of `r(π)` on `LK_d` = lcm(divisor of `[L:K]`, `d`) = `d`; `[LK_d:M] = d`; `M ∩ K_d = K`; `[MK_d:M] = [K_d:K] = d` so `MK_d = LK_d` | holds, both characteristics; existence theorem not used | none |
| 7.3 norm condition, `L = K` | trivial extension | every `σ` restricts to 1; `normGroup K K = ⊤`; both sides true for all `x` | consistent | none |
| 7.3 hypotheses on `artinMap K` (non-vacuity) | `r = artinMap K` | Frobenius: `isArithFrobeniusLift_of_mk_eq_artinMap_uniformizer`; norms: `mem_normGroup_iff_restrictNormalHom_eq_one_of_mk_eq_artinMap` | both hold at the pin | N01 |
| Check 1: `geometricArtinMap` | `r(x) = artinMap(x)⁻¹` (`geometricArtinMap_apply`) | norm: `σ⁻¹|L = 1 ⇔ σ|L = 1` ✓; Frobenius: lift of `Frob⁻¹` on `K^ur`, `Frob` of infinite order, so `Frob⁻¹ ≠ Frob` ✗; `artin(π)² ≠ 1` so `r ≠ artinMap` | true; conclusion covers one condition only | C01 |
| Check 2: trivial homomorphism | `r = 1`, `L` unramified quadratic | lifts of 1 restrict to 1 on `K^ur` ≠ Frobenius; `σ|L = 1` for all `x` but `π ∉ N(Lˣ)`, index 2 | true | none |
| missing witness for norm condition | `r(x) = artinMap(x ε^{v(x)})`, `ε` a non-norm unit | Frobenius ✓ (`πε` uniformizer); `r(π) = artin(π)artin(ε) ≠ artin(π)` | independent of Frobenius condition | C01 |
| direction of norm condition used | route read clause by clause | only "`σ|M = 1 ⇒ π ∈ N(Mˣ)`" used; converse and non-uniformizer `x` unused | hypothesis stronger than needed | C02 |
| `eq_artinMap_of_isArithFrobeniusLift_of_normGroup` vs README | elaborated type read against 7.3 | `K : Type`, `IsNonarchimedeanLocalField K`, `L : IntermediateField K (AlgebraicClosure K)`, finite, Galois, commutative; `restrictNormalHom L σ = 1 ↔ x ∈ normGroup K L` | same generality as README; no binder lost | none |
| convention: arithmetic Frobenius at a uniformizer | `IsUniformizer`: `normalizedValuation K π = ofAdd 1`; `IsArithFrobeniusLift` definition | lift of `artinMap K π` restricts to `maximalUnramifiedFrobenius` (pinned theorem) | consistent with 7.1 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (sentence added) | HigherLocalClassFieldTheoryFesenko §4.7 | yes, at this head, "4.7 Dimension one" | yes: cites ClassFieldTheory §7.3 in text and *Needs:* | consumer, same pull request |
| Downstream consumers (sentence added) | HigherLocalClassFieldTheoryKato §2.4 | yes, at this head, "2.4 Dimension one" | yes: cites ClassFieldTheory §7.3 in text and *Needs:* | consumer, same pull request |
| 7.3 *Needs:* | §7.1 (own), Tau Ceti declarations | yes | yes: kernel identity of 7.1; seven declarations at the pin | no other roadmap cited |

- Source locators checked against the text: 2 (Milne CFT I Theorem 1.1, `milne-cft` line 1172, printed p. 20; I Theorem 1.13, line 1391, printed p. 24: it assumes the existence theorem, as 7.3 says). Of the seeded sample, only 7.3 lies in the change.
- Library declarations opened at the pin: 10 (`artinMap`, `artinMap_restrict`, `mem_normGroup_iff_restrictNormalHom_eq_one_of_mk_eq_artinMap` in `NumberTheory/ClassFieldTheory/Local/ArtinMap.lean`; `isArithFrobeniusLift_of_mk_eq_artinMap_uniformizer` in `Local/Unramified.lean`; `normResidue_mk`, `normResidue_mk_eq_one_iff` in `Local/Reciprocity.lean`; `IsArithFrobeniusLift` in `LocalField/Unramified/Inertia/Basic.lean`; `IsUniformizer` in `LocalField/Uniformizer.lean`; `normGroup` in `RingTheory/Norm/Units.lean`; `geometricArtinMap_apply` in `Local/GeometricArtinMap.lean`).
- Duplication: no declaration of the pinned Tau Ceti concludes `r = artinMap K` for a general `r`; no roadmap on main or open pull request other than this one states the uniqueness. Record: no layer, section or item of the README at the merge base is removed or retitled.
- Overlap check: read FilteredLocalGaloisGroups, FunctionFieldArithmetic (main and #6714) and the roadmap search over all open heads and main for a uniqueness statement of the local Artin map; nothing shared.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 50 roadmaps, 171 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 50e96f19c6b8`.
- Elaboration of `TauCetiRoadmap/ClassFieldTheory/Suggested.lean`: `sorry` warnings only. Padding: the new theorem is not closed by one tactic (decided by reading: no pinned lemma has its conclusion).
- Downstream use: `Ψ_F = artinMap` in dimension one (Fesenko §4.7, Kato §2.4), 4 clauses: homomorphism `Kˣ → G_K^ab` → `Field.absoluteGaloisGroupAbelianization`; Frobenius at uniformizers → `IsUniformizer`, `IsArithFrobeniusLift`; norm kernel → `normGroup`; conclusion → §7.3.
- Pull request text: the paragraph on `ClassFieldTheory` §7.3 agrees with the head.

Source independence: 3 passages compared with 1 source (changed passages only: the statement, the route and the Checks of 7.3 against Milne CFT I Theorems 1.1 and 1.13), none shared; the route differs from Milne's (no existence theorem, no Lubin–Tate fields); arrangement not compared, no layer added, removed or reordered.

Research link: Layer 7's characterization of the local Artin map is what Fesenko's and Kato's higher local class field theories (Fesenko 2001; Kato 1979–1982, as the consuming roadmaps in this pull request cite them) reduce to in dimension one; rests on the README and on Milne CFT I §1.

## Not verifiable

- Neukirch, Serre and Artin–Tate were not read (settled in the manifest as uncertified or waived); 7.3 does not cite them.

## Source issues

- none

## For the human reviewers

- none
