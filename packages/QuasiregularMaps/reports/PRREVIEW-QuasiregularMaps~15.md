# Review of QuasiregularMaps (pull request #7223 at 1f19518)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `f50dae0`. The one added bullet of Scope and ownership assigns six planar topics to PlanarQuasiconformalMaps. I read each against that roadmap at this head (Layer 1, §2.1, §4.1, §4.2, Layer 6) and against this README's §2.10 and Part II list: each attribution is true, and the bullet contradicts nothing here or in TeichmullerGeometry §7.4, so there is no finding. Accepted, with four small corrections and no format notes, none blocking. One is in the text the change affects: Downstream consumers does not name PlanarQuasiconformalMaps, though it consumes six sections. The other three concern untouched text: six stale supplier-gap paragraphs, four `Suggested.lean` theorems that the pinned Tau Ceti proves, and no `*In Tau Ceti:*` lines. Nothing is left for a human to decide.

## C01 — Downstream consumers does not list PlanarQuasiconformalMaps, which the change makes the owner of the planar theory and which consumes six sections of this roadmap

A reader of Downstream consumers (lines 1578–1613), which "fix where this roadmap stops", learns of Parts II and III and an unnamed later roadmap, but not of the roadmap that now builds on §2.10. PlanarQuasiconformalMaps cites §§2.4, 2.7, 2.9, 2.10, 5.1 and 5.2 under its "From TauCetiRoadmap.QuasiregularMaps" contracts (its README, lines 1087–1093), and its §4.2 is the Stoilow factorization. Yet the last bullet here (lines 1611–1613) still assigns "the dimension-two comparison with Stoïlow factorisation (Prywes2019 §1, p. 2)" to an unnamed later roadmap that consumes Layers 2–4. The TeichmullerGeometry part of this pull request adds such a consumer entry (its README, line 996).

The fix would be a bullet like "PlanarQuasiconformalMaps consumes §§2.4, 2.7, 2.9, 2.10, 5.1 and 5.2". In the last bullet, you could also say that the factorisation used by the dimension-two comparison is PlanarQuasiconformalMaps §4.2. Writing "Stoilow factorization" one way throughout would let a search find both places.

## C02 — Untouched text: six supplier-gap paragraphs remain, though SobolevMapsBetweenManifolds on `main` states the sections they ask for

In Exact supplier contracts, the six "What SobolevMapsBetweenManifolds must provide (gap:…)" paragraphs (lines 1912–1943) say these sections are still to be provided. The same goes for the gap tokens on the *Needs* lines of §§1.2–2.9 and §§4.1–4.4 (for example lines 247, 375, 885). But SobolevMapsBetweenManifolds on `main` has §3.1, §3.3, §4.2–§4.6, §5.1–§5.3, §6.1–§6.3 and §7.1 (its README, lines 445–1067), and the contract paragraph above each gap already names them. The fix is to drop the six paragraphs and the gap tokens, keeping the section citations. Another open pull request that changes this folder, #5316, does exactly this and merges cleanly with this one.

## C03 — Untouched text: `Suggested.lean` restates with `sorry` four theorems that the pinned Tau Ceti proves

As acceptance tests, these ask an implementer for nothing new:

- `ae_hasLineDerivAt_of_hasWeakFDerivOn` (line 181) is `TauCeti.HasWeakFDerivOn.ae_hasLineDerivAt`. On a copy importing `TauCeti.Analysis.Calculus.ACL.OfWeakDeriv`, it closes with the single tactic `exact TauCeti.HasWeakFDerivOn.ae_hasLineDerivAt hDu hu`.
- `isACLpOn_iff_exists_hasWeakFDerivOn` (line 164) is `TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn`.
- `IsQuasiregularOn.det_le_pow_mul_minimalStretch_pow` (line 94) and `IsQuasiregularOn.of_det_le_mul_minimalStretch_pow` (line 110) are the Tau Ceti theorems of those names in `TauCeti/Analysis/Quasiregular/InnerOuter.lean`.

All four are stated over this file's own copies of `IsQuasiregularOn`, `minimalStretch`, `IsACLOn`, `IsACLpOn` and `formalDeriv`, which have the same mathematical content as Tau Ceti's. Only `isQuasiregularOn_iff_isACLpOn` (line 195) has no counterpart at the pin. A separate pull request could state that one theorem on Tau Ceti's carriers and say in the module docstring that the other four are in Tau Ceti.

## C04 — Untouched text: the README's items that the pinned Tau Ceti realises do not name their declarations

No item has an `*In Tau Ceti:*` line, so a reader of the record cannot see which items the library has. At the pin:

- §1.1 is `LinearMap.minimalStretch`.
- §1.2 is `Orientation.outerDistortion` and `Orientation.innerDistortion`.
- §1.5 is `Orientation.orientedJacobian_wirtingerPartsCLM`.
- §2.9 is `TauCeti.IsQuasiregularOn` with its API.
- §2.10 has its `C¹` case: `TauCeti.isQuasiregularOn_of_forall_norm_conjWirtingerDeriv_le` gives one direction of the first bullet.
- The Euclidean form of §3.2 is the two theorems of C03.
- §5.1–§5.2 are `TauCeti.IsACLOn`, `TauCeti.IsACLpOn` and the two ACL theorems of C03.

Each item would keep its statement and gain such a line.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Added bullet: Stoilow factorization belongs to PQM §4.2 | `g = (z + z̄/2)²`, `φ = z + z̄/2`, `h = w²` | `g_z = 2φ`, `g_z̄ = φ`: `μ_g = 1/2 = μ_φ`; by §2.10 `k = 1/2`, `K = 3` both ways | Pass | None |
| Added bullet: openness, discreteness of planar quasiregular maps (PQM §4.2) | `zᵐ`; constant map | `m` preimages off `0`, open; constant excluded by "constant on no component" | Pass | None |
| Added bullet: composition (PQM §4.2) vs Part II bound | `g = g′ = z + z̄/2` | `g′∘g = (5/4)z + z̄`, `μ = 4/5`, `K = 9 = 3·3`; Part II `K_O ≤ K_O K_O`: `9 ≤ 9` | Pass | None |
| Added bullet: pullbacks (PQM §4.1) | `g = z²`, `μ = c` | `conj(g′)/g′ = z̄/z`, `g^*μ = c z̄/z`, modulus `|c|` | Pass | None |
| Added bullet: gluing (PQM Layer 6) | `x+iy` above, `x+2iy` below `ℝ` | below `= (3/2)z − (1/2)z̄`, `μ = −1/3`, `K = (4/3)/(2/3) = 2` | Pass | None |
| Added bullet: modulus in the plane (PQM Layer 1) vs Part II | paths through `z₀` leaving `D(z₀,1)` | `∫ρ_ε² = 2π/log(1/ε) → 0`; Part II keeps `ℝⁿ` modulus, Poletsky–Väisälä: disjoint as the bullet says | Pass | None |
| Added bullet: "regularity" (PQM §2.1) vs §2.10 here | `z|z|^{α−1}`, `α = 1/2` | §2.10 needs no regularity: `|μ| = 1/3 ≤ k`, `K = 2 = 1/α` | Pass | None |
| §2.10 (cited by the bullet) | `z + a z̄`, `a = 1/2`; `z̄` | `f_z = 1`, `f_z̄ = 1/2`, `k₀ = 1/2`, `K_O = 3`; `z̄`: `J = −1`, not quasiregular | Pass | None |
| Downstream consumers vs PQM contracts | PQM lines 1087–1093 | PQM cites §§2.4, 2.7, 2.9, 2.10, 5.1, 5.2; list names Parts II, III, unnamed roadmap only | Omission | C01 |
| Contract gaps vs supplier on `main` | gap `sobolev-maps-jacobian` | asks `J(A)`, `J_f`, Hadamard; supplier §6.1–§6.3 at lines 984–1040 state them | Stale | C02 |
| Headline §3.2 (Suggested lines 94, 110) | `diag(3,2,1)` | `q_O = 27/6 = 9/2`, `q_I = 6`; `6 ≤ 81/4`; `27 ≤ 36·6 = 216` | Pass | C03 |
| Headline §3.2 sharpness (overview) | `x ↦ |x|^{−1/2}x`, `ℝ³` | singular values `r^{−1/2}/2`, `r^{−1/2}` twice: `K_O = 2`, `K_I = 4 = 2²` | Pass | None |
| Headline §5.2 (lines 164, 181) | `|x|^{1/2}` on `(−1,1)` | derivative `|x|^{−1/2}/2`: `L^p_loc` iff `p < 2`; `ACL^p` iff `p < 2` | Pass | C03 |
| Headline §5.3 (line 195) | identity; fold | `1 ≤ K·1` both sides; `det = −1` on `{x₁<0}`: both sides fail | Pass | None |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Added bullet: modulus in the plane | PlanarQuasiconformalMaps Layer 1 | yes | yes | §1.1–§1.3, planar only (its Scope says so) |
| Added bullet: regularity | PlanarQuasiconformalMaps §2.1 | yes | yes | ACL, a.e. differentiable, Lusin (N) |
| Added bullet: Stoilow, openness, discreteness, composition | PlanarQuasiconformalMaps §4.2 | yes | yes | `g = h ∘ φ`; the rest is derived from it per its route |
| Added bullet: pullbacks of Beltrami coefficients | PlanarQuasiconformalMaps §4.1 | yes | yes | with functoriality and pushforwards |
| Added bullet: gluing theorems | PlanarQuasiconformalMaps Layer 6 | yes | yes | its overview's "Gluing": §6.1, §6.2 |
| Untouched, affected: TeichmullerGeometry bullet | TeichmullerGeometry §7.4 | yes (line 741) | yes | this pull request's TG line 996 keeps the definition and the measurable Riemann mapping theorem in §7.4 |

- Previous review: of another pull request's head, with no finding. Its C01 concerned *Needs* lines that only that pull request changes; `main`'s lines keep the gap token carrying the null-set clause, so it does not apply here. Its C02 and C03 still hold at the same pins and are C03 and C04 above.
- Text the change affects: Downstream consumers (C01), the Part II bullet of Scope (consistent with the added sentence on `n`-dimensional statements), the TeichmullerGeometry bullet (still true) and §2.10 (needs nothing from PlanarQuasiconformalMaps).
- Library declarations opened at the pin (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): `TauCeti.HasWeakFDerivOn.ae_hasLineDerivAt` and `TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn` (`TauCeti/Analysis/Calculus/ACL/OfWeakDeriv.lean`), `TauCeti.IsACLpOn` (`…/ACL/Basic.lean`), the two theorems of `TauCeti/Analysis/Quasiregular/InnerOuter.lean`, `TauCeti.isQuasiregularOn_of_forall_norm_conjWirtingerDeriv_le` (`…/Quasiregular/Beltrami.lean`), `TauCeti.IsQuasiregularOn` (`…/Quasiregular/Euclidean.lean`), `LinearMap.minimalStretch`, `Orientation.outerDistortion`, `Orientation.innerDistortion`, `Orientation.orientedJacobian_wirtingerPartsCLM`.
- Cross-roadmap citations resolved: 5 attributions to PlanarQuasiconformalMaps at this head; TeichmullerGeometry §7.4 at this head; SobolevMapsBetweenManifolds §3.1–§7.1 on `main` for C02.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The bullet names PlanarQuasiconformalMaps as an owner, not as a supplier.
- Elaboration of `TauCetiRoadmap/QuasiregularMaps/Suggested.lean`: five `declaration uses sorry` warnings (lines 94, 110, 164, 181, 195), nothing else. The file is unchanged since `f50dae0` and has no `variable` line, so every binder is in its signature. The ten elaborated signatures show no dropped binder. In the probe copy, line 181 closed with one `exact`.
- Record: no layer, heading, item or Lean declaration removed, retitled or renumbered against `f50dae0`. Outside the six roadmap folders of this pull request nothing changes.
- Pull request text against the head: "`QuasiregularMaps` names `PlanarQuasiconformalMaps` as the owner of the planar theory beyond its §2.10" and "scope statements only" agree with the diff. No supplier is added or dropped here.

Downstream use: `K`-quasiregular map of a plane domain, as PlanarQuasiconformalMaps uses it (its Conventions, from §§2.9–2.10 here), 4 clauses: continuity → §2.9; weak derivative with `‖Du‖²` locally integrable → §2.9 with `TauCeti.HasWeakFDerivOn`; `f_z`, `f_z̄` → §2.10 formulas (= TeichmullerGeometry §7.4); `|f_z̄| ≤ k|f_z|` ⇔ `K`-quasiregular → §2.10 first bullet.

Overlap check: read SobolevMapsBetweenManifolds, TeichmullerGeometry and GeometricMeasureTheory, plus PlanarQuasiconformalMaps, which the change names. The Sobolev class and Jacobian are owned by SobolevMapsBetweenManifolds and cited here. Planar quasiconformal maps and the measurable Riemann mapping theorem are owned by TeichmullerGeometry §7.4. Planar modulus, Stoilow factorization, Beltrami pullbacks and gluing are owned by PlanarQuasiconformalMaps, as the bullet says; no roadmap on `main` or in another open pull request states them; edge extremal length in TransienceOfInfiniteNetworksAndTrees is a different, discrete object. Nothing is shared with GeometricMeasureTheory. The other open pull requests changing this folder (#5316, #5417) merge cleanly with this one.

Source independence: changed passages only; 1 passage (the added bullet, a list of topic names citing no source) compared with 2 sources (Prywes2019 §1, p. 2 on the Stoïlow factorisation; MartioRickmanVaisala1969 2.20, cited by §2.10), none shared; largest share MartioRickmanVaisala1969, 25 of 74 source mentions in the body; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 2 and 7 state the definition under which Bonk–Heinonen (2001), Prywes (2019) and Heikkilä–Pankka (2025) bound the cohomology of closed quasiregularly elliptic manifolds, answering Gromov's 1981 question. Rests on the README and on Prywes2019 §1 and HeikkilaPankka2025 §1, both read.

Scope: mainstream mathematics — Martio–Rickman–Väisälä, Ann. Acad. Sci. Fenn. Ser. A I 448 (1969), read on its title page; Prywes, Ann. of Math. 189 (2019), and Heikkilä–Pankka, Ann. of Math. 201 (2025), confirmed on the journal's article pages; Rickman, Springer Ergebnisse 26 (1993). The change adds no target or source; no cited author matches the pull request's author.

## Not verifiable

- The seeded sample (§§2.1–2.3, 3.2–3.4, 4.1, 6.2–6.4, 7.2, 7.3, 7.5–7.7) lies in text the change neither touches nor affects; its locators were not re-read in this review.
- Rickman1993, Ahlfors2006 and the other uncertified books: settled as uncertified and cited by locator only; the change cites none of them.

Automatic checks set aside as false positives: no automatic check failed. The search for citations found nowhere gave four leads, all false. It read a source key followed by a section sign (Heikkilä–Pankka 2025, §1) as a roadmap name. It also reported three names (two precomposition-by-submersion lemmas and the integrability of the oriented Jacobian) that SobolevMapsBetweenManifolds declares in its `Suggested.lean`, which that search does not read.

## Source issues

- none

## For the human reviewers

- none
