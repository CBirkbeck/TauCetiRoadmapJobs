# Review of EquivariantKhovanovHomology (pull request #3774 at 91199df)

**Verdict:** needs changes

**Summary.** Changes are needed, for three findings. First, `Suggested.lean` states its headlines about nine `sorry`'d definitions: the complex over `A_{h,t}`, both Rasmussen invariants, the coalgebra and four comparison maps. As a result it tests nothing about Layers 2–7. Second, Layer 1 plans again the universal rank-two Frobenius algebra and its Frobenius package, which Foams §§0.8 and 2.11 own on main. Third, §4.2 claims that closed surfaces with `χ ≠ 0` vanish in the graded universal theory, which the genus-three value given in the same sentence refutes. Every other formula, Check and worked example I recomputed is correct. There are five small corrections (two on sources, three on `Suggested.lean` and a supplier listing) and three format notes, and the human reviewers decide whether a second proof of the Milnor conjecture, beside CombinatorialHeegaardFloer's, is wanted.

## R01 (P1) — Nine declarations of `Suggested.lean` are `sorry`'d data, and almost every headline is stated about them

A theorem about a definition whose body is `sorry` constrains nothing. `rasmussenInvariant_unknot`, `rasmussenInvariant_mirror` and `natAbs_sub_rasmussenInvariant_le` are statements about an opaque integer, and Lee's theorem and Reidemeister invariance are statements about an opaque complex. So the file is not an acceptance test of Layers 2–7, and no construction could be checked against it.

The bodies of `basis` (line 87), `coalgebra` (108), `shiftAlgEquiv` (126), `baseChangeCoalgEquiv` (134), `dualNumberCoalgEquiv` (141), `frobeniusKhovanovComplex` (163), `diagramRasmussenInvariant` (208) and `rasmussenInvariant` (234) are `sorry`. `isFrobenius` (122) is a `sorry`'d instance of a `Prop` class, so it is a proof written as an instance. Twenty-one further declarations mention these:
- `basis_zero`, `basis_one`, `counit_eq`, `comul_one`, `comul_gen` and `trace_shiftAlgEquiv`;
- `frobeniusKhovanovHomology` and the three theorems of Layers 2–5;
- both diagram theorems;
- nine of the ten theorems about `rasmussenInvariant`.

Only `frobeniusPoly_monic`, `natDegree_frobeniusPoly`, `gen_sq`, `trace_one`, `trace_gen`, `isPerfPair_trace` and `sliceGenus_torusKnot` are free of them. The module docstring itself says that the comparison with smooth knots needs KhovanovHomology Layer 8, which is not at the pins, yet `rasmussenInvariant` is declared on smooth knots (line 234).

The repair has two parts:
- **Short constructions.** Give these real bodies with their proofs: the basis from `AdjoinRoot.powerBasis'`, as §1.1 already says; the comultiplication from the basis coordinates, as Tau Ceti's `TauCeti.Khovanov.coalgebra` does for the dual numbers; the shift from `AdjoinRoot.liftHom`. Make `isFrobenius` a theorem.
- **The roadmap's own constructions** (the complex and the two invariants). Keep them as README targets with their intended signatures and delete the Lean statements that mention them. Name in the module docstring each headline that is then not statable (Reidemeister invariance, the comparison at `h = t = 0`, Lee's theorem, the Rasmussen theorems) and the carrier it lacks (the cube complex over `A_{h,t}`, the invariant `s^F`). README names of deleted declarations become prose.

## R02 (P2) — Layer 1 plans again the universal rank-two Frobenius algebra and its Frobenius structure, which Foams §§0.8 and 2.11 own

Two owners of one object produce two carriers and two proofs of the same laws, and consumers cannot tell which to use: KhovanovArcAlgebras already cites §§1.1–1.5 here.

Foams §2.11, at `N = 2`, `a = 1`, plans the following:
- the algebra `Λ₂[x]/(x² − e₁x + e₂)` with basis `(1, x)`;
- the trace `ε_σ(x) = σ`, the pairing `[[0,σ],[σ,σe₁]]` of determinant `−σ²`, and the dual basis `(σ⁻¹(x − e₁), σ⁻¹)`;
- the four Frobenius maps with their laws;
- coefficient change `R ⊗_{Λ₂} A` along any map `Λ₂ → R`, and the graded comparisons.

Foams §0.8 plans the trace-to-coalgebra construction with counit, coassociativity and the Frobenius identities, transport along trace-preserving algebra isomorphisms, and scalar extension. Under this README's own dictionary (Conventions 4, `h ↦ e₁`, `t ↦ −e₂`) and `σ = 1`, that is exactly:
- the Gram matrix `[[0,1],[1,h]]`, the dual basis `X − h, 1` and the coalgebra of §1.1 (lines 132–142);
- the base change of §1.2;
- the transport that makes `shiftAlgEquiv` a coalgebra isomorphism in §1.3;
- the gradings of §1.5.

The README cites §0.8 only for a comparison (line 141) and never cites §2.11.

The repair: cite Foams §2.11 (`N = 2`, `a = 1`, `σ = 1`) and §0.8 for the Frobenius structure, its laws, base change and gradings. Make §§1.1–1.2 here the identification of `FrobeniusExt R h t` with Foams' coefficient change of `A_(1,2)` along `e₁ ↦ h`, `e₂ ↦ −t`, compatible with traces and comultiplications. Keep the ids §§1.1–1.5, which KhovanovArcAlgebras cites, and the material Foams does not plan: changes of variable, twists by non-scalar units, the split separable idempotents and the local-relations criterion of §1.7. Alternatively, if the `AdjoinRoot` carrier must carry its own structure, say why under Scope and ownership and state the comparison with Foams' carrier as a target.

## R03 (P2) — §4.2 says closed surfaces with `χ ≠ 0` vanish in the graded universal theory, but the genus-three surface in the same sentence does not

An implementer would be asked to prove a false statement, and the sentence contradicts the Checks of §1.7 and §3.1. The text (lines 553–555) reads: "Closed surfaces with `χ ≠ 0` act by maps of nonzero degree on the empty link's `R` and so vanish in the graded universal theory". But `ℤ[h, t]`, with `deg h = −2` and `deg t = −4`, is nonzero in every even degree `≤ 0`. A closed surface of genus `g` acts by `ε(θ^g)`, of degree `2 − 2g`. For `g = 3` that is `2(h² + 4t) ≠ 0` in degree `−4`, which is what the end of the same sentence and the Check of §3.1 give. Degree alone kills only the surfaces with `χ > 0`, because `ℤ[h, t]` is zero in positive degrees.

The repair is to write: "Closed surfaces with `χ > 0` act by zero in the graded universal theory, `ℤ[h, t]` being zero in positive degrees; a closed surface of genus `g` acts by `±ε(θ^g)`, of degree `2 − 2g`".

## C01 — Several source locators do not match the arXiv texts, the only versions that could be read

- **Rasmussen (arXiv math/0402131v1).**
  - Theorem 1 is `|s(K)| ≤ 2g*(K)`, not the cobordism inequality cited to it in §7.4 (line 807) and in the docstring of `natAbs_sub_rasmussenInvariant_le`. That inequality is the argument of §4: Proposition 4.1 and the proof of Theorem 1.
  - The mirror formula is Proposition 3.9; 3.10 is the duality lemma (§7.3, line 794).
  - There is no Theorem 2.3. Lee's rank theorem is Theorem 2.2 (§5.3, line 633).
- **Lee (arXiv math/0210213v3).**
  - Lee's deformation `(h, t) = (0, 1)` is §4.1; §2 is the ordinary theory (§1.3, line 196).
  - There is no §5. Thinness is proved in §3.4, Theorems 3.12–3.13 (§7.6, line 859).
  - §4 builds `Φ + d` but states no spectral sequence. The spectral sequence is Rasmussen's Theorem 2.1 (§6.2, line 699).
- **Khovanov, *Link homology and Frobenius extensions* (arXiv math/0411447v2).** The paper has no numbered sections. The twisting isomorphism, the universal rank-two system and the reduction to `F₅` are Proposition 3, Propositions 4–5 and formula (5); this affects §§1.1, 1.2, 1.4 and 3.3.
- **Bar-Natan–Morrison.** The coloured-smoothing facts of §5.1 are in their §4 (Lemma 4.1 and the single-crossing computation); their §3 is the general Karoubi envelope.
- **Bar-Natan.** His §9.3 theory is defined over `F₂` only. Over every ring, `(h, t) = (1, 0)` is Khovanov's base change (*Link homology and Frobenius extensions*, Example 3 after Proposition 6).

Cite by these numbers, or say which version the README's numbers refer to.

## C02 — §7.6 states Lee's thinness theorem over every commutative ring but cites Lee, who works over `ℚ`

Lee fixes rational coefficients in §2, and Lemma 3.6 puts `ℚ` in the extreme corners. The statement is still what the README's route proves: the induction uses only the skein sequence and the rank-one extreme corners, and both hold over any `R`. Say that the induction is run over `R`, or cite a source over `ℤ`.

## C03 — The Layer 1 API in `Suggested.lean` asks an implementer for nothing

`frobeniusPoly_monic` and `natDegree_frobeniusPoly` close by `unfold frobeniusPoly; monicity!` and `unfold frobeniusPoly; compute_degree!` at the pins. `gen_sq`, `basis_zero`, `basis_one`, `trace_one`, `trace_gen`, `counit_eq`, `comul_one` and `comul_gen` record the defining values of the definitions above them. None is a headline, and the README already states each. Mark them as sanity checks, or leave them to the README.

## C04 — `trace_one` and `trace_gen` assume `[Nontrivial R]`, which they do not need

Over the zero ring both sides are `0`. At the pins, a case split on `subsingleton_or_nontrivial R` closes the trivial case by `Subsingleton.elim`. Drop the hypothesis here and the words "over every nontrivial ring" in §1.1 (line 130). `natDegree_frobeniusPoly` does need it.

## C05 — Gl2LinkHomologyFunctoriality is listed as a supplier although no target consumes it

The subsection at line 1031 says itself that nothing here uses that roadmap. Listing it ties this pull request to an open roadmap it does not depend on. Keep the pointer in Scope and ownership and in §4.2, and drop the supplier subsection.

## N01 — Pull-request numbers in the README

They appear at lines 558, 901, 929, 945, 949, 952 and 1031. Line 964's remark on a Mathlib pull request is process narrative. Cite roadmaps by name and section, and drop the Mathlib sentence.

## N02 — `Suggested.lean` imports eight `Mathlib.*` submodules

Lines 1–8 import submodules instead of the single line `import Mathlib`.

## N03 — Suggested Check for §7.1

Mackaay–Turner–Vaz's 2012 erratum withdraws their claim that the invariants over `ℚ` and `F_p` agree. A sentence in §7.1 saying that the roadmap makes no claim across characteristics would forestall that reading. The same-field comparison the README uses (their Proposition 3.1) is unaffected.

## Questions for the author

- In §5.3 the canonical colouring gives `α` when `nest(c) + ccw(c)` is odd. Rasmussen §2.4 labels a circle `a` when that parity is even, and in Lee's theory `a = v₋ + v₊` belongs to the root `1`. Is the reversal intended? It exchanges `s_o` and `s_ō` and changes no stated result. I could not settle it because the README never says which root plays Rasmussen's `a`.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| Conv. 2, `Δ` of `A_{h,t}` | dual basis of `1, X` | `X − h, 1`; `(X⊗1)Δ(1) = (1⊗X)Δ(1) = X⊗X + t·1⊗1` | holds |
| 1.1 Check, dual-number `Δ` at `h ≠ 0` | `(X⊗1)Δ₀(1)` vs `(1⊗X)Δ₀(1)` | `hX⊗1` vs `h·1⊗X` terms differ | Check true |
| 1.1 neck cutting, handles | `a = 1`, `a = X` | `1 = 1·1 + 0·X`; `X = 0 + X`; `mΔ(X) = hX + 2t`; `θ² = h² + 4t` | holds |
| 1.2 classification (sample) | `ε(1) = 0`, `ε(x) = u` | Gram `[[0,u],[u,uh]]`, det `−u²`; Khovanov (5), Prop. 5 agree | holds; locator C01 |
| 1.3 change of variable (sample) | `Y = X − a`; `a = h/2`; `c = 2` | `Y² = (h−2a)Y + t+ha−a²`; discriminant `h²+4t` kept; `A_{0,1/4} ≅ A_{0,1}` | holds; Lee §4.1 not §2 |
| 1.4 twist Check | `y = 1 − cX` over `ℤ[c]` | `ε_y(1) = −c`, `Δ_y(1) = 1⊗X+X⊗1+cX⊗X`; Khovanov's (2) identical | holds |
| 1.5 degrees | `Δ(X)` on the circle | `X⊗X`: −2; `t·1⊗1`: −4+2 = −2; with `deg t = −2`: 0 | Check true |
| 1.6 idempotents | Bar-Natan `α=1, β=0`; Lee | `(X−β)² = (α−β)(X−β)`; `Δ(1−X) = −(1−X)⊗(1−X)` | holds |
| 1.7 local relations (sample) | `g = 0..3`; Lee `g = 3` | `0, 2, 0, 2(h²+4t)`; Lee `8`; both copairing sums `ΣXᵢ − 2h` | holds |
| 2.1 circle tensors (sample) | `fiberwiseMul` generality | stated for `[∀ j, CommSemiring (A j)]` at the pin | holds |
| 2.3 positive kink (sample) | kernel of `m` on `A⊗A` | conditions `a + dt = 0`, `b + c + dh = 0`; rank 2; basis as stated | holds; carrier R01 |
| 2.5 ordinary theory (sample) | Lean signature | elaborates; `⊕_j khovanovHomology D hD R i j` | statement fine; R01 |
| 2.6 scalar twist (sample) | split edge `S → T` | `u^{s(T)}u⁻¹ = u^{s(S)}`; exponent `−s`: `u^{−s(S)−2}` | Check true |
| 3.1 / 4.2 genus-three surface | `ℤ[h,t]`, degree −4 | value `2(h²+4t) ≠ 0`; §4.2 claims 0 | R03 |
| 3.4 exact sequences (sample) | cited ids | KhovanovHomology §§5.1, 5.3–5.5, 5.7, 5.10–5.11 exist; `dualCube`, `resolveCrossing` exist | resolves |
| 5.2 Hopf link (sample) | positive Hopf | ranks `4,4,4` → 4 summands, 8 cancelled; degrees `0,0,2,2` | holds; BN–M §4 |
| 5.3 Lee's theorem (Lean) | zero ring; empty code; Hopf | `0 = 0`; `(Empty→Bool)→₀R ≅ R`; `4 = 2²` | statement fine; R01 |
| 5.4 Lee generators (sample) | split, death of `e_α` | `(α−β)e_α⊗e_α`; `(α−β)⁻¹`; Rasmussen Props 2.3, 4.1 match | holds |
| 6.1 filtration (sample) | `m(X⊗X)`, `Δ(1)`, `Δ(X)` | jumps `+2` (h), `+4` (t), else 0 | holds |
| 6.2 trefoil Checks | Lee/ℚ; Bar-Natan/`F₂` | `(2,5)→(3,9)`; `(2,5)→(3,7)`, `(2,7)→(3,9)`; `ℤ/2` at `(3,7)` gives Tor at `(2,7)` | Checks true |
| 6.4 trefoil over `F₂[h]` | `d₂` pairs | `F₂[h]/(h)` at `(3,7)`, `(3,9)`; free at `(0,1)`, `(0,3)` | Check true |
| 7.1 definition (sample) | unknot; `s_max` variant | `s_min = −1`, `s_max = 1`, `s = 0`; variant gives 1 | holds; MTV erratum irrelevant (same field) |
| 7.3 mirror, sum (sample) | Lean elaboration | signatures elaborate; Rasmussen Prop. 3.9 (not 3.10), 3.11 | C01 |
| 7.4 cobordism bound | no cobordism; granny | `⊤`: trivial; `|4 − 0| ≤ 2·2` | holds |
| 7.4 slice bound | trefoil; figure-eight | `2 ≤ 2·1`; `0 ≤ 2` | holds |
| 7.5 positive / Milnor (sample) | trefoil, T(2,5), T(3,4), `n = 0` | `s = 2, 4, 6`; `(p−1)q − p + 1 = (p−1)(q−1)`; unknot `0 − 1 + 1 = 0` | holds |
| 7.5 `sliceGenus_torusKnot` | `(2,3)`, `(3,4)`, `(2,2)` | `1`, `3`; `(2,2)` excluded by `IsCoprime`; `(p−1)(q−1)` even | holds |
| 7.5 chirality | Tau Ceti `torusKnot 2 3` | right-handed (its docstring), `s = +2` | consistent |
| 7.6 alternating (sample) | trefoil; figure-eight | `δ = 3−2+1 = 2`, `j−2i ∈ {1,3}`; `δ = 2−3+1 = 0` | holds; C02 |
| R02 object | Foams §2.11 at `σ = 1`, `h = e₁` | `[[0,1],[1,h]]`, dual basis `(X−h, 1)` = this §1.1 | duplicate |
| `trace_one`, `trace_gen` | zero ring | both sides `0` | C04 |

- Downstream use: Lee's theorem (README summary; SkeinLasagnaModules consumes §5.3), 8 clauses: ring `R` → Mathlib; split roots, `α − β` a unit → Conventions 6; planar code → Tau Ceti `OrientedPDCode`, `PDCode.IsPlanar`; complex → §2.3 (Lean carrier `sorry`'d, R01); homology → Mathlib; orientations → Tau Ceti `OrientedPDCode.Component`; reoriented code and `lk` → KhovanovHomology §5.5; `[s_o]` → §5.3 with KhovanovHomology §§8.2–8.3.
- Downstream use: Rasmussen's cobordism bound (GeometricTopologyPartII consumes §7.4), 7 clauses: field → Mathlib; knots → Tau Ceti `SmoothCircleEmbedding (𝓡 3)` on `S³`; `s^F` → §§3.3, 7.1–7.2 with KhovanovHomology §§4.6, 7.3, 8.6 (Lean `sorry`'d, R01); `cobordismDistance` → Tau Ceti; cobordism to movie → KhovanovHomology §§7.1, 7.5; filtered movie maps → §§4.1, 6.1; generators under movies → §5.4.
- Downstream use: `A_{h,t}` with its coalgebra (KhovanovArcAlgebras consumes §§1.1–1.5), 4 clauses: carrier → `FrobeniusExt` (real body); coalgebra → §1.1 (`sorry`'d, R01) or Foams §§0.8, 2.11 (R02); base change → §1.2 (`sorry`'d); twists → §1.4.
- Source locators checked against the text: Rasmussen 12, Lee 5, Khovanov (*Frobenius extensions*) 4, Bar-Natan–Morrison 2, Bar-Natan 1, Mackaay–Turner–Vaz 2 (with the erratum).
- Library declarations opened at the pins (Tau Ceti): `AdjoinRoot.lastCoeff` and `isSymmetricFrobeniusFunctional_lastCoeff` (Algebra/Algebra/Frobenius/AdjoinRoot.lean:57, :119); `IsFrobeniusFunctional.isPerfPair`, fields only (Frobenius/Basic.lean:184); `Khovanov.coalgebra` (KnotTheory/Khovanov/Frobenius.lean:68); `fiberwiseMul` (RingTheory/PiTensorProduct/FiberwiseMul.lean:59); `PDCode`/`OrientedPDCode` (KnotTheory/PDCode/Basic.lean:259, :271, unknot :1112); `torusKnot` (KnotTheory/TorusKnot.lean:185); `cobordismDistance` (KnotTheory/Cobordism.lean:842); `sliceGenus` (KnotTheory/Slice/Genus.lean:303); `khovanovEulerChar_eq_mul_eval₂_jonesPolynomial` (Khovanov/EulerCharacteristic.lean:164); `supNonTorsionDegree` (Algebra/Module/GradedModule/NonTorsionDegree.lean:82). Mathlib: `Coalgebra.IsFrobenius` is a `Prop`.
- Cross-roadmap citations resolved on main: KhovanovHomology (all cited sections), Foams §§0.8, 1.3, 1.4, 2.11, 2.12, 4.2, SpectralSequencesAndConvergence §§3.4, 5.1, 5.3, GeometricTopology §§4.3, 4.8.3, 4.11, 6.1, 6.3, 6.5, CombinatorialHeegaardFloer §§3.7, 3.10; Gl2LinkHomologyFunctoriality at its open head.
- Overlap check: read KhovanovHomology, Foams, CombinatorialHeegaardFloer, Gl2LinkHomologyFunctoriality, AnnularKhovanovHomology, KhovanovArcAlgebras, SkeinLasagnaModules, SurfacesInFourManifolds, GeometricTopologyPartII. The universal rank-two Frobenius algebra is Foams' (§§0.8, 2.11; R02). The slice-genus Milnor conjecture is CombinatorialHeegaardFloer's (§3.10), with a second proof here by design (left to the human reviewers). Gl2LinkHomologyFunctoriality's own scope defers Lee's theorem, the Rasmussen invariant and `A_{h,t}` to this roadmap. The others consume this roadmap or share nothing.
- Dependency check: `depcheck: 51 roadmaps, 231 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: after `lake build` of the three Tau Ceti modules whose object files were missing, `lake env lean` on `Suggested.lean` exits 0 with `sorry` as the only warning. I compared `#check @` of 41 of the 44 declarations (all but the three abbreviations) with the README: no binder is lost, and only the `[Nontrivial R]` of C04 is superfluous. Padding probe: C03.
- Source independence: 12 passages compared with 6 sources, none shared beyond formulas and standard phrases. The largest share is Rasmussen, 12 of about 30 external locators. Contents compared with Rasmussen §§2–6: independent. Only Layer 7's order (definition, symmetries, cobordisms, positive knots) resembles §§3–5, and its *Needs:* lines force that order (7.3 on 7.2, 7.4 on 7.1–7.3, 7.5 on 7.1–7.4).
- Research link: Layer 7 is Rasmussen's `s` (Rasmussen 2010), built on Lee's deformation (Lee 2005), Bar-Natan–Morrison's Karoubi-envelope proof (2006) and Khovanov's rank-two Frobenius extensions (2006). It gives a combinatorial proof of the Kronheimer–Mrowka theorem (1993), and Piccirillo (2020) uses `s` for the Conway knot (GeometricTopology §6.3). This rests on the README and the sources I read.

## Not verifiable

- The published versions of Rasmussen (Invent. Math. 182, 2010), Lee (Adv. Math. 197, 2005; paywalled) and Khovanov (Fund. Math. 190, 2006): the sources service resolved each only to its arXiv text, so the published numbering the README may use was not checked.
- Turner's paper, Khovanov's *A categorification of the Jones polynomial* §7, Kronheimer–Mrowka and Piccirillo: not opened (outside the sample, no locator at issue).

Automatic checks set aside as false positives: the failed targeted build, which stopped because object files were missing from the shared Tau Ceti package; once the three modules were built, the file elaborated with `sorry` as the only warning.

## Source issues

- **Misprint** in khovanov2006frob at the twisting paragraph before Corollary 2, p. 4: the source says `(1 + cX)(1 − cX) = 0` in `A₂`; it should be `= 1`, since `X² = 0` there; affects nothing.
- **Error** in mtv2007 at Proposition 3.2 and Theorem 4.2: the source claims that the Rasmussen invariants over `ℚ` and over `F_p` agree; the proof of Proposition 3.2 fails and the equality is open; affects nothing; corrected in print at the erratum on p. 1 of arXiv v2 (2012).

## For the human reviewers

- Two roadmaps plan a proof of the slice-genus Milnor conjecture: CombinatorialHeegaardFloer §3.10 on main, through `τ` (GeometricTopology §§4.8.3, 6.5 consume that one), and §7.5 here with `sliceGenus_torusKnot`, through `s`. README Scope and ownership (line 937) calls this deliberate.
- The source with the largest share of locators (Rasmussen) was checked only in its arXiv version; the published Invent. Math. text is paywalled.
