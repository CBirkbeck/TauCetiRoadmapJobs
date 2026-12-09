# Review of ArithmeticGaloisRepresentations (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 226 changed lines since `a0d9a08`. The change adds six units (§§1.15–1.17, 6.7, 7.13, 7.14) with their dependency, downstream and reference lines and removes nothing. Every statement, route and Check in them was recomputed, and the four new locators were read in their texts; no statement is false and the record is intact, so there is no finding. Five small corrections concern the changed text: §1.15 is narrower than Serre's theorem and its own route; §6.7 cites Nekovář for what is Bogomolov's and Serre's general theorem; §7.13's criteria and §7.14's definition lack locators; §1.16 should record that ArtinRepresentations §9.1's splitting field is a special case of it; and the scope list and supplier contracts were not updated. Three small corrections and one format note in untouched text are carried over from the previous review. Nothing is left for a human to decide.

## C01 — §1.15 is stated in characteristic 0 only, but the cited theorem and the route hold for alternating forms over every field and for symmetric forms in characteristic ≠ 2

As written, §1.15 cannot be used for residual representations. The cited paper is about exactly that case: the semisimplified reduction of a representation with a pairing. Serre's Theorem 4.2.1 is stated over an arbitrary field `k`: for alternating forms in every characteristic, and for symmetric forms when `char k ≠ 2` (cases (4.1.2) and (4.1.3), pp. 9–10). The route in §1.15 (a simple `S`, then `S ∩ S^⊥ = 0` or `S ⊆ S^⊥`, then the hyperbolic form on `S ⊕ S^∨`) uses nothing about characteristic 0. In characteristic 2 the form `f′(s) + f(s′)` is still alternating, because `⟨(s, f), (s, f)⟩ = 2f(s) = 0`.

The repair would take `E` to be any field and the form alternating, or symmetric with `char E ≠ 2`. It would write "alternating" where the text now says "`ε`-symmetric with `ε = −1`" (the two differ only in characteristic 2). The characteristic-0 case used by KloostermanMomentsAndPotentialAutomorphy §9.2 is then a special case.

## C02 — §6.7 cites Nekovář's Proposition 6.1.1 for every abelian variety over every number field, but that proposition is stated for the paper's own abelian variety and quotes Bogomolov and Serre

A reader who looks up the citation finds the result only for Nekovář's `A/H`. In Nekovář 2007, §6 works in the paper's own setting: `A` is a `GL₂`-type quotient of the Jacobian of a Shimura curve, and `H = K(α)`. Proposition 6.1.1 states (i), with attribution to Bogomolov, and (ii), with attribution to Serre's letter to Vignéras, for that `A/H` (nekovar lines 1631–1635). It is printed entirely on preprint p. 35, not pp. 35–36. The general statement of §6.7 is true, but it is Bogomolov's and Serre's theorem.

The repair would cite F. A. Bogomolov, *Sur l'algébricité des représentations `l`-adiques*, C. R. Acad. Sci. Paris Sér. A–B 290 (1980), A701–A703, and J.-P. Serre, letter to M.-F. Vignéras of 10 February 1986, Œuvres IV, pp. 38–55. These are the references Nekovář's bibliography gives. Nekovář would stay as "Proposition 6.1.1, p. 35".

## C03 — §7.13's Zariski-closure criteria and §7.14's definition of big subgroups carry no locator, although both come from the literature that their consumers cite

Without a locator, a reader cannot match these targets with the forms in which their consumers ask for them. AbelianSurfacesModularity's contract asks for BCGP25 Corollary 7.1.4. In §7.13, criteria (a) and (c) are Lemma 7.1.2(1) and the first case of that corollary with its proof (pp. 153–154). Criterion (b) is a variant of Lemma 7.1.2(2): its hypothesis bears on the closure of `ρ(Γ)`, not on an index-two subgroup. Adding "(compare BCGP25, Lemma 7.1.2 and Corollary 7.1.4, pp. 153–154; (b) is a variant of Lemma 7.1.2(2))" would settle this.

§7.14's notion is that of Clozel–Harris–Taylor (CHT, Def. 2.5.1, p. 55). Its fourth condition tests the simple submodules of the trace-zero matrices, not of all of `M_n(k)`. Under (B2) the two agree. Then `p ∤ n` and `H⁰(H, ad⁰) = 0`, so the simple submodules of `M_n(k) = ad⁰ ⊕ k·1` are those of `ad⁰` together with `k·1`, and `tr(e_{h,α} · 1) = 1`. Adding "(CHT, Def. 2.5.1, p. 55; under (B2), testing all of `M_n(k)` is equivalent to testing `ad⁰`)" would settle this.

## C04 — §1.16 makes this roadmap the owner of kernel fields, but it does not say that ArtinRepresentations §9.1's splitting field is a special case

As things stand, two independent definitions of the same field are planned. ArtinRepresentations §9.1 (on `main`) defines `splittingField ρ̄` for a continuous `ρ̄ : G_F → GL_n(𝔽)` over any field `F`: it is the fixed field in the separable closure of the kernel. That section proves the field is finite Galois, of degree the order of the image. This is §1.16's kernel field for `U = 𝔽ⁿ`, together with its statement (1). ArtinRepresentations consumes this roadmap (it cites §§1.4, 1.7 and 4.1), so §1.16 is the right owner of the general notion.

A clause in §1.16, or a sentence in `## Downstream consumers`, would record this: ArtinRepresentations §9.1's splitting field of `ρ̄` is the kernel field of `𝔽ⁿ` with the action of `ρ̄`. ArtinRepresentations can then cite §1.16 when it is next revised.

## C05 — The scope list and the supplier contracts do not record the new units

`## Scope and ownership` lists what each layer owns. It names none of the new objects: forms on semisimplifications (§1.15), kernel fields (§1.16), homotheties in `ℓ`-adic images (§6.7) and big subgroups (§7.14). A reader settling an ownership question such as C04 looks there first.

`## Exact supplier contracts` names ReductiveGroups layers 0, 2, 3, 6 and 9, but not layer 5 (the unipotent radical). §1.17 and the Layer 1 Dependencies now consume that layer. The Mathlib contract also omits `InfiniteGalois.IntermediateFieldEquivClosedSubgroup` and `Polynomial.cyclotomic.irreducible_rat`, which are on §1.16's *Needs:* line. The repair would add one clause to each of the Layer 1, 6 and 7 scope bullets, "layer 5 (the unipotent radical)" to the ReductiveGroups contract, and the two Mathlib names.

## C06 — Untouched text: `AbsoluteValue.toValuation` (`README.md`, §2.1 *Absolute-value places*, line 1255) is in neither pinned library

The sentence presents the name as a library declaration. The only `toValuation` in Mathlib at the pin is `AddValuation.toValuation`, and Tau Ceti has none. Saying that the target defines it would fix the sentence. This belongs in a separate pull request.

## C07 — Untouched text: four declarations named as Tau Ceti's or Mathlib's in §2.1 (`README.md`, lines 1289–1290 and 1322–1323) are not at the pins

The four names are `NumberField.nonempty_setOf_liesOver_infinitePlace`, `NumberField.exists_smul_eq_of_liesOver_infinitePlace`, `AbsoluteValue.isNonarchimedean_iff_of_liesOver` and `NumberField.isInfinitePlace_iff_of_liesOver`. None of them occurs in the pinned Mathlib or Tau Ceti. Either say that they are proposed names, or move the pin when the roadmap is next built. This belongs in a separate pull request.

## C08 — Untouched text: the supplier SubspaceTheorem (`README.md`, §2.1 *Needs:*, line 1314) appears in no supplier contract

The *Needs:* line consumes SubspaceTheorem §§0.1 and 0.2, and this is the README's only mention of that roadmap. A `### From TauCetiRoadmap.SubspaceTheorem` subsection would name what is assumed of each section. This belongs in a separate pull request.

## N01 — Untouched text: the References entry for Neukirch (`README.md`, line 6120) lists only Ch. VII, §§7–8, although §2.1 cites Ch. I §9 and Ch. II §§3, 6, 8, 9

## Previous findings

- The previous review, of another pull request's change to this folder (#4811, at `27d4498`), had no finding.
- Its C01 concerns a *Needs:* line that #4811 adds to §3.2 Characters. That text is not at this head, so the remark does not apply here.
- Its C02, C03 and C04 and its N01 lie in untouched text that this change does not affect, and the pins are unchanged. They still hold and are repeated above as C06, C07, C08 and N01.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| §1.15, case `S ⊆ S^⊥` | `ℤ` on `E²` via `(1 1; 0 1)`, `det` form: `S = Ee₁ = S^⊥`; `M^ss = 1 ⊕ 1` with `f′(s) − f(s′)`, nondegenerate | Holds |
| §1.15, case `S ∩ S^⊥ = 0` | `ℤ/2` swap, `x₁y₁ + x₂y₂`: `⟨(1,1),(1,1)⟩ = 2 ≠ 0`; `(1,1)·(1,−1) = 0`; trivial and sign lines orthogonal | Holds |
| §1.15, hyperbolic form | Swapping arguments gives `f(s′) + εf′(s) = ε(f′(s) + εf(s′))`; `(b*f′)(s) = f′(bs)` gives `*`-compatibility; `M/S^⊥ → S^∨` is `B`-linear | Holds |
| §1.15, `g* = μ(g)g⁻¹` | `(gh)* = μ(g)μ(h)h⁻¹g⁻¹ = h*g*`; `g** = μ(g)μ(g⁻¹)g = g`; `⟨gx, gy⟩ = μ(g)⟨x, y⟩` | Anti-involution |
| §1.15 against Serre, Thm 4.2.1 | Source: alternating forms over any `k`, symmetric forms with `char k ≠ 2`; README: characteristic 0; route over `F₂`: `⟨(s,f),(s,f)⟩ = 2f(s) = 0` | Narrower (C01) |
| §1.15, Check 3 | One-dimensional trivial module: the zero form is alternating and compatible; no nondegenerate alternating form exists in odd dimension | True |
| §1.16 (1)–(3) | `𝔽₇(1) ⊕ 𝔽₇(2)`: `ker χ ∩ ker χ² = ker χ`; `ℚ(ζ₇)·ℚ(ζ₇+ζ₇⁻¹) = ℚ(ζ₇)`, degree 6, not 18 | Holds |
| §1.16 (2), both directions | `E = ℚ(√−7)`: `G_E` acts through `{1,2,4} ≠ 1` and `ℚ(ζ₇) ⊄ E`; trivial `U`: `L = F ⊆ E` | Holds |
| §1.16 (4) | `Φ₇` irreducible, `[ℚ(ζ₇):ℚ] = 6 = #(ℤ/7)^×`; `σ(ζ) = ζ^a` gives `Gal ≅ (ℤ/7)^×` | Holds |
| §1.17 (G-cr implies `H⁰` reductive) | BMR §2.4, p. 6 states it (citing Serre); the Borel `B ⊂ SL₂`: its Levis are tori, `B ⊄ T`, `R_u(B) ≠ 1` | Holds |
| §1.17, Check 3 (converse fails in characteristic `p`) | `{(1 a; 0 1)}` in `GL₂(𝔽̄_p)`: `(x+ay, y) ∝ (x, y)` forces `y = 0` when `a ≠ 0`; tori contain no nontrivial unipotent | True |
| §6.7, uniform index bound | Nekovář Prop. 6.1.1, p. 35: (i) open (Bogomolov), (ii) uniform `c(A/H)` (Serre), for the paper's `A/H` | True; locator narrower (C02) |
| §6.7 (2) | `ℓ = 7`, `C = 5`: image of index ≤ 5 in `𝔽₇^×` (order 6) is nontrivial; `ℓ = 2`: `u − 1` always even | Holds |
| §6.7, Check 2 | Squaring on `1+3ℤ₃ ≅ ℤ₃` is multiplication by the unit 2, so the squares of `ℤ₃^×` are `1+3ℤ₃`, of index 2 | True; bound sharp |
| §7.13, definition against BCGP25 Def. 7.1.1 | Source: compact `H` with split characteristic polynomials; README: any subgroup; eigenvalue 1 lies in `E`, so splitting is irrelevant | Agrees |
| §7.13, overgroups and conjugation | A simple `W′` for `H′ ⊇ H` contains a simple `E[H]`-submodule `W`; the witness `h` for `W` serves `W′`; `ḡh̄ḡ⁻¹` has the same eigenvalues | Holds |
| §7.13 (a) | `Ad(exp X_{−α})X_α` has zero-weight part `[X_{−α}, X_α] = −H_α ≠ 0`; also every `h` has eigenvalue 1 on `Sym²` (`λ·λ⁻¹`) | Holds |
| §7.13 (b) | `3+3+4 = 10`; `Y = 0` forces `h²` scalar (two eigenvalues); zero `M`-part forces `π₁ ∈ Ē[h]`, so `hV₁ = V₁` | Holds |
| §7.13 (c) | `Gal(ℚ(ζ_{2^∞})/ℚ) = ℤ₂^×` is pro-2; for odd `p`, `1+pℤ_p`; a semisimple element of finite order in characteristic `p` has order prime to `p` | Holds for all `p` |
| §7.13, Check 1 | Six pairs give `t₁≠t₂`, `t₁²≠ν`, `t₁t₂≠ν`, `t₂²≠ν`; ReductiveGroups §9B.5 roots `ε₁−ε₂`, `ε₁+ε₂−ε₀`, `2εᵢ−ε₀` | True |
| §7.13, Check 2 | `h = (0 B; A 0)`: `det(X² − AB) = X⁴ + aX² + b`; over `𝔽_{2^r}` it is `(X² + √a X + √b)²` | True |
| §7.13, Check 3 | `p = 7`, `ā = 3`: `ā, ā², ā³, ā⁴ = 3,2,6,4 ≠ 1`, four distinct eigenvalues; at `p = 5`, `ā⁴ = 1` | True; `p ≥ 7` needed |
| §7.14 (1) | `P^⊥` under `tr(xy)` is a submodule; `W ⊆ P^⊥` iff (B3) fails for `W`; Cartan normaliser over `𝔽_p`: `P^⊥ = 𝔽_pδ` | Holds |
| §7.14 against CHT Def. 2.5.1 | CHT tests `W ⊆ g⁰_n`; README tests `M_n(k)`. Under (B2) the extra simple submodule is only `k·1`, with `tr(e·1) = 1` | Equivalent |
| §7.14 (2) and Check 3 | `p = 3`, `#N = 16`: over `𝔽₉` idempotents of `𝔽₉⊗𝔽₉` and `(c⊗1)σ` span `M₂(𝔽₉)`; over `𝔽₃`, `tr δ = tr(c′σδ) = 0` | Ascends; does not descend |
| §7.14 (4) and Check 1 | `p \| n`: `tr 1 = 0`, so `1 ∈ (ad⁰)^H`; `n = 1`: `x^p = 1` forces `x = 1`, and `tr(e_{h,h}) = 1` | True |

- Seeded sample: §§1.16, 1.17 and 6.7 lie in the change and were checked (rows above). The other twelve sampled targets lie in untouched text that the change does not affect and were not re-verified. The README flags no locator as unverified.
- Source locators checked: 5. These are Serre, Thm 4.2.1 and Lemma 4.2.4, pp. 9–10 (Serre-orthogonal lines 358–421); BMR §2.4, p. 6 (BMR05 lines 261–264); Nekovář Prop. 6.1.1, p. 35 (nekovar lines 1631–1644); BCGP25 Def. 7.1.1, Lemma 7.1.2 and Cor. 7.1.4, pp. 153–154 (boxer-calegari-gee-pilloni-2025 lines 6919–6994); and CHT Def. 2.5.1, p. 55 (clozel-harris-taylor-2008 lines 2661–2678).
- Library declarations opened at the pin: `InfiniteGalois.IntermediateFieldEquivClosedSubgroup` (`FieldTheory/Galois/Infinite.lean`), `IsCyclotomicExtension.Rat.galEquivZMod` (`NumberTheory/NumberField/Cyclotomic/Galois.lean`), `Polynomial.cyclotomic.irreducible_rat` (`RingTheory/Polynomial/Cyclotomic/Roots.lean`) and `modularCyclotomicCharacter` (`NumberTheory/Cyclotomic/CyclotomicCharacter.lean`). The five names of C06 and C07 are absent.
- Cross-roadmap citations resolved: 9. On `main`, ReductiveGroups §9B.5 (torus and roots of `GSp₂ₘ`), Layer 5 (unipotent radical) and Layer 6. At this head, the six consumers named in the new downstream paragraph: KloostermanMomentsAndPotentialAutomorphy §9.2; SmallRamificationAndAbelianVarietyBaseCasesPartII §§1.5, 2.1, 2.4; HeegnerPointEulerSystems §§7.2–7.3; AutomorphyLiftingBeyondTaylorWiles §§1.6, 5.6; AbelianSurfacesModularity §§3.2, 6.1 (through its integral-enormity contract, which names §7.13); SurfaceGroupCharacterVarieties §6.4.
- Record: 226 insertions and 0 deletions. No layer, heading, item, Check or Lean declaration is removed or retitled. The new ids 1.15–1.17, 6.7, 7.13 and 7.14 are unused at the merge base. No section tag is added or moved.
- Dependency check: `depcheck: 48 roadmaps, 190 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- `Suggested.lean` is unchanged against the merge base. Elaboration gives 20 `declaration uses sorry` warnings and nothing else. The one flagged lost binder (`ResidualImage.isEnormous_symPower`) is no loss, because the statement indexes by `Fin n`. The change adds no headline theorem, so the downstream-use check of a full review was not run.
- Automatic checks: all passed. The bare `import Mathlib` is a note about form that the gate reports, not a remark.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII and NeronModelsAndSemistableAbelianVarieties. ArtinRepresentations §9.1's splitting field of a mod-`ℓ` matrix representation is the case `U = 𝔽ⁿ` of §1.16, and ArtinRepresentations consumes this roadmap (§§1.4, 1.7, 4.1), so this roadmap owns the general notion (C04). Integral enormousness, homotheties, forms on semisimplifications, reductive identity components of `G`-cr subgroups and big subgroups have no other owner on `main`, at this head or in the 41 open checkouts; nothing else is shared. No open pull request drops an id that this README cites, and this one drops none; #4811 also changes this README, merges cleanly here, and the description states the order.

Source independence: changed passages only. 8 changed passages were compared with 5 sources: the six units, the downstream paragraph and the reference entries, against Serre-orthogonal, BMR05, nekovar, BCGP25 and CHT. None is shared beyond the wording a definition forces ("acts absolutely irreducibly on `E⁴`", "1 is an eigenvalue"). §1.15's induction on a simple submodule and §7.13's fixed-vector routes differ from the sources' arguments. The changed passages carry 4 locators, one per source. The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the roadmap supplies the language in which Serre's conjecture (Serre 1987; Khare–Wintenberger 2009) and automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021, 2025) are stated. The new §§7.13–7.14 are the image conditions of BCGP 2025, §7.1, and of CHT 2008, §2.5. This rests on the README's summary and the sources read.

## Not verifiable

- The preprint date "23 May 2007" in the new Nekovář reference entry: the extracted text of the author's preprint carries no date.

## Source issues

- none

## For the human reviewers

- none
