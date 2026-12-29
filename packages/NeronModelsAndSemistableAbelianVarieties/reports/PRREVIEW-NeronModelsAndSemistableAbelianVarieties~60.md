# Review of NeronModelsAndSemistableAbelianVarieties (pull request #9835 at 37595dd)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 90 changed lines since `8c4420f`. The change adds §§5.8 and 5.9 at the end of Layer 5 as a supplier addition for NeronModelsAndHeightsPartII, with one sentence each in the Layer 5 Dependencies and the SchemeAndStackFoundations contract and one entry in the downstream consumers. I checked both statements, their routes and Checks, every citation they make and the three added list lines; the earlier finding on the route of 5.9 is repaired, and no finding remains. Accepted; one small correction (the description still does not name the two sections), no format notes, and nothing is left for a human to decide.

## C01 — The description does not name the sections it adds to this roadmap

The description says "Supplier additions: … `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties` … (new sections at the end of a layer, cited from this roadmap; …; nothing else in those folders changes)". A reader of this roadmap cannot tell from that which sections are new, and the folder also gains a consumer entry and two list sentences. Suggested wording: "NeronModelsAndSemistableAbelianVarieties: §§5.8 (torsion of a smooth commutative group over a henselian local ring) and 5.9 (the local Euler polynomial through the identity component) at the end of Layer 5, with their entries in the Layer 5 Dependencies, the SchemeAndStackFoundations contract and the downstream consumers".

## Previous findings

- R01 (the route of 5.9 took the Néron model over `R^sh` from 1.10, which covers étale base change only): repaired. The route now reads "the mapping property (1.1) gives `M(O_L) = A(L)`" for each finite unramified `L/K`, then `M(R^sh) = colim M(O_L) = colim A(L) = A(K^sh)` by SchemeAndStackFoundations §0.9; 1.10 is no longer cited and §0.9 is on the *Needs:* line.
- C01 (5.0a called "the case of an abelian scheme" of 5.8): repaired. The sentence now says that over a henselian discrete valuation ring 5.8 "compares rational torsion only" and derives 5.0a over `R^sh` from properness.
- C02 (a Check true for `𝔾_a` over every ring): repaired. The Check is now `𝔾_m` over `𝔽_3[ε]/(ε²)`, and a negative control over `ℤ_(5)` is added.
- C03 (lists not recording the new edges): repaired. The Layer 5 Dependencies, the SchemeAndStackFoundations contract and the downstream consumers each carry the new sentence or entry.
- C04 (the description does not name the added sections): not repaired; C01 above.

## Verified sound

| Statement | Instances tried | Values, this README | Values, supplier, library or computation | Result |
|---|---|---|---|---|
| 5.8 bijectivity | `𝔾_m`, `R = ℤ_5`, `n = 4`; `n = 1`; `R = k` | bijective | four Teichmüller roots ↔ `𝔽_5^×`; `0 → 0`; identity | holds |
| 5.8 invertibility Check | `𝔾_m/ℤ_2`, `n = 2`; `𝔾_a/ℤ_p`, `n = p` | `{±1} → {1}`; `0` against `𝔽_p` | `−1 ≡ 1` mod 2; `ℤ_p` torsion-free, `p·𝔽_p = 0` | Check true |
| 5.8 non-reduced Check | `𝔾_m` over `𝔽_3[ε]/(ε²)`, `n = 2` | 2-torsion `{±1}` both sides; groups of order 6 and 2 | `(a+bε)² = a² + 2abε`; units `a ≠ 0`: `2·3 = 6` | Check true, tests |
| 5.8 henselian Check | `μ_4` over `ℤ_(5)` | `{±1}` against 4 elements | `μ_4(ℚ) = {±1}`; `𝔽_5^×` cyclic of order 4 | Check true, tests |
| 5.8 first Check | `𝔾_m/ℤ_3`, `n = 2` | `{±1} → {1, 2}` | `−1 ≡ 2` mod 3 | true |
| 5.8 route | `[n]` on `Ω¹_(G/R) ≅ π^*ω_G`; étale `B`, `B → k` | `[n]` étale; unique lift to `B → R` | §3.8 `invariant_differentials`; §4.1 `etale_iff_formallyEtale`, torsor of lifts; §0.14 `comp_bijective` | holds |
| 5.8 against 5.0a | `y² = x³ + 2` over `ℚ_5`, `n = 2` | rational torsion over `R`; geometric over `R^sh` | `2 ↔ 2` over `ℤ_5`; `4 ↔ 4` over `ℤ_5^sh`, `𝒜[2]` constant | consistent |
| 5.9, split multiplicative | `M_k⁰ = 𝔾_m` | `det(1 − qT·q⁻¹) = 1 − T` | 5.6 Check and ArithmeticGaloisRepresentations §6.3 Check: `1 − T` | agrees |
| 5.9, nonsplit, additive | norm-one torus; unipotent | `1 + T`; `1` | geometric Frobenius `−q⁻¹` on `V_ℓ`; `V_ℓ = 0`; 5.6 Check: `1 + T`, `1` | agrees |
| 5.9, good elliptic | `y² = x³ − x` at 5, `a = −2` | `1 − aT + qT² = 1 + 2T + 5T²` | `qα⁻¹ = ᾱ`; 5.0c Check: `1 + 2T + 5T²` | agrees |
| 5.9, twist | `ℚ_ℓ(−1)`, geometric Frobenius | acts by `q`; without it `1 − T/q` | arithmetic Frobenius is `ζ ↦ ζ^q` on `μ_(ℓ^n)`; `V_ℓA^∨ ≅ V_ℓA(−1)` | convention right |
| 5.9, dimension 0 | `A = 0` | determinant on zero space `1` | 5.0c: `1` | agrees |
| 5.9 route, limit step | `R = ℤ_p`, `O_L = W(𝔽_(p^f))` | `M(O_L) = A(L)`, then colimit | `O_L` finite étale over `ℤ_p`, smooth test object of 1.1; `R^sh = ∪ O_L`; §0.9 descends morphisms of finitely presented schemes | holds |
| 5.9 route, inertia invariants | `A[ℓ^n](K^sep)^I` | `= A[ℓ^n](K^sh)` | `I = Gal(K^sep/K^sh)`, `K` henselian; invariants commute with `lim` and `⊗ ℚ` | holds |
| 5.9 route, finite index | `Φ` finite, `ℓ`-part `ℓ^m` | `V_ℓ M_k⁰(k̄) = V_ℓ M_k(k̄)` | `x_n = ℓ^m x_(n+m) ∈ M_k⁰`; 2.2: kernel of `G → π₀` is `G⁰`, `π₀` finite | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.8 | SchemeAndStackFoundations §0.14 | yes, on `main` and at this head | yes: section property `TauCeti.HenselianLocalRing.comp_bijective` (étale `B`, maps to the residue field lift uniquely) | |
| 5.8 | SchemeAndStackFoundations §3.8 | yes | yes: `invariant_differentials`, `Ω¹_(G/S) ≅ f^*e^*Ω¹_(G/S)` for a group scheme over any base | action of `[n]` by `n` argued in the route |
| 5.8 | SchemeAndStackFoundations §4.1 | yes | yes: `etale_iff_formallyEtale` for locally finitely presented `f`; `smooth_lifting_torsor` | |
| 5.8 | Tau Ceti `TauCeti.TateModule` | yes, at the pin | yes: Tate module of an abelian group | `TauCeti/Algebra/Module/Torsion/TateModule.lean` |
| 5.9 | SchemeAndStackFoundations §0.9 | yes | yes: `finite_presentation_limits`, schemes of finite presentation over `lim S_i` and their morphisms descend | applied to `Spec R^sh = lim Spec O_L` |
| 5.9 | ArithmeticGaloisRepresentations §6.3 **Local Euler factors** | yes, on `main` | yes: `H¹_ℓ(A) = V_ℓA^∨`, `det(1 − TΦ_v \| H¹^(I_v))`, `Φ_v` geometric, any nonarchimedean local field | |
| 5.9 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes: polarizations, `φ_L` from an ample `L` | |
| 5.9 | AbelianSchemesAndArithmeticModuli §A2.8 | yes | yes: (1) projective over a Noetherian normal base; `Spec K` qualifies | |
| 5.9 | AbelianSchemesAndArithmeticModuli §A4.1 | yes | yes: `AbelianTate.dualPairing`, `polarizedPairing` | |

- Added list lines read: 3. Layer 5 Dependencies sentence: equals the two *Needs:* lines. SchemeAndStackFoundations contract sentence: names §§0.14, 3.8, 4.1, 0.9 with the declarations those sections carry; true. Consumers entry: NeronModelsAndHeightsPartII §2.2 cites 5.8 and §2.7 cites 5.9, and it cites 1.8, 2.1–2.2, 5.0c and 5.6; true. No statement, instruction, gap wording or hidden text in them.
- Record: 88 insertions, 2 deletions (two list lines grown at their end); no layer or unit removed, retitled or renumbered; 5.8 and 5.9 follow 5.7. Fingerprint record: 21 units, all `editorial`, and each is right: only the Layer 5 Dependencies paragraph changed for them.
- Library declarations opened at the pin: `TauCeti.TateModule` (`TauCeti/Algebra/Module/Torsion/TateModule.lean`). No Tau Ceti or Mathlib statement of 5.8 or 5.9 found; a search of the roadmaps on `main` and at the open heads for the torsion comparison and the identity-component Euler polynomial found only this pull request.
- Cross-roadmap citations resolved: 9 (table above). Internal sections read: 1.1, 2.2, 5.0a, 5.6.
- Automatic checks: all passed at this head. Rerun: `depcheck: 168 roadmaps, 1159 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of the unchanged `Suggested.lean`: `sorry` warnings at lines 68, 83, 112, 124 only. No change outside the pull request's six folders and its fingerprint record.
- Seeded sample: of its targets only 5.8 lies in changed text; it carries no source line and its derivation from the cited sections is checked in the rows above. 2.2 was read for what 5.9 uses.
- Shared folder: the description fixes this folder's order (after the three earlier pull requests, before the two later ones), so the conflicting heads need no remark; none of them adds a Layer 5 unit.
- Filed text: none found.

Overlap check: read AbelianSchemesAndArithmeticModuli, FaltingsFinitenessAndIsogenyTheorems, ArithmeticGaloisRepresentations; nothing shared. ArithmeticGaloisRepresentations §6.3 owns the Euler factor that 5.9 computes and is cited; AbelianSchemesAndArithmeticModuli owns torsion of abelian schemes (A3.2, A4.1), not of smooth non-proper groups.

Source independence: changed passages only; 6 passages (statements, routes and Checks of 5.8 and 5.9) compared with 4 texts (Stacks Groupoid Schemes Lemma 39.9.9, ArithmeticGaloisRepresentations §6.3, AbelianSchemesAndArithmeticModuli §A4.1, SchemeAndStackFoundations §§0.9 and 0.14), none shared; the added sections carry no source locator; no layer added, removed or reordered, so contents not compared.

Research link: Layers 1–5 are the Néron-model and reduction theory of Bosch–Lütkebohmert–Raynaud (1990), SGA 7 IX (1972) and Serre–Tate (1968). §§5.8–5.9 give the inertia invariants and the local Euler factor through the Néron identity fibre at every reduction type, for NeronModelsAndHeightsPartII §2.7 toward the function-field Birch–Swinnerton-Dyer formula. Rests on the README and the consumer's README.

Scope: mainstream mathematics — Bosch–Lütkebohmert–Raynaud, Néron Models (Springer, Ergebnisse 21, 1990); SGA 7 I (Springer LNM 288, 1972); Serre–Tate, Ann. of Math. 88 (1968), which the README cites for 5.0a, the abelian-scheme case that 5.8 generalises. Venues as the README's references give them; not re-read at the publishers. No cited author is the pull request's author.

## Not verifiable

- Serre–Tate 1968, §1: not re-read (Annals of Mathematics, paywalled); used only in the `Scope:` line.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
