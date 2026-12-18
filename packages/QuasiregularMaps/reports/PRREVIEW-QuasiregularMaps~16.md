# Review of QuasiregularMaps (pull request #7223 at 1f19518)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `f50dae0`. The head is the one the previous review read, which had no finding to repair. The one added bullet of Scope and ownership assigns six planar topics to PlanarQuasiconformalMaps; I read each against that roadmap at this head (Layer 1, §2.1, §4.1, §4.2, Layer 6), against §2.10 and the Part II bullet here, and against TeichmullerGeometry §7.4: every attribution is true and nothing is contradicted. Accepted, with four small corrections and no format notes, none blocking: one in text the change affects (Downstream consumers does not name PlanarQuasiconformalMaps), three in untouched text. Nothing is left for a human to decide.

## C01 — Downstream consumers does not list PlanarQuasiconformalMaps, which the change makes the owner of the planar theory and which consumes six sections of this roadmap

A reader of Downstream consumers (lines 1578–1613), which "fix where this roadmap stops", learns of Parts II and III and of an unnamed later roadmap, but not of the roadmap that now builds on §2.10. PlanarQuasiconformalMaps cites §§2.4, 2.7, 2.9, 2.10, 5.1 and 5.2 under "From TauCetiRoadmap.QuasiregularMaps" (its README, lines 1087–1093), and its §4.2 is the Stoilow factorization. The last bullet here (lines 1611–1613) still gives "the dimension-two comparison with Stoïlow factorisation (Prywes2019 §1, p. 2)" to an unnamed later roadmap. The TeichmullerGeometry part of this pull request adds such a consumer entry (its README, line 996).

A bullet such as "PlanarQuasiconformalMaps consumes §§2.4, 2.7, 2.9, 2.10, 5.1 and 5.2" would repair it; the last bullet could say that the factorization of the dimension-two comparison is PlanarQuasiconformalMaps §4.2. One spelling of "Stoilow factorization" throughout would let a search find both places.

## C02 — Untouched text: six supplier-gap paragraphs remain in Exact supplier contracts, though SobolevMapsBetweenManifolds on `main` states the sections they ask for

The six paragraphs "What SobolevMapsBetweenManifolds must provide (gap:…)" (README lines 1912–1943) tell a reader these statements are still missing. SobolevMapsBetweenManifolds on `main` has §3.1, §3.3, §4.2–§4.6, §5.1–§5.3, §6.1–§6.3 and §7.1 (its README, headings at lines 445–1067), and the contract paragraph above each gap already cites them. In a separate pull request, drop the six paragraphs and the gap tokens on the *Needs* lines and keep the section citations.

## C03 — Untouched text: `Suggested.lean` restates with `sorry` four theorems that the pinned Tau Ceti proves

As acceptance tests these ask an implementer for nothing:

- `ae_hasLineDerivAt_of_hasWeakFDerivOn` (line 181) is `TauCeti.HasWeakFDerivOn.ae_hasLineDerivAt` (`TauCeti/Analysis/Calculus/ACL/OfWeakDeriv.lean`). On a copy that also imports that module, `exact TauCeti.HasWeakFDerivOn.ae_hasLineDerivAt hDu hu` closes it (elaborated: the warning at that declaration disappears, the other four remain).
- `isACLpOn_iff_exists_hasWeakFDerivOn` (line 164) is `TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn` in the same file.
- `IsQuasiregularOn.det_le_pow_mul_minimalStretch_pow` (line 94) and `IsQuasiregularOn.of_det_le_mul_minimalStretch_pow` (line 110) are the theorems of those names in `TauCeti/Analysis/Quasiregular/InnerOuter.lean`.

The file states them over its own copies of `IsQuasiregularOn`, `minimalStretch`, `IsACLOn`, `IsACLpOn` and `formalDeriv`. Only `isQuasiregularOn_iff_isACLpOn` (line 195) has no counterpart found at the pin. A separate pull request could state that one on Tau Ceti's carriers and name the other four in the module docstring as proved in Tau Ceti.

## C04 — Untouched text: the items that the pinned Tau Ceti realises do not name their declarations

No item has an `*In Tau Ceti:*` line, so the record does not show what the library has. At the pin: §1.1 is `LinearMap.minimalStretch`; §1.2 is `Orientation.outerDistortion` and `Orientation.innerDistortion`; §1.5 has `Orientation.orientedJacobian_wirtingerPartsCLM`; §2.9 is `TauCeti.IsQuasiregularOn`; §2.10 has, for one direction of its first bullet, `TauCeti.isQuasiregularOn_of_forall_norm_conjWirtingerDeriv_le`; the Euclidean form of §3.2 is the two theorems of C03; §5.1–§5.2 are `TauCeti.IsACLOn`, `TauCeti.IsACLpOn` and the two ACL theorems of C03. Each item would keep its statement and gain such a line.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Added bullet: Stoilow factorization is PQM §4.2 | `g = (z + z̄/2)²`, `φ = z + z̄/2`, `h = w²` | `g_z = 2φ`, `g_z̄ = φ`; `μ_g = 1/2 = μ_φ`; §2.10: `k = 1/2`, `K = 3` for both | Pass | None |
| Added bullet: openness, discreteness (PQM §4.2) | `zᵐ`; a constant | `m` preimages off `0`, open; constant excluded by "constant on no component" | Pass | None |
| Added bullet: planar composition vs Part II's | `g = g′ = z + z̄/2` | `g′∘g = (5/4)z + z̄`, `μ = 4/5`, `K = 1.8/0.2 = 9 = 3·3` | Pass | None |
| Added bullet: pullbacks (PQM §4.1) | `g = z²`, `μ = c` | `conj(2z)/(2z) = z̄/z`; `g^*μ = c z̄/z`, modulus `|c|` | Pass | None |
| Added bullet: gluing (PQM Layer 6) | `x+iy` above `ℝ`, `x+2iy` below | below `= (3/2)z − (1/2)z̄`, `μ = −1/3`, `K = (4/3)/(2/3) = 2`; line removable (σ-finite length) | Pass | None |
| Added bullet: planar modulus vs Part II's `ℝⁿ` modulus | PQM Layer 1 `M(Γ) = inf ∫ρ² dA`; PQM Scope | exponent `2`, area measure: planar only; PQM Scope disclaims `ℝⁿ` modulus, Poletsky, Väisälä | Pass | None |
| Added bullet: "beyond §2.10" vs TeichmullerGeometry bullet | MRMT ownership | bullet lists six topics, MRMT not among them; TG §7.4 keeps it (TG line 996, PQM Scope) | Pass | None |
| §2.10 (cited by the bullet; sampled) | `z + z̄/2`; `z̄`; MRV 2.20 | `f_z = 1`, `f_z̄ = 1/2`, `K_O = 3`; `z̄`: `J = 0 − 1 = −1`; source: sense-preserving, qc iff qr homeomorphism, printed p. 14 | Pass | None |
| Downstream consumers vs PQM contracts | PQM lines 1087–1093 | PQM cites six sections; the list names Parts II, III and an unnamed roadmap | Omission | C01 |
| Supplier gaps vs supplier on `main` | `gap:sobolev-maps-jacobian` | asks `J(A)`, `J_f`, Hadamard; supplier has §6.1, §6.2, §6.3 | Stale | C02 |
| Headline §3.2 (Suggested lines 94, 110) | `diag(3,2,1)` | `‖A‖³ = 27`, `det = 6`, `ℓ³ = 1`: `K_O = 9/2`, `K_I = 6 ≤ (9/2)² = 81/4`; `27 ≤ 6²·6 = 216` | Pass | C03 |
| Headline §5.2 (lines 164, 181) | `|x|^{1/2}` on `(−1,1)` | derivative `|x|^{−1/2}/2` in `L^p_loc` iff `p < 2`, both sides | Pass | C03 |
| Headline §5.3 (line 195) | identity; reflection `x₁ ↦ −x₁` | `1 ≤ K·1` both sides; `det = −1`: `1 ≤ −K` false both sides | Pass | None |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Added bullet: modulus in the plane | PlanarQuasiconformalMaps Layer 1 | yes | yes | §§1.1–1.3 |
| Added bullet: regularity | PlanarQuasiconformalMaps §2.1 | yes | yes | ACL, differentiable a.e., null sets |
| Added bullet: Stoilow, openness, discreteness, composition | PlanarQuasiconformalMaps §4.2 | yes | yes | four bullets of §4.2 |
| Added bullet: pullbacks of Beltrami coefficients | PlanarQuasiconformalMaps §4.1 | yes | yes | with functoriality |
| Added bullet: gluing theorems | PlanarQuasiconformalMaps Layer 6 | yes | yes | "removability and gluing": §§6.1–6.3 |
| Untouched, affected: TeichmullerGeometry bullet | TeichmullerGeometry §7.4 | yes (line 741) | yes | still true beside the new bullet |

- Previous review: same head, no finding; its four small corrections stand unchanged (C01–C04), each re-verified here.
- Source locators checked against the text: 1 (MartioRickmanVaisala1969 2.20, extraction line 409, printed page 14 read from the running head at line 390).
- Library declarations opened at the pin (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): `TauCeti.HasWeakFDerivOn.ae_hasLineDerivAt`, `TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn`, the two `IsQuasiregularOn` theorems of `InnerOuter.lean`, `TauCeti.isQuasiregularOn_of_forall_norm_conjWirtingerDeriv_le`, `TauCeti.IsQuasiregularOn`, `LinearMap.minimalStretch`, `Orientation.outerDistortion`, `Orientation.innerDistortion`, `Orientation.orientedJacobian_wirtingerPartsCLM`.
- Cross-roadmap citations resolved: 5 attributions to PlanarQuasiconformalMaps and TeichmullerGeometry §7.4 at this head; SobolevMapsBetweenManifolds sections on `main` for C02.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The bullet names PlanarQuasiconformalMaps as an owner, not a supplier.
- Elaboration of `TauCetiRoadmap/QuasiregularMaps/Suggested.lean`: five `declaration uses sorry` warnings (lines 94, 110, 164, 181, 195), nothing else. The file is unchanged since `f50dae0`, has no `variable` line, and the ten elaborated signatures show no lost binder. One-tactic probe: line 181 closes (C03).
- Record: no layer, heading, item or Lean declaration removed, retitled or renumbered. Outside the six roadmap folders of this pull request nothing changes.
- Pull request text: "`QuasiregularMaps` names `PlanarQuasiconformalMaps` as the owner of the planar theory beyond its §2.10" and "scope statements only" agree with the diff; no supplier added or dropped here.

Downstream use: `K`-quasiregular map of a plane domain, as PlanarQuasiconformalMaps takes it from here, 4 clauses: continuity → §2.9; weak derivative with `‖Du‖²` locally integrable → §2.9 with `TauCeti.HasWeakFDerivOn`; `f_z`, `f_z̄` → §2.10 formulas (those of TeichmullerGeometry §7.4); `|f_z̄| ≤ k|f_z|` iff `K`-quasiregular → §2.10 first bullet.

Overlap check: read SobolevMapsBetweenManifolds, TeichmullerGeometry and DifferentialGeometry, and PlanarQuasiconformalMaps, which the change names. The Sobolev class and Jacobian: SobolevMapsBetweenManifolds, cited here. Weak Wirtinger derivatives, planar quasiconformal maps, measurable Riemann mapping theorem: TeichmullerGeometry §7.4. Planar modulus, regularity, Stoilow factorization, Beltrami pullbacks, gluing: PlanarQuasiconformalMaps, as the bullet says; no roadmap on `main` mentions Stoilow factorization other than this one's consumer bullet. Nothing shared with DifferentialGeometry beyond what is cited. The two other open pull requests changing this folder merge cleanly with this one by the overlap report; their files were not given, so their content was not read.

Source independence: changed passages only; 1 passage (the added bullet, a list of topic names with no source) compared with 2 sources (MartioRickmanVaisala1969 2.20; PlanarQuasiconformalMaps' own Scope wording as a neighbouring text), none shared; largest share MartioRickmanVaisala1969; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 2 and 7 state the definition under which Bonk–Heinonen (2001), Prywes (2019) and Heikkilä–Pankka (2025) bound the cohomology of closed quasiregularly elliptic manifolds, answering Gromov's 1981 question. Rests on the README's Downstream consumers and its sources Prywes2019 and HeikkilaPankka2025.

Scope: mainstream mathematics — Martio–Rickman–Väisälä, Ann. Acad. Sci. Fenn. Ser. A I 448 (1969), read on its title page; Prywes, Ann. of Math. 189 (2019), and Heikkilä–Pankka, Ann. of Math. 201 (2025), confirmed on the journal's article pages; Rickman, Springer Ergebnisse 26 (1993). The change adds no target or source; no cited author matches the pull request's author.

## Not verifiable

- The seeded sample other than §2.10 (§§1.1, 1.3, 1.5, 2.2, 2.4, 2.7, 2.9, 3.4, 4.3, 5.1, 5.2, 7.2, 7.5, 7.7) lies in text the change neither touches nor affects; its locators were not re-read.
- Ahlfors2006, Ch. I (cited by §2.10) and the other uncertified books: settled as uncertified, cited by locator only.
- The content of the two other open pull requests that change this folder: their files were not available to this review.

Automatic checks set aside as false positives: no automatic check failed. The search for citations found nowhere gave four leads, all false: a source key followed by a section sign (Heikkilä–Pankka 2025, §1) read as a roadmap name, and three names of SobolevMapsBetweenManifolds' own `Suggested.lean` (two precomposition-by-submersion lemmas and the integrability of the oriented Jacobian), which that search does not read.

## Source issues

- none

## For the human reviewers

- none
