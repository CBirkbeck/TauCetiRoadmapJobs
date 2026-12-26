# Review of QDifferenceIsomonodromy (pull request #8219 at 800dd69)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 637 changed lines since `1b3a0e3`. Every added or changed passage was read against the Bridgeland–van der Put preprint it rests on (read in full), the new statements and Checks were recomputed, and the supplier sections and library declarations the change names were opened. One finding: the new §0.6 asserts that Laurent difference modules form an abelian category without the hypothesis on `q` that the statement needs, in a layer whose sections state their own hypotheses on `q`; one clause repairs it. Everything else in the change is sound as stated. There are five small corrections (two of them on untouched text, for a separate pull request) and no format note; one fact about the new source is left for the human reviewers.

## R01 (P2) — §0.6 states that finite projective Laurent difference modules form an abelian category with no hypothesis on `q`, and the statement fails when `q` is a root of unity

The second paragraph of §0.6 (line 266) reads "Over `R`, prove the finite projective category of §0.2a is abelian", and §0.2a is stated for any `q ∈ Bˣ`. The Conventions say that `0 < |q| < 1` is fixed "for the complex analytic classification and comparison" and that "Algebraic targets state their own hypotheses, including infinite multiplicative order where used"; the neighbouring §§0.4 and 0.5 do so ("For `q ≠ 0`", "for infinite-order `q`"). §0.6 states none, so by the roadmap's own convention the target is read for every `q ∈ ℂˣ`, where it is false.

Take `q = 1`, `N = R` with `Φ = id`. Multiplication by `z − 1` is horizontal, and its cokernel `R/(z − 1) ≅ ℂ` is torsion, not projective; the support `{1}` is finite and shift-invariant but not empty. The same happens for any root of unity `q` with `z^n − 1`, `q^n = 1`. This is the phenomenon the Layer 0 example already records for `q = 1` over `ℂ[x]`. The route's step "finite shift-invariant support in `ℂˣ`, hence vanishes" is exactly where infinite order enters, and the source proves the lemma under `0 < |q| < 1` (BvP §2, standing hypothesis; Lemma 2.3).

Smallest change: open the paragraph with the hypothesis, for instance "Let `q ∈ ℂˣ` have infinite multiplicative order. Over `R`, prove …". The first paragraph of §0.6 (`M₀ ∩ M_∞ = ℂ(z)`, `O₀ ∩ O_∞ = R`) needs no hypothesis on `q` beyond `q ≠ 0` for the shift.

## C01 — `sylvester_existsUnique` in `Suggested.lean` is now a corollary of the declaration §7.1 names

§7.1 gains the line `*In Tau Ceti:* Matrix.bijective_sylvesterMap_iff` (line 1521), while `Suggested.lean` still states `sylvester_existsUnique` with `sorry` (line 65). At the pin the library lemma gives bijectivity of `X ↦ A * X − X * B` over an algebraically closed field exactly when the spectra are disjoint; a scratch copy proves the suggested statement from it in four lines (`Matrix.mem_spectrum_iff_isRoot_charpoly` twice, `Set.disjoint_left`, `Function.Bijective.existsUnique`, `simpa`). The README item stays as it is; only the restatement with `sorry` no longer asks an implementer for anything. Would you drop it from the Lean file, or replace it by the two-factor refactorization of §7.1, which the library lemma does not give?

## C02 — The module docstring of `Suggested.lean` does not say that the two Riemann–Hilbert equivalences are not statable

The Summary now has two headline equivalences (§5.7 for `ℂ[z,z⁻¹]`, §5.4 for `ℂ(z)`). Neither is statable at the pins with simple definitions: both need holomorphic bundles on `ℂˣ/q^ℤ` with semistability and degree, and the rational one also the generic fibre over `ℳ(E_q)`. The docstring (lines 9–15) names no headline and no missing carrier. One sentence per headline, naming what it lacks, would let a reader see what the file is and is not testing.

## C03 — The description does not say that statements moved between sections

The description says "All existing section IDs are retained", which is true, but four statements now live under another id: the integral-slope comparison with filtered bundles and its citation of S09 went from §4.7 to §5.8; the torsor comparison and reconstruction from §5.3 to §5.8; the comparison with forgetting a formal marking from §5.6 to §5.8; decorated transport from §6.1 to §6.8. It also adds §0.6, which the list of sections omits, and Layer 5 has a new title. A reader who tracks work against §§4.7, 5.3, 5.6 and 6.1 needs one sentence saying so, for example: "§0.6 is new; the Stokes comparison of §§4.7, 5.3 and 5.6 is now §5.8 and the decorated transport of §6.1 is now §6.8."

## C04 — Untouched text: the `Needs` line of §1.1 names another roadmap's layer without the roadmap's name

In §1.1 (lines 301–302) the clause "AlgebraicCurves §§1.1–1.2 and Layer 12" is as on `main` (the change only replaced "Layer 0" at the start of the line). A bare "Layer 12" on a `Needs` line is read as this roadmap's own layer, which does not exist, so the section-level edge to AlgebraicCurves Layer 12 is lost. Write "AlgebraicCurves §§1.1–1.2 and AlgebraicCurves Layer 12".

## C05 — Untouched text: the link for Atiyah's paper is still to a copy on another mathematician's page

The link definition `[A57]` (line 1807) points to a PDF on a personal page that is not the author's. Link the publisher's record, `https://doi.org/10.1112/plms/s3-7.1.414`, and keep the lemma numbers.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.6 `M₀ ∩ M_∞ = ℂ(z)`, `O₀ ∩ O_∞ = R`; Check | `z⁻¹`; `z − a`, `a ≠ 0`; `exp(z)` | `z, z⁻¹ ∈ O₀`: unit; `1/(z − a)` has a pole in `ℂˣ`: not a unit of either; `exp(z) ∈ O₀ ∖ O_∞` | holds; BvP §§2.1, 5.1 | none |
| §0.6 Laurent category abelian | `q = 1`, `Φ = id`, map `z − 1`; `|q| < 1` | cokernel `ℂ`, support `{1}` invariant, nonempty; for `|q| < 1` a finite invariant set is empty | false without hypothesis on `q` | R01 |
| §3.5 global dimension ≤ 1 (sample) | class `α∘β`, `α ∈ Ext¹(U,M)`, `β ∈ Ext¹(N,U)` | `Ext²_D(N,M) = 0` from the two-term resolution gives `Ext¹(V,M) ↠ Ext¹(U,M)`; lift has finite-dimensional middle term; `α′∘i∘β = 0` | holds; BvP Lemma 2.6 | none |
| §3.9 purity structure, strictness, `A⁺` abelian | `A` = vector spaces, `A₀` all, others `0`; two-step flags | `A⁺ = A`; map of one-jump objects of slopes `ν > μ` is `0` by the Hom axiom, `ν < μ` is `0` by the flag | holds; BvP Def. 3.1, Lemmas 3.2–3.3 | none |
| §3.10 Hom and Ext¹ of one-jump objects | `μ > ν`, `μ = ν`, `μ < ν`; `S = 0` | flag forced as `0 ⊂ T ⊂ E` for `μ > ν`; `E ∈ A_μ` for `μ = ν`; step at `μ` splits for `μ < ν` | holds, both directions; BvP Lemma 3.4 with `S₁ = S`, `S₂ = T` | none |
| §3.11 equivalence criterion (sample) | five-lemma on `Hom, Hom, Hom, Ext¹, Ext¹, Ext¹, Ext²` | `Ext¹` iso needs `Ext²_C = 0` in the row above (`0 → Ext²_D` injective); essential surjectivity by length in `D` | holds; BvP Lemma 3.6, Thm 3.5 (iii) is `μ₁ > μ₂` as stated | none |
| §5.0 extension of maps and germs (sample) | `H(qz)A = BH`; `|q| < 1` | `H(z) = B(z)⁻¹H(qz)A(z)` enlarges the disc by `|q|⁻¹`; at `∞` `H(qz) = B H A⁻¹` shrinks toward `0`; agrees with BvP (4) after `A_BvP = A⁻¹` | holds; BvP Lemma 2.7 | none |
| §5.1 Check, `Ext¹(L₀,L_k)` | `k = 1, 2`; functional `λ` on the cokernel | `z^n ≡ q^n z^(n+k)`; `λ` free on `z⁰,…,z^(k−1)`, so dimension `k`; local `Γ¹` at `0` is `0` for slope `k > 0` (§3.5) | holds; consistent with §3.5; BvP Example 4.8 | none |
| §5.1 Ext comparison for `ν > μ` | `L_(−k)` over `R` and `K₀` | cokernel of `z^n ↦ q^n z^(n−k) − z^n` has dimension `k`; §3.5 gives `r r′(ν − μ) = k` | equal dimensions | none |
| §5.2 factorization, both forms (sample) | `P = z^k`; ambiguity; annulus | `F₀ = z^k`, `F_∞ = 1`; `F_∞F′_∞⁻¹ = F₀F′₀⁻¹ ∈ GLₙ(M₀ ∩ M_∞)` resp. `GLₙ(R)`; poles of `P^(±1)` closed discrete, so a pole-free annulus exists; degree `k` line trivial only for `k = 0` | holds; BvP Lemma 5.3, proof of Thm 4.10 | none |
| §5.3 purity on `Coh(E_q)`, finite length, hypothesis (iii) | equal-slope map; proper filtered subobject | image has slope `μ`, cokernel torsion-free; subobject with bundle cokernel has smaller rank | holds; BvP Lemma 4.4, Prop. 4.6, Thm 4.9 | none |
| §5.4 pullback description and reconstruction | `P = F_∞⁻¹F₀`, `(σ_q P)B₀ = B_∞P` | `(σ_qF₀)B₀F₀⁻¹ = (σ_qF_∞)B_∞F_∞⁻¹`; BvP (28) is the same relation with inverse matrices | holds; BvP Lemmas 5.1–5.2, Thms 5.4–5.5 | none |
| §5.7 two equivalences, `B` and `Δ`; Check | zero module; `(𝒪,𝒪,θ)` with `θ = Θ(3z)Θ(5z)/(Θ(z)Θ(15z))`, `q = 1/2`; theta section `𝒪 ⇢ L` | `θ` is `σ_q`-invariant (`(3z)⁻¹(5z)⁻¹ = z⁻¹(15z)⁻¹`), nonconstant; an isomorphism of triples would give `θ = b/a`; degrees `0 ≠ 1` | holds; BvP Thms 4.10–4.11, (33)–(34), Thm 5.5 | none |
| §5.9 rank-two example (sample) | recurrence; `w = 1/z` | `aB₁ = 1`, `aBₙ = Σ q^k B_k B_l`; `|Bₙ| ≤ γ_(n−1)|a|^(1−2n) ≤ 4^(n−1)|a|^(1−2n)`; `Φ⁻²z = q⁻²zΦ⁻²` gives `Φ⁻² + aq²wΦ⁻¹ + q²w`; points `(0,1),(1,1),(2,0)`, slope `1/2` | holds; BvP §6.2 | none |
| §5.8, §6.8, §§4.7, 5.6, 6.1 (moved statements) | each sentence of the merge base | all present at the head under §5.8 or §6.8 with their citations | nothing lost | C03 |
| §7.1 with `Matrix.bijective_sylvesterMap_iff` | scratch proof at the pin | suggested statement follows in four lines | holds | C01 |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PhiGammaModulesAndIwasawaCohomology §0.1 | yes | yes | unchanged citation |
| 0.6 | ComplexKahlerGeometry §§3.1–3.3 | yes | yes | germs and the one-variable meromorphic germ field |
| 1.1 | AlgebraicVectorBundles §§1.1–1.2 and 3.1–3.2 | yes | yes | unchanged citation |
| 1.1 | AlgebraicCurves §§1.1–1.2 and Layer 12 | yes | yes | form of the citation: C04 |
| 3.5 | PhiGammaModulesAndIwasawaCohomology §0.2 | yes | yes | unchanged citation |
| 4.7 | SchemeAndStackFoundations §§1.18 and 1.21 | yes | yes | §1.18: stacks in groupoids, stackification, 2-fibre products; §1.21: `actionQuotient G X = [X/G]`, objects as `G`-torsors with equivariant maps |
| 5.0 | ComplexManifolds §§4.3 and 7.2 | yes | yes | descent of sections and bundle maps; cocycle gluing |
| 5.0 | ComplexKahlerGeometry §§2.3, 2.5 and 4.1 | yes | yes | planar `∂̄` solver and Dolbeault give `H¹(ℂ,𝒪) = 0` |
| 5.0 | ComplexComparisonPartII §§C0.1 and C0.3 | yes | yes | coherent modules; bundles as locally free modules |
| 5.2 | ComplexManifolds Milestones 5 and 7 | yes | yes | gluing, bundles |
| 5.2 | ComplexComparisonPartII §§C1.9 and C2.2 | yes | yes | projective GAGA |
| 5.2 | AlgebraicVectorBundles §§1.1–1.2 | yes | yes | pullback to `𝔾_m` |
| 5.3 | ComplexComparisonPartII §§C0.1 and C0.3 | yes | yes | |
| 5.3 | ComplexKahlerGeometry §§4.1, 5.10 and 7.6–7.8 | yes | yes | Serre duality, degree, elliptic curve |
| 5.3 | TopologicalSheafCohomology §§1.1–1.3 | yes | yes | Čech and derived comparison on a compact Hausdorff base |

- Source locators checked against the text: 20 of 20 for BvP (arXiv:2612.33045v1, read in full); the reference entry's convention note (`Λ` is `A`, their matrix of `Φ` is `A⁻¹`) checked against BvP §1 and (4).
- Seeded sample: of the 15 sampled targets, 3.5, 3.11, 5.0, 5.2 and 5.9 lie in changed text and were checked; 0.1 and 0.5 changed only by a library line, checked at the pin; the other eight are untouched.
- Library declarations opened at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`, the commits the README's links use): the seven Tau Ceti names on the new `*In Tau Ceti:*` lines and `EquivariantModuleCat.equivalenceModuleSkewMonoidAlgebra`; Mathlib `Functor.mapExtAddHom`, `HasProjectiveDimensionLE`, `IsArtinianObject`, `IsNoetherianObject`; all exist under the names written.
- Merge base against head: 8 layers, none removed, Layer 5 retitled with the same subject; every item of §§4.7, 5.1–5.4, 5.6 and 6.1 at the merge base is at the head (moved ones in C03).
- Automatic checks: all passed. Dependency check: `depcheck: 157 roadmaps, 816 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Elaboration of `Suggested.lean`: two `sorry` warnings only. No change outside the folder besides the pull request's own fingerprint record.
- Fingerprints: 73 units, 64 editorial, 9 strengthened. Each editorial unit whose own text changed (0.1, 0.3, 0.5, 1.1, 2.4, 3.2, 3.3, 7.1, the references) was read on both sides: a library line, an equivalent `Needs` citation or a link; none requires more. The nine units whose statements changed are recorded as strengthened.
- Downstream use: Laurent correspondence (§5.7), 5 clauses: Laurent modules → §0.2a; bundles on `E_q` → §2.1; ascending filtration → §§3.9, 5.3; endpoint functors → §5.0; fibre square → §§5.2, 0.6. Rational correspondence (§5.4), 4 clauses: `D(M_e) ≃ D(K_e)` → §5.0; generic fibre maps → §5.3; factorization → §5.2; `M₀ ∩ M_∞` → §0.6.
- Filed text: none found.
- `core = true` with topic `math.CA`: right for this roadmap.

Overlap check: read PainleveEquations, PadicDifferentialEquationsAndRigidCohomology, FormalConnectionsOpers; nothing shared (their Riemann–Hilbert and slope statements are for differential connections and for Frobenius modules over Robba rings; no roadmap, open or on main, states purity structures, the two-filtration correspondence or the factorization of §5.2). The other open pull request that touches this folder merges cleanly with this one.

Source independence: 9 passages compared with 1 source (changed passages only), none shared; largest share BvP, 20 of 90 locators; contents not compared, since the change adds no layer (the new sections spread BvP §§2–6 over Layers 0, 3 and 5; §§3.9–3.11 follow BvP §§3.1–3.3 in the order their dependencies force).

Research link: §§5.0–5.7 state the two Riemann–Hilbert correspondences of Bridgeland–van der Put (2026 preprint), attributed there to Kontsevich–Soibelman, built on van der Put–Reversat (2007) and Sauloy (2004); the rest as before: Ramis–Sauloy–Zhang (2013), Borodin (2004). Rests on the README's sources and the preprint as read.

Scope: mainstream mathematics — additions are the statements of Bridgeland–van der Put, arXiv:2612.33045v1 (preprint, read); their notions are in van der Put–Reversat, Ann. Fac. Sci. Toulouse 16 (2007) and Sauloy, Ann. Inst. Fourier 54 (2004), venues from the preprint's reference list; no author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- The locators kept from `main` in the changed sections (VPR07 §2, §4, Lemma 4.2, Theorems 2.3, 2.5 and 4.3, Observations 4.5; S00 §§2.2–2.3; S03 Proposition 3.1.1.3; S09 Theorem 2.4 and Lemma 2.5; RSZ13 Theorem 4.4.1; M19 §§1.5.1 and 10.1.3) were not reopened this round; BvP cites the same results of VPR07 and M19 at the same numbers.
- A57 (Atiyah 1957): untouched, paywalled at the publisher, not read.

## Source issues

- none

## For the human reviewers

- Licence: the source of every new statement, BvP, is an arXiv preprint dated 20 December 2026 (version 1), not yet published; the README cites it by version (`TauCetiRoadmap/QDifferenceIsomonodromy/README.md`, References).
