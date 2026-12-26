# Review of DeligneLusztigTheory (pull request #9352 at 19f309c)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 187 changed lines since `4dc9198`. The new Layer 3 (§§3.1–3.10) was read in full against Bonnafé–Rouquier, Lanard, Eteve's thesis and Fu's preprint, and its statements, Checks and locators agree with those texts; changes are needed for three points of supply and generality. The derived descent that §§3.2, 3.3 and 3.5 take from EtaleCohomologyFoundations §F.10.5 is stated there only over a smooth affine curve; §3.9 restricts the reduction of the series idempotents to `ℓ ∤ |H|`, where the sources it rests on give every `ℓ ≠ p`; and §3.4 builds rational series on a dual finite reductive group that no section constructs. There are two small corrections and three format notes, none blocking, and one fact about unpublished sources for the human reviewers.

## R01 (P2) — EtaleCohomologyFoundations §F.10.5 gives derived descent only for a torsor over a smooth affine curve, but §§3.2, 3.3 and 3.5 use it for `Y(n) → Y(n)/H_w`, of dimension `length(w)`

An implementer of §3.3 who reaches "Identify induction of a character with compact supports of the associated local system using derived descent" finds no supplier statement that applies, and the same holds for the torus torsors on boundary strata in §3.5.

§F.10.5 opens "On the preceding torsor domain", is written in the notation `U`, `q`, `G`, `P_A` of §F.10.4 and lists on its needs line only the perfectness theorem of §F.10.4, whose domain is "a smooth affine curve over a field" with a finite étale torsor `q : V → U`. §F.10.4a, which §3.2 rightly uses for perfectness, extends the perfectness statement to free actions on quasi-projective schemes, but it has no descent counterpart. The quotient `Y(n)/H_w` has dimension `length(w)`: 0 for `w = 1` (a finite set), 2 for `w = s₁s₂` in `GL₃`. Only `length(w) = 1` is a curve.

The smallest repair is a supplier addition in this pull request: a section at the end of the F.10 group of EtaleCohomologyFoundations stating, on the domain of §F.10.4a (a finite group `Γ` acting freely on a quasi-projective scheme, coefficients as in §F.10.5), the sheaf identity and `RΓc(X/Γ, F_M) ≅ (RΓc(X, A) ⊗ᴸ_A M) ⊗ᴸ_{Λ[Γ]} Λ`, cited from §§3.2, 3.3 and 3.5 in place of §F.10.5. Alternatively state it in §3.3 itself, with §§F.10.4a and F.2.5a on its needs line.

## R02 (P2) — §3.9 states the reduction of the series idempotents only for `ℓ ∤ p|H|`, while the sources of this layer give it for every `ℓ ≠ p`

The roadmap states general theory and does not restrict to good primes; a consumer working at a prime dividing `|H|` (the modular case Layer 3 is otherwise written for) gets no comparison between the idempotents `e_s` of §3.7 and the ordinary Lusztig series.

§3.9 begins "Use a finite splitting extension in characteristic zero and a prime of residual characteristic ℓ ∤ p|H|", and carries no source locator. Bonnafé–Rouquier prove Theorem A for `Λ` the ring of integers `R`, its fraction field `K` or its residue field `k`, and Remarks 9.3 and 11.3 give, for every `ℓ ≠ p`: the idempotent `e_s` of `k[H]` is the image of a central idempotent of `R[H]`, which is the sum of the idempotents of the ordinary rational series of all `t` whose `ℓ′`-part is conjugate to `s`. Lanard, Proposition 2.1.1 (2), which §3.8 already relies on, quotes it in that form. Instance: `H = GL₂(𝔽₂)`, `ℓ = 3`. The general statement gives one label `s = 1` with `e_1 = e_{K,1} + e_{K,t}` for `t` of order 3, that is `e_1 = 1`, in agreement with the single 3-block of `S₃`; §3.9 says nothing here because `3 ∣ 6`.

Restate §3.9 for every `ℓ ≠ p`: over the ring of integers of a splitting `ℓ`-modular system, `e_s` lifts to the sum of the ordinary series idempotents over the `t` with `ℓ′`-part in `s`; hence the residual constituents of a stable lattice in an ordinary irreducible of label `t` have label the `ℓ′`-part of `t` (Bonnafé–Rouquier, Remarks 9.3 and 11.3). The case `ℓ ∤ |H|`, where the `ℓ′`-part is `t` itself, then stands as a Check or a corollary, and the sentence on separating labels away from finitely many primes stays as it is.

## R03 (P2) — §3.4 defines rational series through "the dual finite reductive group", which neither this roadmap nor a cited section constructs

The orthogonality of §3.5, the generation of §3.6 and the idempotents of §3.7 are all indexed by rational series, so their index set rests on an object an implementer cannot find.

§3.4 says "Construct the rational series of torus pairs by duality with conjugacy classes of rational semisimple elements of order prime to ℓ in the dual finite reductive group", and its needs line lists §§3.1–3.3, ReductiveGroups §§7.4–7.5 and 7a.2–7a.6, and §§1.1, 1.8. §1.8 defines geometric conjugacy through norm maps and names no dual group. §3.1 uses only the dual torus and the Weyl group, over `k`. ReductiveGroupsPartII §RG2.5.1 gives the dual based root datum with its Galois action, not a connected reductive group over the algebraic closure of `𝔽_q` with a Frobenius `F^*` dual to `F`. The words "dual group" occur in this README only in §3.1.

Two repairs are available. Either define rational series intrinsically, as Bonnafé–Rouquier do (§4.4, Théorème 4.8: an equivalence relation on pairs `(w, θ)` generated through the norm maps, with no dual group), and state the comparison with semisimple classes of the dual group as a separate item. Or add the construction as a stated item of §3.4: a pair `(M^*, F^*)` in duality with `(M, F)`, obtained from the flipped root datum of §RG2.5.1 by the existence and isogeny theorems of ReductiveGroups §9D.3, and the bijection of Bonnafé–Rouquier §11.3 between rational series and `M^{*F^*}`-classes of semisimple `ℓ′`-elements, with those two sections on the needs line.

## C01 — The module docstring of `Suggested.lean` does not name the headline theorems of Layer 3 as not statable

The README says the file names "which headline theorems of the first two layers cannot be stated at the pins", so a reader of the Lean file cannot tell whether Layer 3 was considered. Its headlines (generation of `Perf(k[H])` by the complexes `C_w`, joint conservativity, the idempotents `e_s`, the projector identity of §3.8) need compactly supported étale cohomology of Deligne–Lusztig varieties with a finite group action; the pinned Mathlib has `DerivedCategory` but no perfect complexes or derived tensor product, and neither pinned library has that cohomology. One paragraph in the docstring saying so, by section, is enough.

## C02 — The description does not say that DeligneLusztigTheory gains a supplier

Its "Dependencies" paragraph lists only what Layer 8 of the dictionary adds. Layer 3 adds ReductiveGroupsPartII (§RG2.5.1) as a new supplier of this roadmap, and uses sections of ReductiveGroups (§§4.2–4.3, 7.1–7.5, 7a.1–7a.6) and EtaleCohomologyFoundations (§§F.1, F.3, F.4.0, F.4.4–F.4.5, F.5–F.6, F.10.3–F.10.5) that Layers 1 and 2 did not all use. A sentence such as "Layer 3 of DeligneLusztigTheory adds ReductiveGroupsPartII §RG2.5.1 as a supplier and uses further sections of ReductiveGroups and EtaleCohomologyFoundations" would state it.

## N01 — The reference to Eteve's thesis links to a page of his supervisor

The thesis is deposited in the HAL theses archive as tel-04323431 (Sorbonne Université, 2023, NNT 2023SORUS285); that deposit is the citable copy.

## N02 — Three lines of Layer 3 carry TeX-style scripts outside code spans

`T^{F_w}` in §3.1, `⊗ᴸ_{B_w}` in §3.3 and `H^{−j}` in step 3 of §3.6: put each formula in a code span, as Layers 1 and 2 do.

## N03 — The needs lines of §§3.1, 3.3 and 3.10 name Mathlib material in words, and two letters are used twice

"Mathlib finite abelian groups and Smith normal form", "Mathlib derived categories of modules and tensor-Hom adjunction" and "Mathlib localization of modules and group algebras" would be easier to schedule with the declarations named (`Submodule.smithNormalForm`, `DerivedCategory`, `LocalizedModule`, `MonoidAlgebra`); the derived tensor–Hom adjunction is not in the pinned Mathlib and is what §3.3 itself constructs. In §3.8, `L` is the Levi subgroup after being a simple module in §3.7, and `A` in the prototype is a general ring after being `k[H]`.

## Verified sound

| Statement | Instances | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| §3.1 `X/(F_w−1)X ≅ H_w` | `G_m`, `w = 1`; `GL₂`, `w = s` | `ℤ/(q−1)` vs `𝔽_q^×`; `det(F_s − 1) = 1 − q²`, cokernel of order `q² − 1 = \|𝔽_{q²}^×\|`; denominators prime to `p` | agrees | none |
| §3.1 Check | `G_m`, `q = 7`, `ℓ = 3` | `(z²−1)³ = z⁶ − 3z⁴ + 3z² − 1 = z⁶ − 1` in characteristic 3; two points, local dimensions 3 + 3 = 6 | agrees | none |
| §3.1 label set `S` | `F̂(t) = w·t` | `t` fixed by `w⁻¹F̂` iff orbit `F̂`-stable, both directions | agrees | none |
| §3.2 `Y(n)`, torus action, perfectness | `w = 1`; general `t` | `(gt)⁻¹F(gt) ∈ U t⁻¹nF(t) U`, so `t = nF(t)n⁻¹`; left stabiliser `H ∩ gUg⁻¹`, a `p`-group; `w = 1`: `H/U^F` | agrees; §F.10.4a covers perfectness | none |
| §3.3 adjoint pair and Checks | `w = 1`; `V ⊕ V[1]` | `RHom_A(k[H/U^F], N) = N^{U^F}`; Euler class `[V] − [V] = 0`, cohomology `V, V` | agrees | R01 (descent citation) |
| §3.4 word varieties | transport rule; `SL₂`, words `(s)`, `(s,s)` | `t_{r+1} = F(t₁)` gives `t₁ = wF(t₁)`; dimensions 1 and 2 `= r` (Bonnafé–Rouquier Prop. 5.7) | agrees | R03 (dual group) |
| §3.5 (2), (3) and Check | `GL₂` | `⟨1 + St, 1 − St⟩ = 1 − 1 = 0`, common constituents `1`, `St`; cone statement is Thm 8.3 / Cor 8.4, orthogonality Thm 8.1 / Cor 8.5 | agrees | none |
| §3.6 generation by `C_w`, `w ∈ W` | `GL₂(𝔽₂) = S₃`, `ℓ = 3` | `C_1 = k[S₃/C₂] = P_1` (dim 3); `[C_s] = 1 − St − 2 sgn = [P_1] − 2[P_sgn]`, Euler number `−3`; trivial detected at length 0, sign at length 1 | agrees (Theorem A with minimal pairs, Rem. 8.13) | none |
| §3.6 conservativity on unbounded complexes | `N` with all `RHom_A(C_w, N) = 0` | thick subcategory `{P : RHom(P, N) = 0}` contains `A`, so `H^*(N) = 0` | agrees | none |
| §3.7 idempotents and `LS` | `GL₂(𝔽₂)`, `ℓ = 5` and `ℓ = 3` | `ℓ = 5`: labels `1`, order 3; ranks `1 + 4` and `1`, total 6. `ℓ = 3`: one label, `e_1 = 1`, one 3-block | agrees with Eteve (4.12), Fu (2.5) | none |
| §3.8 projector identity | `GL₂(𝔽₂)`, `P = B`, `ℓ = 5` | `k[H]a_U = 1 + St`: `e_1 a_U = a_U`, `e_t a_U = 0` (the cuspidal sign has no `U`-invariants) | agrees with Lanard Prop. 2.1.2 | none |
| §3.8 prototype `PreservesSeries` | equivalence both ways; `avg = 0`; `eG ≡ 1` | `e_s a = Σ_t e_s e_{m(t)} a e_t = a Σ_{t ↦ s} e_t`; converse by right multiplication by `e_t`; both degenerate families satisfy the predicate (elaborated) | a predicate, as intended | none |
| §3.9 | `GL₂(𝔽₂)`, `ℓ = 5`; `ℓ = 3` | `5 ∤ 6`: labels reduce injectively; `ℓ = 3` excluded though Rem. 11.3 gives `e_1 = 1` | narrower than the sources | R02 |
| §3.10 duality | `P = A`; any `ℓ` | `Hom_A(A, A) = A ≅ Hom_k(A, k)` by the coefficient-of-identity form, no condition on `ℓ` | agrees (Bonnafé–Rouquier (5.11) for the cover) | none |
| §3.10 support equality and Check | torus, `R = k[t]`, `N = k[t]/(t)` | own label: `{(t)}` both sides; other label: `∅` both sides; without the label constraint the right side is `{(t)} ≠ ∅` | agrees; both inclusions from §§3.6–3.7 and perfectness | none |
| Summary paragraph on Layer 3 | against §§3.6–3.8 | joint detection, decomposition by `ℓ′` labels, §3.8 identity | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | ReductiveGroups §§4.2–4.3, 7.1–7.2, 7.5, 7a.1–7a.5 | yes, on main | yes | tori, root datum, centralisers, rational tori of type `w` |
| 3.1 | ReductiveGroupsPartII §RG2.5.1 | yes, on main | yes | dual based root datum with Galois action |
| 3.2 | ReductiveGroups §§7a.2, 7a.6 | yes | yes | Lang's theorem, Lang torsor |
| 3.2 | EtaleCohomologyFoundations §§F.1, F.3, F.5–F.6, F.10.4a | yes | yes | perfectness for free actions on quasi-projective schemes, `ℤ/ℓ^ν` |
| 3.2, 3.3, 3.5 | EtaleCohomologyFoundations §F.10.5 | yes | no | curve domain only: R01 |
| 3.4 | ReductiveGroups §§7.4–7.5, 7a.2–7a.6 | yes | yes, except the dual finite group | R03 |
| 3.5 | EtaleCohomologyFoundations §§F.3, F.5–F.6 | yes | yes | localisation, duality, purity |
| 3.6 | EtaleCohomologyFoundations §§F.3, F.4.4, F.5, F.10.3 | yes | yes | integral perfectness and reduction, traces |
| 3.8 | ReductiveGroups §§7.3, 7a.4–7a.5 | yes | yes | parabolics, rational Borel pairs |
| 3.9 | EtaleCohomologyFoundations §§F.4.0, F.4.4–F.4.5 | yes | yes | stable lattices, derived reduction |
| 3.10 | EtaleCohomologyFoundations §F.5 | yes | yes | duality |

- Source locators checked against the text: 22. BonnafeRouquier2003 (arXiv v1): Prop. 5.7, Thm 8.1, Thm 8.3, Cor. 8.4, 8.5, Prop. 8.10, Rem. 8.13, Lemma 9.1, Prop. 9.2, Thm A, Rem. 9.3, 11.3, Lemma 12.6, §§3–9, 12. Lanard2018 (arXiv v2): Props 2.1.1, 2.1.2, Lemma 2.1.3. Eteve2023 (HAL): §4.2, Thms 4.2.1, 4.2.4, (4.12), Lemma 4.5.12, Thm 4.8.2 (ii). Fu2026 (arXiv v1): §2.1 printed pp. 11–12, (2.5), Thm 4.7.6 (2). All agree. Seeded sample: §§3.5, 3.6, 3.7, 3.9 fall in the change (§3.9 has no locator: R02); the other sampled sections are untouched.
- Library at the pin: `Mathlib/Algebra/Homology/DerivedCategory/` (no derived tensor, no perfect complexes), `Submodule.smithNormalForm` in `Mathlib/LinearAlgebra/FreeModule/PID.lean`; no Deligne–Lusztig variety or étale cohomology with compact supports in either pinned library.
- Cross-roadmap citations resolved on main: the 11 rows above; the suppliers are not changed by this pull request.
- Record against the merge base: Layers 1 and 2 keep every heading and item; 0 headings removed, Layer 3 added. Fingerprints: the 26 units of this folder change only through the overview and Conventions (complex coefficients now said of Layers 1 and 2); `editorial` is right.
- Automatic checks: dependency check `depcheck: 169 roadmaps, 955 edges, 0 problem(s)`; section check `sections: 0 finding(s)`; only the TeX-syntax scan hit (N02). `Suggested.lean` (unchanged) elaborates with 17 `sorry` warnings and no error; the §3.8 prototype elaborates on its own against the pinned Mathlib.
- Downstream use: joint conservativity of the `*R_w` (Fu Thm 2.1.1), 6 clauses: `(M, F)` → ReductiveGroups §7a.1; Borel pair, `W` → §§7a.4, 7.2; `T^{wF}` → §3.1; `R_w` → §3.2; `*R_w` → §3.3; conservative → §3.6.
- Downstream use: the map `LS` and the idempotents `e_s` (Fu Thm 2.1.2), 5 clauses: dual torus over `Λ` → §3.1; `(T̂ // W)^{F̂}(Λ)` → §3.1, set `S`; series of `(w, θ)` → §3.7 (descent step: R01); `LS` well defined → §3.7; `e_s π = π` iff `LS(π) = s` → §3.7. Not statable at the pins (C01).
- Filed text: none found.

Overlap check: read FiniteReductiveGroups, IntegralRepresentationsOfGeneralLinearGroups, ReductiveGroups; nothing shared (FiniteReductiveGroups places the `ℓ`-modular theory outside itself; no roadmap on main or open states the Bonnafé–Rouquier theorems). #3027 changes this folder with conflicting heads; it revises `main`'s text and is no dependency.

Source independence: changed passages only: 8 passages compared with 4 sources, none shared (two sources are in French; §3.6 step 3 has the argument of Lemma 9.1 in its own organisation); largest share BonnafeRouquier2003, 14 of about 26 locators of Layer 3; contents compared with BonnafeRouquier2003: independent (§§3.1 and 3.4 both draw on its §4.4, §§3.2–3.3 on its §§3 and 5, its §§10–11 are unused, §§3.8–3.10 have no counterpart; the order 3.5, 3.6, 3.7 is forced by their needs lines).

Research link: Layer 3 is Bonnafé–Rouquier 2003 (Theorem A: Deligne–Lusztig complexes generate the perfect complexes; series idempotents) and Lanard 2018 (Prop. 2.1.2), used by Eteve 2023 (Thm 4.8.2) and Fu 2026 (Thm 4.7.6) to compute inertial Fargues–Scholze parameters of depth-zero representations. Rests on the README and the four texts read.

Scope: mainstream mathematics — Bonnafé–Rouquier, Publ. Math. IHÉS 97 (2003), and Lanard, Compos. Math. 154 (2018), state Layer 3's theorems (venues read in Fu's bibliography; texts read on arXiv). §3.10 makes precise the reduction used in Eteve §4.8.3 and Fu §1.1 and follows from §§3.6–3.7. No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Deligne–Lusztig 1976, which Eteve and Fu credit beside Bonnafé–Rouquier: not readable at a legal place; no new statement rests on it alone.
- The numbering of the published versions of Bonnafé–Rouquier and Lanard was not compared with the arXiv versions read; the README cites the arXiv versions.

## Source issues

- **Misprint** in BonnafeRouquier2003 at the proof of Proposition 8.12, printed p. 35 (arXiv v1): the source says the cone lies in the subcategory generated by complexes indexed by `w` with tori of `w′ < w`; it should be the complexes of `w′` for `w′ < w`; affects nothing.
- **Misprint** in Eteve2023 at §4.2.1, printed p. 131: the source says the functor `*R_{w,θ}` takes the `θ`-isotypic part of `*R_{w,θ}`; it should be the `θ`-isotypic part of `*R_w`; affects nothing.

## For the human reviewers

- Licence: Eteve's thesis (HAL tel-04323431) and Fu's preprint (arXiv 2610.16445v1) are not journal publications; Layer 3 cites them for conventions, notation and the application, and the README links the thesis on a third party's page (N01).
