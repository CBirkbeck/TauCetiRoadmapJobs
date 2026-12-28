# Review of NeronModelsAndSemistableAbelianVarieties (pull request #9835 at ec8eeec)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 70 changed lines since `8c4420f`. The change adds §§5.8 and 5.9 at the end of Layer 5, as a supplier addition for NeronModelsAndHeightsPartII. I checked both statements, their Checks and routes, and every citation they make. Both statements are true, and every computed Check agrees with 5.0c, 5.3i and 5.6. One finding blocks: the route of 5.9 gets the Néron model over the strict henselisation from 1.10, but 1.10 covers base change only along étale morphisms. There are four small corrections and no format notes, and nothing is left for a human to decide.

## R01 (P2) — The route of 5.9 gets the Néron model over the strict henselisation from 1.10, but 1.10 covers base change only along étale morphisms

An implementer who follows the route finds that 1.10 does not apply. As a result nothing supplies the step `A(K^sh) = M(R^sh)`, on which the identification of `V_ℓ A(K^sep)^I` with `V_ℓ M_k⁰(k̄)` rests. The route of 5.9 (line 3380) says that "the base change of `M` to `R^sh` is the Néron model of `A_(K^sh)` (1.10)". Section 1.10 (line 534) states the base change "for an étale morphism `S' → S` of Dedekind schemes", in the local case for an unramified extension of discrete valuation rings. Its route needs every smooth `S'`-scheme to be smooth over `S`. But `R → R^sh` is not of finite presentation, since its residue extension `k̄/k` is infinite. So `Spec R^sh → Spec R` is not étale, and `Spec R^sh`, which is smooth over itself, is not smooth over `R`. Neither the statement of 1.10 nor its route reaches `R^sh`. The roadmap itself treats such a limit as extra work: in 3.1 (line 975) it extends 1.10 to the henselisation as part of that target, using finite presentation.

The smallest change keeps the route and replaces that sentence with a limit argument. For each finite unramified `L/K`, `Spec O_L → Spec R` is étale, hence smooth, so the mapping property (1.1) gives `M(O_L) = A(L)`. Moreover `R^sh` and `K^sh` are the unions of the `O_L` and the `L`, and `M` and `A` are of finite presentation. Hence `M(R^sh) = colim M(O_L) = colim A(L) = A(K^sh)` (SchemeAndStackFoundations §0.9, `finite_presentation_limits`). Then add SchemeAndStackFoundations §0.9 to the *Needs:* line of 5.9. The citation of 1.10 is no longer needed there.

## C01 — The sentence calling 5.0a "the case of an abelian scheme" of 5.8 skips what properness adds

Section 5.8 says (line 3343) that 5.0a is "the case of an abelian scheme over a henselian discrete valuation ring". But 5.8 over such an `R` compares rational torsion, while 5.0a compares geometric torsion. Take `E : y² = x³ + 2` over `ℚ_5`, which has good reduction since `Δ = −1728`. Then `x³ + 2 ≡ (x − 2)(x² + 2x + 4)` mod `5`, and the quadratic factor is irreducible because its discriminant `3` is not a square mod `5`. So 5.8 over `ℤ_5` matches two 2-torsion points on each side, while 5.0a matches the four geometric ones. 5.0a follows from 5.8 over `R^sh` only once properness makes `A[n]` unramified. Would "5.0a gives the geometric torsion of an abelian scheme, which follows from this over the strict henselisation once properness makes `A[n]` finite étale" say what is meant?

## C02 — The third Check of 5.8 holds for `𝔾_a` over every ring in which `2` is invertible, so it tests neither the henselian nor the non-reduced base

The Check (line 3364), that `𝔾_a` over `𝔽_3[ε]/(ε²)` has zero `2`-torsion on both sides, holds for `𝔾_a` over any ring in which `2` is invertible. Here are two Checks that could fail. First, `𝔾_m` over `𝔽_3[ε]/(ε²)` with `n = 2`: `(a + bε)² = 1` forces `b = 0`, so `μ_2 = {±1}` on both sides. Meanwhile the whole groups have orders `6` and `2`, so reduction is bijective on the 2-torsion but not on the whole group. Second, a negative control for the henselian hypothesis: over `ℤ_(5)`, `μ_4(ℤ_(5)) = {±1}` while `μ_4(𝔽_5)` has four elements.

## C03 — The roadmap's lists do not record the new edges of §§5.8–5.9

The Layer 5 Dependencies paragraph (line 3418) still begins "Layers 1, 3 and 4". It does not name Layer 2, whose 2.1 and 2.2 section 5.9 uses, or SchemeAndStackFoundations §§0.14, 3.8 and 4.1, which 5.8 uses. Under `### From SchemeAndStackFoundations` (line 4786), §§0.12–0.14 and §3.8 are listed but §4.1 is not. `## Downstream consumers` has no entry for NeronModelsAndHeightsPartII, whose §2.2 (e4) and §2.7 use 5.8 and 5.9. One appended sentence in each list would bring them up to date.

## C04 — The description does not name the sections it adds to this roadmap

The description says "Supplier additions: … `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties` … (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". A reviewer of this roadmap cannot tell from that which sections are new. Suggested wording: "NeronModelsAndSemistableAbelianVarieties: §§5.8 (torsion of a smooth commutative group over a henselian local ring) and 5.9 (the local Euler polynomial through the identity component) at the end of Layer 5".

## Previous findings

- The previous AI review of this folder was of another pull request's head (NeronModelsAndHeights, pull request 9780). It had no findings. Its one small correction concerns §1.13, which is on neither this pull request's base nor its head, so it does not apply here.

## Verified sound

| Statement | Instances tried | Values, this README | Values, supplier, library or computation | Result |
|---|---|---|---|---|
| 5.8 bijectivity | `𝔾_m`, `R = ℤ_5`, `n = 4` | `μ_4(ℤ_5) → μ_4(𝔽_5)` bijective | four Teichmüller roots over `ℤ_5`; `𝔽_5^×` cyclic of order 4 | holds |
| 5.8 henselian hypothesis | `𝔾_m`, `R = ℤ_(5)`, `n = 4` | excluded by hypothesis | `μ_4(ℤ_(5)) = {±1}`; `μ_4(𝔽_5)` has 4 elements: not surjective | hypothesis needed and stated |
| 5.8 invertibility of `n` | `𝔾_m/ℤ_2`, `n = 2`; `𝔾_a/ℤ_p`, `n = p` | Check: non-examples | `{±1} → {1}`; `0` against `𝔽_p` | Check true |
| 5.8 degenerate cases | `n = 1`; `R = k` a field; constant `ℤ/m` | bijective | `0 → 0`; identity; `ℤ/m → ℤ/m`, `Spec R` connected | holds |
| 5.8 Tate modules | `𝔾_m`, `R = W(𝔽̄_p)`, then `ℤ_p`; `ℓ ≠ p` | `T_ℓ G(R) ≅ T_ℓ G(k)` | `ℤ_ℓ(1)` both sides; over `ℤ_p` both `0` (finite `ℓ`-torsion) | holds |
| 5.8 first Check | `𝔾_m/ℤ_3`, `n = 2` | `{±1} → {1, 2}` | `−1 ≡ 2` mod `3` | true |
| 5.8 third Check | `𝔾_a/𝔽_3[ε]`, `n = 2` | zero on both sides | same for `𝔾_a` over any ring with `2` a unit; `𝔾_m` there: `μ_2 = {±1}`, groups of order 6, 2 | C02 |
| 5.8 route | `[n]` on `Ω¹_(G/R) ≅ π^*ω_G` | iso, so `[n]` étale | SchemeAndStackFoundations §3.8 `invariant_differentials`, §4.1 `etale_iff_formallyEtale`, torsor of lifts | holds |
| 5.8 against 5.0a | `y² = x³ + 2` over `ℚ_5`, `n = 2` | "5.0a is the case of an abelian scheme" | 5.8 over `ℤ_5`: `2 ↔ 2` points; 5.0a: `4 ↔ 4` geometric | C01 |
| 5.9, split multiplicative | Tate curve, `M_k⁰ = 𝔾_m` | `det(1 − qT·q⁻¹) = 1 − T` | 5.6 Check and ArithmeticGaloisRepresentations §6.3 Check: `1 − T` | agrees |
| 5.9, nonsplit multiplicative | norm-one torus, Frobenius `−1` on cocharacters | `1 + T` | geometric Frobenius on `V_ℓ` is `−q⁻¹`; 5.6 and 5.3i: `1 + T` | agrees |
| 5.9, additive | `M_k⁰` unipotent, `ℓ ≠ p`, `p = 2, 3` included | `V_ℓ = 0`, factor `1` | 5.3i: `1` in residue characteristics 2 and 3 | agrees |
| 5.9, good elliptic | `y² = x³ − x` at `5`, `a = −2` | `1 − aT + qT² = 1 + 2T + 5T²` | 5.0c Check: `L_5 = 1 + 2T + 5T²`; `qα⁻¹ = ᾱ` | agrees |
| 5.9, surface `t = 1`, `a = 1` | `M_k⁰` an extension of elliptic `B` by `𝔾_m` | `(1 − T)(1 − βT)(1 − β̄T)` | 5.6 Check: degree 3, one root of modulus 1, two of modulus `q^(−1/2)` | agrees |
| 5.9, dimension 0 | `A = 0` | determinant on the zero space is `1` | 5.0b and 5.0c Checks: `1` | agrees |
| 5.9, twist convention | `ℚ_ℓ(−1)` under geometric Frobenius | acts by `q`; without it `1 − T/q` | arithmetic Frobenius on `μ_(ℓ^n)` is `ζ ↦ ζ^q`; `H¹ ≅ V_ℓA(−1)` via polarization | convention right |
| 5.9, finite index step | `Φ` finite, `ℓ`-part `ℓ^m` | `V_ℓ M_k⁰(k̄) = V_ℓ M_k(k̄)` | `x_n = ℓ^m x_(n+m)` lies in `M_k⁰`; even `T_ℓ` agree | holds |
| 5.9 route through 1.10 | `R → R^sh` | "base change of `M` to `R^sh` is the Néron model (1.10)" | 1.10 is for étale `S' → S`; `R^sh` has infinite rank over `R`; 3.1 extends 1.10 to henselisation separately | R01 |
| 1.10 (touched by R01) | `R = ℤ_p`, `O_L = W(𝔽_(p^f))` | étale base change preserves Néron models | `O_L` finite étale over `ℤ_p`, so 1.1 gives `M(O_L) = A(L)`; `R^sh = ∪ O_L` | repair route valid |
| Consumer use | NeronModelsAndHeightsPartII §2.2 (e4), §2.7 | 5.8 over a henselian DVR; 5.9 formula | hypotheses of 5.8 and 5.9 cover both uses as written there | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.8 | SchemeAndStackFoundations §0.14 | yes, on `main` | yes: `henselian_local_finite_algebras` with the section property `TauCeti.HenselianLocalRing.comp_bijective` (lift exists and is unique) | |
| 5.8 | SchemeAndStackFoundations §3.8 | yes, on `main` | yes: `invariant_differentials`, `Ω¹_(G/S) ≅ f^*e^*Ω¹_(G/S)` over any base | that `[n]` acts by `n` on `ω_G` is argued in the route |
| 5.8 | SchemeAndStackFoundations §4.1 | yes, on `main` | yes: `etale_iff_formallyEtale` (locally of finite presentation), `smooth_lifting_torsor` | iso on `Ω` gives formal étaleness through the torsor of lifts |
| 5.8 | Tau Ceti `TauCeti.TateModule` | yes, at the pin | yes: `p`-adic Tate module of an abelian group | `TauCeti/Algebra/Module/Torsion/TateModule.lean` |
| 5.9 | ArithmeticGaloisRepresentations §6.3 **Local Euler factors** | yes, on `main` | yes: `H¹_ℓ(A) = V_ℓA^∨`, `det(1 − TΦ_v \| H¹^(I_v))`, `Φ_v` geometric | |
| 5.9 | AbelianSchemesAndArithmeticModuli §A2.5 | yes, on `main` | yes: `Polarization.ofAmple` gives `φ_L` | |
| 5.9 | AbelianSchemesAndArithmeticModuli §A2.8 | yes, on `main` | yes: (1) abelian scheme over a Noetherian normal base is projective; `Spec K` qualifies | |
| 5.9 | AbelianSchemesAndArithmeticModuli §A4.1 | yes, on `main` | yes: `dualPairing`, `polarizedPairing`, as lisse sheaves over `Spec K` | equivariant; §A4.15 of this pull request states the same with the action |

- Downstream use: NeronModelsAndHeightsPartII §2.7 (a) through 5.9, 6 clauses: local field `K` → hypothesis of 5.9; Néron model `N` → 1.2, 1.7; `N⁰` → 2.1; `P_v(A, T)` → ArithmeticGaloisRepresentations §6.3; `V_ℓ A^I ≅ V_ℓ N⁰_k(k̄)` → 5.9 (route step: R01); formula in `qT` → 5.9.
- Library declarations opened at the pin: 3: `TauCeti.TateModule` (`TauCeti/Algebra/Module/Torsion/TateModule.lean`), `TauCeti.HenselianRing.comp_bijective` (`TauCeti/RingTheory/Henselian/Section.lean`), `TauCeti.HenselianLocalRing.comp_bijective` (`TauCeti/RingTheory/Henselian/Etale.lean`). Tau Ceti's elliptic torsion-reduction file is special to elliptic curves and is no match for 5.8.
- Cross-roadmap citations resolved: 8 (table above), all on `main`. Internal citations read: 1.1, 1.10, 2.1, 2.2, 3.1, 5.0a, 5.0c, 5.3i, 5.6.
- Record: against the merge base the folder has 70 insertions and 0 deletions. No layer or item is removed, retitled or renumbered. 5.8 and 5.9 follow 5.7, the last unit of Layer 5. No hidden text, links or HTML comments in the added lines. No fingerprint changes.
- Id collisions: the open heads that change this roadmap (DivisorClassesOnSurfacesOverFiniteFieldsPartII, its Part III, NeronModelsAndHeights, CrystalsAndSyntomicWindowsPartVII, FunctionFieldLeadingTermsPartII) add no Layer 5 unit. The pull request of ten definition sections (6719) has no checkout here.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 161 roadmaps, 1108 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of the unchanged `Suggested.lean`: `sorry` warnings at lines 68, 83, 112 and 124 only. No change outside the pull request's six folders.
- Seeded sample: none of its targets lies in a changed or affected passage. 1.10 was read for what it states, because R01 touches it.
- Filed text: none found.

Overlap check: I read the scope of AbelianSchemesAndArithmeticModuli, FaltingsFinitenessAndIsogenyTheorems and ArithmeticGaloisRepresentations, plus GroupSchemesOverABase §4.10. Nothing is shared with §§5.8–5.9. GroupSchemesOverABase §4.10 states that `[n]` is étale over a field only. AbelianSchemesAndArithmeticModuli treats torsion of abelian schemes (A3.2, A4.1). ArithmeticGaloisRepresentations §6.3 defines the factor that 5.9 computes. FaltingsFinitenessAndIsogenyTheorems uses henselian finite parts of `l`-divisible groups, a different object. This roadmap owns both sections: 5.8 is the smooth, non-proper generality that Néron models need, and 5.9 is stated on the Néron identity fibre of Layer 2.

Source independence: changed passages only. I compared 6 passages (the statements and routes of 5.8 and 5.9, and their two lists of Checks) with 4 texts: Stacks, Groupoid Schemes, Lemma 39.9.9 (0BFH) and its proof (stacks-groupoids lines 882–890); ArithmeticGaloisRepresentations §6.3; AbelianSchemesAndArithmeticModuli §§A4.1 and A4.15; SchemeAndStackFoundations §0.14. No wording is shared. The added sections carry no source locator, and no layer is added, removed or reordered, so contents were not compared.

Research link: Layers 1–5 are the Néron-model and reduction theory of Bosch–Lütkebohmert–Raynaud (1990), SGA 7 IX (1972) and Serre–Tate (1968). The added §§5.8–5.9 give the inertia invariants and the local Euler factor through the Néron identity fibre at every reduction type, for NeronModelsAndHeightsPartII §2.7 toward the function-field Birch–Swinnerton-Dyer formula. This line rests on the README and the consumer's README.

Scope: mainstream mathematics — Bosch–Lütkebohmert–Raynaud, Néron Models (Springer, Ergebnisse 21, 1990); SGA 7 I (Springer LNM 288, 1972); Serre–Tate, Ann. of Math. 88 (1968), which the README cites for 5.0a, the abelian-scheme case that 5.8 generalises. Venues as the README's references give them; not re-read at the publishers. No cited author is the pull request's author.

## Not verifiable

- The locator of 1.10 (Bosch–Lütkebohmert–Raynaud, §1.2, Proposition 2(c), p. 13): the book is not in the sources cache and no legal open copy is known; R01 rests on the README's own text of 1.10 and 3.1, not on the book.
- Serre–Tate 1968, §1: not re-read (Annals of Mathematics, paywalled); used only in the `Scope:` line.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
