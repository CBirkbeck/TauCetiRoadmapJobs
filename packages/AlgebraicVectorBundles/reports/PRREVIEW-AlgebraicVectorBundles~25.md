# Review of AlgebraicVectorBundles (pull request #7915 at ebd44f1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 60 changed lines since `8894460`. The change is the supplier addition §4.3 (spectral covers, characteristic polynomials and a local isomorphism criterion); I recomputed its three statements, its route and its four Checks, opened every library declaration it names at the pins, and checked it against what TwistedBundlesAndHermitianPencilsPartII §1.1 takes from it. There are no findings, so the verdict is accepted. Two small corrections (the *Needs:* line of §4.3 does not match its route; statement (c) should say that the points `x_i` lie over one `K`-point of `S`) and one format note remain, none blocking. Nothing is left for a human to decide.

## C01 — The *Needs:* line of §4.3 lists §4.1, which §4.3 does not use, and leaves out inputs that its route uses

Work is scheduled from the *Needs:* line. As written it puts §4.3, and the consumer section resting on it, behind the weight grading and the recognition theorem of §4.1, which the module docstring of `Suggested.lean` lists as not statable at the pins, while inputs the route does use are named only in prose.

At line 722, "the linear scheme of `L^∨` (§4.1)" points to §4.1, but §4.1 constructs the weight grading and proves the recognition theorem; the linear scheme is the Conventions' Tau Ceti `linearSpec` (`VectorBundle/LinearScheme.lean`), and (a)–(c) use only the total space, its points and the zero scheme of a section. The route of (c) (lines 752–759) uses Nakayama's lemma, the fact that a surjection of locally free modules of the same finite rank is an isomorphism, and the anti-equivalence of affine schemes over `S` with quasi-coherent algebras; (a) uses that the zero scheme of a section pulls back. None of the four is on the *Needs:* line at line 760. All exist at the pins: Mathlib `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot` (`RingTheory/Nakayama.lean`) and `OrzechProperty.bijective_of_surjective_endomorphism` (`RingTheory/OrzechProperty.lean`); Tau Ceti `relativeSpecEquiv` (`RelativeSpec/Equivalence.lean`) and `TauCeti.AlgebraicGeometry.InvertibleSheaf.zeroIdealSheaf_pullbackSections` (`LineBundle/BaseIdeal/Basic.lean`).

The smallest repair: at line 722 point to the Conventions' `linearSpec` instead of §4.1, drop §4.1 from the *Needs:* line, and add the four declarations above together with `linearSpec`. §4.2 may stay as the source of the affine step.

## C02 — Statement (c) of §4.3 does not say that the points `x_1, …, x_d` lie over one `K`-point of `S`

An implementer who reads "`x_1, …, x_d : Spec K → X` points over `s`" (lines 746–748) as scheme morphisms whose image lies over `s` gets a false statement. Take `S = Spec κ` with `κ = ℚ(√2)`, `L = 𝒪`, `d = 2`, `Y = Spec κ[T]/(T²)`, `X = Spec(κ × κ)` and `ν` given by the `κ`-algebra map `T ↦ 0`, `c ↦ (c, c)`; both `q` and `q∘ν` are free of rank 2. With `u = √2`, `K = κ`, `x_1` the first projection and `x_2` the first projection followed by the conjugation of `κ`, the values of `ν^*u` are `√2` and `−√2`, distinct, yet `ν` is not an isomorphism (`κ[T]/(T²)` is not reduced). The point `x_2` is not `κ`-linear.

The route shows the intended reading: it tensors with `K` over `κ(s)` and evaluates on the `K`-algebra `(q∘ν)_*𝒪_X ⊗ K`, which needs every `x_i` to be a morphism over `S` for the one structure map `Spec K → S` given by `κ(s) ⊆ K`. Under that reading the instance above has only the two projections as points, with equal values `√2, √2`, and the statement holds. Saying so in the statement would settle it: "`x_1, …, x_d : Spec K → X` morphisms over `S`, for the point `Spec K → S` given by `κ(s) ⊆ K`". The consumer's Convention (i) already compares values only at `K`-points over one `K`-point of the base.

## N01 — The roadmap's lists do not mention §4.3

Layer 4's Dependencies paragraph (lines 786–787) and the "From Mathlib" and "From Tau Ceti" contracts do not list §4.3's inputs (`InvertibleSheaf.zeroIdealSheaf`, `Polynomial.zeroSchemeIsoAdjoinRoot`, `Matrix.aeval_self_charpoly`, `Matrix.det_vandermonde`), and the Downstream consumers do not name TwistedBundlesAndHermitianPencilsPartII. A sentence at the end of each list would complete them; a supplier addition may add one.

## Verified sound

Earlier remarks: the previous review of this head's text of the folder had no finding. Its C01 (the *Needs:* line) and its N01 (the lists) are not repaired: the folder is unchanged since that head ("*Needs:* §§4.1 and 4.2; Tau Ceti `TauCeti.AlgebraicGeometry.totalSpace`, …" still stands at line 760). Both are restated above; neither blocks.

Scope of the change: one new heading, §4.3, and its 59 lines of body; no old line changes and no list line is added. §4.3 follows §4.2, the last unit of Layer 4, before `### Examples`, under the next free id, in the form of §4.2 (a `###` heading, a *Needs:* line, Checks). The README at the merge base uses the id 4.3 nowhere. Layers 1–4 and §§1.1–4.2 are unchanged, so no layer or item is removed, retitled or renumbered. The sampled targets 1.1–4.2 lie in untouched text that the change does not affect; only 4.3 falls in the change, and it cites no source: its statements are derived in its text from the declarations it names.

| Statement | Instances tried | Left side computed | Right side computed | Result; change |
| --- | --- | --- | --- | --- |
| §4.3 set-up, `P(v)` | `d = 0`, `P = 1` | `P(v) = 1 ∈ Γ(T, 𝒪_T)` | nonzero on nonempty `T` | `X_P = ∅`, rank 0; consistent |
| §4.3(a) local model | `S = Spec k`, `P = T²` | `k[T]/(T²)`, basis `1, T` | rank 2, one point, `T ≠ 0`, `T² = 0` | Check 1 true |
| §4.3(a) base change | `P = T² − 2` over `ℤ`, to `𝔽₂` | `ℤ[T]/(T²−2) ⊗ 𝔽₂ = 𝔽₂[T]/(T²)` | zero scheme of `T²` over `𝔽₂` | agree |
| §4.3(a) functor of points | chart `e`, `v = b·e` | `P(v) = (b^d + Σ b_i b^i) e^d` | `P_e(b) = 0` | `t = T·e` correct |
| §4.3(a) twisted `L` | `L = 𝒪(1)` on `ℙ¹`, `d = 1`, `P = T + a₀` | `X_P` = graph of `−a₀` | `≅ S`, rank 1 | agree |
| §4.3(a) zero ring | `R = 0` | `Spec R = ∅` | `Monic.finrank_zeroIdealSheaf` has `[Nontrivial R]` | "nontrivial `R`" is right |
| §4.3(b) Cayley–Hamilton | `k × k`, `u = (α, β)` | charpoly `(T−α)(T−β)` | `(u−α)(u−β) = (0, β−α)(α−β, 0) = 0` | Check 2 true; `α = β`: degree 2 vs minimal degree 1 |
| §4.3(b) nilpotent | `k[ε]`, `u = ε`, matrix `[[0,0],[1,0]]` | charpoly `T²` | `ε² = 0`; `X → X_{T²}` is an isomorphism | agree |
| §4.3(b) scaling | `d = 2`, `e ↦ w·e` | `c₁ ↦ c₁/w`, `c₀ ↦ c₀/w²` | `a₁ = c₁e`, `a₀ = c₀e²` unchanged | Check 3 true; `w^{−i}` would give `a₀ ↦ w²a₀` |
| §4.3(c) positive | `Spec ℤ[ω] → Spec ℤ[√−3]`, `u = √−3`, `s = (7)` | values `2ω + 1` at `ω = 2, 4`: `5, 2` mod 7 | distinct; index 2 is a unit at 7 | isomorphism near 7; agree |
| §4.3(c) negative control | same, `s = (2)`, `K = 𝔽₄` | values `2ω + 1 = 1, 1` | equal; `ν` not an isomorphism at 2 | hypothesis fails; consistent |
| §4.3(c) points not over one `K`-point | `κ = ℚ(√2)`, `κ[T]/(T²) → κ × κ`, `u = √2`, `x₂ = conj ∘ pr₁` | values `√2, −√2` | `ν` not an isomorphism | false under the loose reading; C02 |
| §4.3(c) same instance, `K`-points over `S` | points `pr₁, pr₂` | values `√2, √2` | hypothesis fails | statement holds |
| §4.3(c) `d = 0, 1` | `d = 0`: `X = Y = ∅`; `d = 1` | `q`, `q∘ν` isomorphisms | `ν` an isomorphism | agree |
| §4.3(c) route, Vandermonde | `d = 2`, values `a ≠ b` | `det [[1,a],[1,b]] = b − a` | a unit of `K` | evaluation onto `K²`; agree |
| §4.3(c) Check 4 | `T ↦ 0` on `k[T]/(T²)` | rank 2 on both sides; kernel `(T)` | one `K`-point, value 0 | Check true |
| §4.1 (cited by 4.3's set-up) | `F = 𝒪`, `linearSpec 𝒪 = 𝔸¹` | weight of `t` is 1 | `Sym` grading degree 1 | agree; §4.3 uses none of it (C01) |

Supplier citations of the changed section: §4.3's *Needs:* line cites no other roadmap.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.3 | no other roadmap (§§4.1 and 4.2 of this roadmap, and library declarations) | — | — | §4.1 is not used: C01 |

Downstream use: TwistedBundlesAndHermitianPencilsPartII §1.1(d)(i)–(ii), spectral covers and their base change, 4 clauses: book `P` → §4.3 set-up; representing zero scheme → §4.3(a) with `totalSpaceHomIso` and `InvertibleSheaf.zeroIdealSheaf`; finite locally free of rank `d` → §4.3(a) with `AdjoinRoot.powerBasis'`; base change → §4.3(a).

Downstream use: TwistedBundlesAndHermitianPencilsPartII §1.1(d)(iv), the characteristic polynomial, 3 clauses: finite locally free of rank `d` → §4.3(b) hypothesis; coefficients in `L^{⊗(d−i)}` → §4.3(b) gluing; `P_u(u) = 0` → §4.3(b) with `Matrix.aeval_self_charpoly`.

Downstream use: TwistedBundlesAndHermitianPencilsPartII §1.1(f) and (d)(v), the local isomorphism, 4 clauses: `q`, `q∘ν` of rank `d` → §4.3(c); `K`-points with distinct values → §4.3(c), read over one `K`-point (C02; the consumer's Convention (i) states it so); open `V ∋ s` → §4.3(c); Nakayama, equal rank and affine steps → the declarations of C01.

- Library declarations opened at the pins, 14: `Polynomial.zeroSchemeIsoAdjoinRoot`, `Polynomial.Monic.isFinite_zeroIdealSheaf`, `Polynomial.Monic.finrank_zeroIdealSheaf` (value `p.natDegree`, `[Nontrivial R]`) in `EffectiveCartierDivisor/AffineLine.lean`; `TauCeti.AlgebraicGeometry.InvertibleSheaf.zeroIdealSheaf` and `zeroIdealSheaf_pullbackSections` in `LineBundle/BaseIdeal/Basic.lean`; `totalSpace` (the linear scheme of the dual), `totalSpaceHomIso`, `FiniteLocallyFreeSheaf`, `linearSpec`, `relativeSpecEquiv`; Mathlib `AdjoinRoot.powerBasis'` (needs `g.Monic`), `Matrix.aeval_self_charpoly`, `Matrix.det_vandermonde`, and the two lemmas of C01.
- Source locators checked: 0; §4.3 cites no source, and no locator of the README is flagged unverified in the changed text.
- Cross-roadmap citations resolved: the consumer's citations of AlgebraicVectorBundles §4.3 read at this head against (a)–(c); each is covered.
- Automatic checks: all passed at this head. My runs: `depcheck: 131 roadmaps, 626 edges, 0 problem(s)`; `sections: 0 finding(s) against 8894460201b2 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the pull request) gives seven `declaration uses 'sorry'` warnings and nothing else. No declaration is added, so there was no one-tactic probe to run; §4.3 is a supplier section, not a headline of this roadmap, and the roadmap's sections carry no signature for it to add.
- Record and fingerprints: no unit's fingerprint changes; outside this folder the pull request changes only its own roadmap folder and its two other supplier folders. `metadata.toml` has `topic = "math.AG"` and `core = true`.
- Pull request text: it names "AlgebraicVectorBundles §4.3" among the sections added at the end of a layer, "nothing else in those folders changes"; the head agrees. The two other open pull requests that change this folder add no §4.3 and merge cleanly with this head.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations and FunctorOfPoints on main, and searched main and the pinned Tau Ceti for spectral covers and curves and for characteristic polynomials of sections; nothing shared. EndoscopicTransferAndUnitaryTraceComparison §3.8 (on main) uses the `GL_n` spectral curve over a curve as an interface item, a special case of §4.3(a) and no second owner; this roadmap owns §4.3.

Source independence: changed passages only; 5 passages of §4.3 (set-up, (a), (b), (c), route of (c)) compared with the docstrings of the pinned declarations they name and with the consumer's §1.1; nothing shared beyond formulas and standard names (the route of (c) and the consumer's route of (f) are the same author's argument in the same pull request). §4.3 cites no source, so there is no largest share; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §4.3(a)–(b) are the spectral covers of Beauville–Narasimhan–Ramanan (1989) over an arbitrary base, on which Hitchin-fibration work rests (Ngô, as used in EndoscopicTransferAndUnitaryTraceComparison §3.8); TwistedBundlesAndHermitianPencilsPartII §1.1 consumes §4.3. Rests on the README and the consumer's text.

Scope: mainstream mathematics — algebraic geometry. §4.3 restates spectral covers and characteristic polynomials of Beauville–Narasimhan–Ramanan, J. reine angew. Math. 398 (1989), 169–179 (venue verified on the MathDoc and IAS repository records; text not opened), over any base. Its local isomorphism criterion follows from Nakayama's lemma. No cited author matches the pull request's author.

## Not verifiable

- Beauville–Narasimhan–Ramanan (1989): venue from bibliographic records only, carried from the previous review; §4.3 does not cite it, so nothing in the roadmap depends on its text.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
