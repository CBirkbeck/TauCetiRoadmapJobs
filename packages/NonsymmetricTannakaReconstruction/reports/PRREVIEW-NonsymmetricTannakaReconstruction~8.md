# Review of NonsymmetricTannakaReconstruction (pull request #3786 at 1894c3d)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs are mathematically sound. §0.1 now provides the `k`-linear and monoidally `k`-linear structure of `FGComoduleCat` for every coalgebra and every bialgebra, and the groupoid statements of the summary and of §2.0 now assume right duals. There are two small corrections (an overlap of the new instances with TemperleyLieb §8.2 in the commutative Hopf case, and a description sentence the head has outgrown) and two format notes, none blocking; one question on Bruguières's flatness statement stays open for the author, and nothing is left for a human to decide.

## C01 — In the commutative Hopf case over a field, the linear instances of §0.1 and those of TemperleyLieb §8.2 are the same instances, and the text gives them to both roadmaps

An implementer reading the two roadmaps would declare `Linear k (FGComoduleCat k H)`, `MonoidalPreadditive` and `MonoidalLinear k` twice for a commutative Hopf algebra `H` over a field. TemperleyLieb §8.2, at the head this roadmap cites, proves the three instances "For a commutative Hopf algebra `H` over a commutative ring `R`"; the Scope entry here (line 1328) says §0.1 "owns, over `k`, `Linear k` for every coalgebra and the two monoidal instances for every bialgebra", which contains that case when `R = k`. Both are built on the same Hom-module structure (`TauCeti.FGComoduleCat.homModule`), so no statement is affected.

One clause settles it, in §0.1 or in the Scope entry: for a commutative Hopf algebra the instances are those of TemperleyLieb §8.2, and §0.1 adds the remaining cases (a coalgebra that is not a commutative Hopf algebra; a bialgebra that is noncommutative or has no antipode). Alternatively, say that §0.1's instances are the general ones and that TemperleyLieb's are their specialisation over a field.

## C02 — The description's summary still restricts Bichon's equivalence to algebraically closed fields

The summary block of the description ends "culminating in Bichon's equivalence between comodules of B(E) and O(SL_q(2)) over algebraically closed fields under the matching trace condition". At this head §7.3 states the theorem "over any field `k`" (lines 1255–1256), with the descent argument for nonvanishing. The text that would be right: "… over any field under the matching trace condition". The description also does not say that §0.1 now owns the linear structure of `FGComoduleCat` beyond the commutative Hopf case, where its second paragraph lists what TemperleyLieb §8.2 owns; a clause there would complete it.

## N01 — Kassel, Majid, Klimyk–Schmüdgen, Bien–Borel and Ulbrich 1989 are still cited by the work alone, and §§5.2 and 6.2 still name no source; Takeuchi (Theorem 11) and Radford (Theorem 3) now have their numbers.

## N02 — §7.1 now builds on "the coend of §2.6" for its generality without exactness, but its *Needs:* line (line 1202) does not list §2.6.

## Questions for the author

- §2.0 asks for `L` projective and faithfully flat over `B ⊗_k B` when `k` is perfect, `C` rigid with `End(𝟙) = k` and `B ≠ 0`, citing Bruguières 1994. Does Bruguières state this for a noncommutative `L` as a `B ⊗_k B`-module under exactly these hypotheses, and with which theorem number? The paper is behind the publisher's paywall and could not be read; the passage is unchanged since the previous review.

## Previous findings

- R01 — repaired: §0.1 adds "for every coalgebra `B` over `k`, the instance `Linear k` on `FGComoduleCat k B`", linear `forget₂` and `corestrict`, and "`MonoidalPreadditive` and `MonoidalLinear k`" for every bialgebra; Scope and the Tau Ceti contract say so. New overlap: C01.
- R02 — repaired: summary: "commutative coend, which, when every object of `C` has a right dual, is the coordinate ring of an affine groupoid"; §2.0 adds the same clause to the representability and equivalence sentences and to the scalar-extension Check.
- C01 — repaired: "Without duals this fails (fourth Check)"; the monoid example is the fourth Check of §7.1.
- C02 — repaired: §7.1 constructs `Coend(ω₁, ω₂)`, its coactions and product for `k`-linear strong monoidal functors, Galois maps bijective with right duals, nonvanishing a separate hypothesis; §7.3 cites that generality.
- N01 — partly repaired: "Takeuchi 1971, Theorem 11", "Radford 1985, Theorem 3"; the other works carry no number (N01 here).
- N02 — repaired: the third Check of §1.0 now ends "the trivial groupoid of `Spec B`."
- N03 — repaired: §§2.6 and 7.3 say Bichon works over an algebraically closed field and why the targets hold over any field.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result |
| --- | --- | --- | --- |
| 0.1 `Linear k` on `FGComoduleCat k B` | scalar multiple of a comodule map; composition | `ρ(a·f(m)) = a·ρ(f(m)) = ((a·f) ⊗ id)ρ(m)`: colinear; `(a·f)∘g = a·(f∘g) = f∘(a·g)` on underlying maps | true for every coalgebra |
| 0.1 `MonoidalLinear k` for a bialgebra | `(a·f) ⊗ g`, `H` noncommutative | underlying map `a·(f ⊗ g)` on both sides; no use of commutativity or antipode | true; overlaps TemperleyLieb §8.2 for commutative Hopf (C01) |
| 0.1 names at the pin | `TauCeti.FGComoduleCat.homModule`; `corestrict` | declared in `Comodule/Finite/Basic` over a commutative semiring; `corestrict (f : C →ₗc[R] D)` takes coalgebra maps | cites correct |
| Summary, groupoid sentence | `Vec_M`, `M = {1, 0}`, `B = k` | `k₀ ⊗ X = k₀ ≠ k₁` for every `X`: `k₀` has no dual, hypothesis fails; `Spec k[M]` = idempotents, not a group | counterexample now excluded |
| 2.0 representability by `L_ab` | `R = k`, `C = Vec_G`, `G` nonabelian finite | duals exist; `L_ab = k[G_ab]`, points = characters of `G`, a group | true as now stated |
| 2.0 scalar-extension Check | `Vec_G`, `B` commutative | `L = k[G] ⊗ B ⊗ B`, `L_ab = k[G_ab] ⊗ B ⊗ B`; constant groupoid `Spec k[G_ab] × Spec B × Spec B` | true with the added clause |
| 2.4 Takeuchi Check | `H(M_m(k)^*)`, `m > 1` | Theorem 11: antipode not bijective for `m > 1` (Tak71 line 166); README `n ≥ 2` | locator and hypothesis match |
| 2.6 universal property over any field | `E = I₂` over `ℚ` | relations `aᵗa = I = aaᵗ` have rational coefficients; the map from the presented algebra is defined by generators | true, no closure needed |
| 7.1 Galois maps without exactness | `ω₁ = ω₂`, `H` with non-bijective antipode | inverses `x ⊗ y ↦ x S(y₁) ⊗ y₂` and `x ⊗ y ↦ x₁ ⊗ S(x₂) y` use `S` only, not `S⁻¹` | true with right duals alone |
| 7.1 fourth Check | `Vec_M` | `1 ⊗ 0` and `0 ⊗ 0` both map to `0 ⊗ 0`: Galois map not injective | true; index now right |
| 7.3 nonvanishing over any field | `k = ℚ`, `E = I₂`, `q = −1` | `q² + 2q + 1 = 0`, `−q − q⁻¹ = 2 = tr`; `B ⊗_k k̄` free over `B`, so `B = 0` iff `B ⊗ k̄ = 0` | true |

The rows for statements this change does not touch stand as in the previous review, of `5fa8bf2`.

- Source locators checked against the text this round: 2 (Takeuchi 1971, Theorem 11; Andruskiewitsch–Schneider's reference to Radford 1985, which gives no theorem number). The seeded sample falls in the changed passages at §§0.1, 2.0, 2.4, 5.4 and 7.3, checked above.
- Library declarations opened at the pin: `TauCeti.FGComoduleCat.homModule` and `homLinearEquiv` (`Algebra/Coalgebra/Comodule/Finite/Basic`), `TauCeti.FGComoduleCat.corestrict` (`Finite/Corestrict`), the `forget₂` additive instance (`Finite/Preadditive`). No `Linear`, `MonoidalPreadditive` or `MonoidalLinear` instance on `FGComoduleCat` exists at the pin.
- Cross-roadmap citations resolved: TemperleyLieb §8.2 at its open head (commutative Hopf algebra for the three linear instances, every bialgebra for the monoidal forgetful functor). The description names that revision and QuantumGroupsAtRootsOfUnity as suppliers that merge first.
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`. The automatic checks all passed. Nothing is changed outside the roadmap folder.
- Elaboration: `Suggested.lean` (unchanged by this change) elaborates with `sorry` as the only warning, 13 theorems and one structure.

Overlap check: read TannakianCategories, TemperleyLieb, QuantumGroupsAtRootsOfUnity, HopfologicalAlgebra. Linear structure of comodule categories: TemperleyLieb §8.2 for commutative Hopf algebras over a commutative ring, this roadmap §0.1 for coalgebras and bialgebras over a field, the commutative Hopf case over a field stated by both (C01). All other shared objects are owned as in the previous review: monoidal forgetful functor and corestriction by TemperleyLieb §8.2; `Tilt_q(sl₂)` by QuantumGroupsAtRootsOfUnity §10.2; the diagonal Yetter–Drinfeld ambient by HopfologicalAlgebra §7.3; reconstruction over a base by this roadmap, consumed by TannakianCategories §2.2.

Source independence: changed passages only; 7 passages compared with 3 sources (Takeuchi, Bichon, Andruskiewitsch–Schneider), none shared; largest share EGNO, 65 of about 139 source mentions; the change adds, removes or reorders no layer, so the contents comparison with EGNO stands: independent. Bruguières 1994 and Deligne 1990 could not be read.

Research link: Layers 1–2 are the reconstruction theorems of Etingof–Gelaki–Nikshych–Ostrik 2015 (§§1.10, 5.4) and, over a base, of Phùng Hồ Hải 2008 after Deligne 1990 and Bruguières 1994; Layer 7 is Ulbrich 1989 and Schauenburg 1996, with Bichon 2003 as its example. Rests on the README and on EGNO, Hai and Bichon, read.

## Not verifiable

- Radford 1985, Theorem 3 (§5.4, newly added number): the paper is cited by locator only; Andruskiewitsch–Schneider refer to it without a theorem number, so the number could not be confirmed against a text.
- Bruguières 1994 (§§1.0, 2.0): the publisher's page refuses access; the flatness statement is unconfirmed (see the question).
- Deligne 1990; Ulbrich 1989; Schauenburg 1996 (read only as restated in Bichon 2003, §3, which the README now says).

## Source issues

- none

## For the human reviewers

- none
