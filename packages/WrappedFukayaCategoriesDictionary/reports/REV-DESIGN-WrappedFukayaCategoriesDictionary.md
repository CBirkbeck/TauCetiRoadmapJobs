<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35114#issuecomment-7734373221 -->
Review (claude) of 12e556b

Verdict: needs_changes

**Source independence:** 24 passages compared with 12 sources; none copied; the closest is the definition of an inclusion of sectors in §3.2, which shares nine consecutive words with GPS20 lines 432–433 in a one-line definition that the mathematics fixes; largest share GPS24a, 66 of 232 locators; contents compared with GPS24a (its Sections 1–13 run results, foundations, cobordisms, linking disks, exact triangle, products, Künneth, generation, stopped inclusions, sectorial hypersurfaces): independent, the layers run geometry at infinity, Weinstein structures, sectors, stops, gradings, the category, products, Lefschetz fibrations, then the sheaf strand.

**Research link:** the layers state the vocabulary of Ganatra–Pardon–Shende (2020, 2024) on wrapped Fukaya categories of sectors and their comparison with sheaves, Nadler–Shende (2020) on microsheaves and Côté–Kuo–Nadler–Shende (2022) on perverse microsheaves; rests on the README's cited remarks and on those texts, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) A Liouville manifold-with-boundary whose Liouville field is complete has that field tangent to the boundary everywhere, so the definition of §3.1 excludes the sectors the layer is about.

   In §3.1 (line 349) the Liouville field is required to be "complete, tangent to `∂X` outside a compact set". A reader who implements this gets a strictly smaller class than the source's, and the later steps that deform a sector "so that `Z` is tangent to the boundary" (§3.1, cited facts; §3.4, first step) become empty. On a manifold with boundary a vector field that is transverse to the boundary at one point has a trajectory that leaves the manifold in finite forward or backward time, so completeness forces tangency at every boundary point. Instance: `ℂ_(Re≥0)` with `λ = ½(x dy − y dx) + dg`, where `g` has compact support and equals `y` near the origin. The new Liouville field differs from the radial one by `±∂_x` near `0`, so it is transverse to `{x = 0}` there and not complete, while `I = y` is still a `½`-defining function (`Z I = ½ I` outside the support of `g`, `dI(∂_y) = 1`). This is a Liouville sector in the sense of GPS20 Definition 2.4 and is not one in the sense of §3.1. GPS20 §2.4 says so in terms: the field may fail to be tangent to `∂X` over a compact set and is then not required to be complete except at infinity (GPS20 line 402).

   The smallest change: delete "complete," and say that the forward flow is defined for all time outside a compact set, as the symplectization end already gives. The Check on `T*[0, ∞)` (line 383) keeps its argument, since it uses the end, not completeness.

2. **F02** (P2) In §3.4 the pulled-back defining functions form a sectorial pair only after the defining functions themselves are made linear everywhere, and the Check that is labelled "before the first step" is an example after it.

   The first step of §3.4 (line 438) deforms `X` and `Y` so that `Z` is tangent to the boundary, and the cited fact (line 444) says that after that step `I_X ∘ pr₁` and `I_Y ∘ pr₂` form a sectorial pair. The Check at line 449 takes `X = ℂ_(Re≥0)` with the radial field, which is tangent to the boundary at every point, and `I = y + g`; it computes `Z(I ∘ pr₁) − ½ I ∘ pr₁ = (Z_X g − ½ g)(x₀) ≠ 0` at points that go to infinity in `X × Y`. So the Check is an instance in which the first step has been done and the cited fact fails: the two statements of the section contradict each other. The sources agree with the Check. The proof of GPS20 Lemma 2.21, whose hypothesis is that both fields are everywhere tangent, says that `I_X + I_Y` may still fail to be linear at infinity and repairs it by a further modification (GPS20 lines 659–660). GPS24a Remark 12.13 asks for two things: `Z` tangent to the hypersurfaces everywhere, and `Z I_i = I_i` everywhere, both supplied by GPS24a Lemma 12.12 (GPS24a lines 4698–4737); Example 12.16 is for sectors straightened in that sense.

   The smallest change: let the first step read "straighten `X` and `Y`: deform them so that `Z` is tangent to the boundary and the defining function satisfies `Z I = α I` on all of its domain (GPS24a Lemma 12.12 and Remark 12.13; GPS20 Proposition 2.28 and Lemma 2.11 for the tangency)", state the cited fact for straightened factors, and relabel the Check "with `Z` tangent to the boundary but `I` linear only at infinity". Tested on the instance: `I = y + g` is not linear everywhere, so the corrected hypothesis excludes it.

3. **F03** (P2) The Check of §5.2 that a `ℤ`-graded Lagrangian is orientable is false: the zero section of the cotangent bundle of a Klein bottle is `ℤ`-graded for the vertical polarization.

   The Check at line 604 argues that the mod-2 reduction of the Maslov class is `w₁(TL)` and concludes that in the `ℤ`-graded setting the widening over FukayaTheory FK1.1 is "not orientability". An implementer who trusts it would add an orientability conclusion to §5.2 that the definition does not give. The roadmap's own §5.1 refutes it: its third Check (line 579) says that on `T*Q` the vertical distribution gives an `∞`-fold Maslov covering for which the zero section is gradable, with no hypothesis on `Q`; for `Q` a Klein bottle the zero section is graded and not orientable. The reason is in Sei00 Example 2.7: a two-fold Maslov covering is `𝓛^(or,ξ)` for a real line bundle `ξ` on `M`, and a grading for it is an orientation of `TL ⊗ ξ|_L`, not of `TL` (Sei00 lines 307–315). The reduction mod 2 of the class of §5.1 on `L` is therefore `w₁(TL) + w₁(ξ|_L)`; for the vertical polarization `ξ` is its determinant, which restricts to `det T*Q` on the zero section, and the sum vanishes for every `Q`. Sei00 Example 2.10 states the gradability of every Lagrangian transverse to the distribution (Sei00 lines 347–355).

   For the same reason the clause in the body at line 595, "allows non-orientable `L` when only `ℤ/2N`-gradings are used", does not say when non-orientable Lagrangians occur: they occur for every `N`, exactly when `w₁(TL) = w₁(ξ|_L)` with `ξ` nontrivial on `L`. The smallest change: replace the Check by "a graded Lagrangian carries an orientation of `TL ⊗ ξ|_L`, where `ξ` is the line bundle of the two-fold reduction of the Maslov covering (Sei00 Example 2.7); it is orientable when `ξ` is trivial, as for a covering that comes from a trivialization of `Λⁿ(TM, J)`, and the zero section of `T*Q` for non-orientable `Q` is graded for the vertical polarization", and let the clause at line 595 read "and allows non-orientable `L`".

4. **F04** (P2) "A closed subset stratified by finitely many isotropic submanifolds is mostly Lagrangian" is false unless the frontier of each stratum lies in strata of smaller dimension.

   §1.5 (line 211) makes this a target ("Prove this") without saying what "stratified" means, and under the reading the cited source uses (a decomposition into disjoint locally closed isotropic submanifolds, GPS24a line 366) the statement fails. The witness is in the source the section cites for its examples: GPS24a Example 1.9 takes a Legendrian `𝔣` and a second Legendrian in `Y ∖ 𝔣` accumulating at all points of `𝔣`; their union `𝔤` is closed and is a disjoint union of two locally closed Legendrian submanifolds, and it is not mostly Legendrian (GPS24a lines 392–393). A second instance, with the lower part: in `ℂ²` a Lagrangian plane together with an embedded curve in its complement that accumulates on a whole disc of the plane; the closure of the one-dimensional stratum contains a two-dimensional set, which by Sard's theorem is not in the smooth image of a manifold of dimension `< 2`.

   The smallest change: "A closed subset that is a finite disjoint union of isotropic submanifolds, the closure of each meeting the others only in those of strictly smaller dimension, is mostly Lagrangian". Then the union of the strata of dimension `< n` is closed, and each Lagrangian stratum is open in the union of the Lagrangian strata, so that union is a Lagrangian submanifold of the complement. Both instances violate the condition. Example 1.9's `𝔤` would make a good negative-control Check.

5. **F05** (P2) Three "Prove" items of §§9.4–9.5, and the third "fact proved" of the Summary, are deductions from cited facts that no target, supplier section or library declaration provides.

   The Summary (line 22) lists among the facts proved that the microstalk does not depend on the test function. In §9.5 the item (line 1038) derives this from Gui23 Proposition 1.4.1, which is Kashiwara–Schapira's Proposition 7.5.3, and marks that proposition "cited"; what is proved is the arithmetic of the shifts. I checked the arithmetic: with `(RΓ_(φ₁) F)_x ≃ (RΓ_(φ₀) F)_x[½(τ₀ − τ₁)]` the shift `½(τ₁ + n − d_p)` gives `(RΓ_(φ₀) F)_x[½(τ₀ + n − d_p)]`, as claimed. But the invariance itself is the theorem, and nobody owns it: no roadmap on main states KS Proposition 7.5.3 (Hyperfunctions Layer 3a has microfunctions, not microsupport, and the search over main and the open roadmaps finds no statement of microsupport or microstalks). Likewise the first item of §9.5 (line 1036), that the shift is an integer, uses the parity formula, and the second item of §9.4 (line 1005) uses alternation; both stand in §9.4 as "Cited facts" from KS90 §A.3, a text recorded as uncertified, so no reviewer has read the statement they rest on. An implementer of §9.5 is blocked on results the roadmap says it does not prove, and the Summary promises more than the layer delivers.

   The smallest change has two parts. Alternation and the parity congruence are finite-dimensional linear algebra of the kind §9.4 already proves (the Leray comparison): move them from "Cited facts" to the "Prove" list of §9.4, so that the integrality of the shift is owned. For the invariance, either make KS Proposition 7.5.3 a target of §9.5 with its hypotheses (`Λ` a smooth conic Lagrangian near `p`, `SS(F) ⊆ Λ` near `p`, both graphs transverse to `Λ` at `p`), or keep it cited, define the microstalk for a chosen test function, state the item as "for test functions `φ₀, φ₁` for which the isomorphism of Gui23 Proposition 1.4.1 holds, the two microstalks are isomorphic", and reword the Summary's third bullet so that it claims the normalisation (stalks on the zero section, `k` in degree 0 for `k_N`) and not the invariance. The cocycle identity can stay cited: nothing uses it.

6. **F06** (P2) The theorem of the first consumer, `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c` for a subanalytic closed isotropic `Λ`, has four clauses for which the design names no provider, and one of them has no owner on main.

   The Summary and the first line of "Downstream consumers" (line 1220) present this equivalence as the statement the vocabulary serves, and say its roadmap "consumes Layers 1–6 and 9–10". Written out from GPS24b Theorem 1.1 (GPS24b lines 269–274) its clauses are: a real analytic manifold `M`; a subanalytic closed isotropic subset `Λ ⊆ S*M`; `W(T*M, Λ)`; `Perf`; the opposite category; `Sh_Λ(M)`; its compact objects; an equivalence that sends linking disks to corepresentatives of microstalks. The design provides `W(X, 𝔣)` (§6.5), `Sh_Λ(M)` (§9.3), linking disks (§6.6), microstalks (§9.5) and stops (§4.1). It names nothing for `Perf`, for compact objects, or for "subanalytic", and the word "subanalytic" does not occur in it. The first two exist in its suppliers and are only uncited: DGAInfinity §5.5 (triangulated closure, perfect modules and compact objects) and EnhancedDerivedSheaves E0.8 (accessibility and presentability, with `κ`-compact objects). The third has no owner: RealAnalyticGeometry on main says in its opening that subanalytic sets are not part of that roadmap. A reader who sets out to state the consumer's theorem from this dictionary cannot write its hypothesis on `Λ`.

   The smallest change: in the consumer's line, add the two supplier sections for `Perf` and for compact objects (and list them under the supplier contracts), and either add to §1.5 the definition the theorem needs (a subanalytic subset of a real analytic manifold, and a closed subanalytic subset of `S*M` that is isotropic on its smooth locus, with the Check that a subanalytic closed isotropic subset is stratified by isotropic submanifolds with the frontier condition of R04) or say in "Scope and ownership" that subanalytic geometry is outside this roadmap, that no roadmap states it, and that the consuming roadmap must.

**Summary.** The design is a careful and largely correct dictionary: every supplier section it cites exists, every library name resolves at the pins, and nearly all of its computed witnesses check out. It needs changes for six points: the definition of a Liouville manifold-with-boundary asks for a complete Liouville field, which excludes the sectors it is meant to define; the product of sectors is stated with a step that its own Check refutes; a Check on orientability of graded Lagrangians is false; the statement on stratified isotropic sets lacks the frontier condition; three "Prove" items of the sheaf strand rest on cited facts nobody owns; and the first consumer's theorem has clauses with no provider. There are eight small corrections and two format notes, none blocking.

## C01 — GPS20 Lemma 3.37 does not compare the isotopy model of wrapped Floer cohomology with the Hamiltonian one.

§6.4 (line 733) cites AS10 §3 for the direct limit over slopes and says "GPS20 Lemma 3.37 compares the two". Lemma 3.37 (GPS20 lines 2205–2207) says that `HW(L, K)`, the direct limit over the cofinal sequence, is the cohomology of the morphism complex of `W`; it is attributed to Abouzaid–Seidel for its method. It is the statement the first Check of §6.5 needs (there cited as GPS24a Lemma 2.16). Cite it there, and in §6.4 either give the locator of a comparison of the two models or keep only "AS10 §3 defines it by Hamiltonians linear at infinity".

## C02 — The second item of §3.2 names no target domain, and applies only to sectors without boundary.

"The restriction of an inclusion to a Liouville domain whose completion is `X` satisfies `TauCeti.IsExactLiouvilleEmbedding`" (line 399): the library predicate has two domains, `W ⊆ M` and `W' ⊆ M'`, and asks that `φ` carry `W` into the interior of `W'` (the field `mapsTo_interior` in `TauCeti/Geometry/Symplectic/Liouville/Embedding.lean`). Say "for Liouville manifolds `X`, `X'`, a domain `X₀` with completion `X`, and any domain `X'₀` with completion `X'` whose interior contains `ι(X₀)`"; such a domain exists by flowing any domain of `X'` forward.

## C03 — GiP17 Definition 1.8 does not state the two-sided inequality, and the Check on `|z|⁴` calls a function Lyapunov that fails Eli18's condition (L1).

§2.1 (lines 244 and 259) attributes `dφ(Z) ≥ δ(|Z|² + |dφ|²)` to HS26 §2.3 and to GiP17 Definition 1.8. HS26 displays it (HS26, §2.3, in the definition of a Weinstein manifold). GiP17 Definition 1.8 says only "gradient-like" and displays no inequality. Cite HS26 for the inequality and GiP17 for the Weinstein domain. In the Check at line 274, `φ = |z|⁴` is called "a Lyapunov function for radial `Z`" and then shown to violate `dφ(Z) ≥ δ|Z|²`; that inequality is Eli18's (L1), which the body two paragraphs earlier gives as the meaning of Lyapunov. Say instead "increases along every nonconstant trajectory of `Z`".

## C04 — Sei01 §(5b) defines directed `A∞`-categories; the directed category of a collection of vanishing cycles is in §(6a), over `ℤ/2`.

§8.2 (lines 895 and 907) cites §(5b) for `Hom(T_i, T_k) = CF(V_i, V_k)`. §(5b) is the abstract notion (finite-dimensional `Hom` for `i < k`, the identity for `i = k`, zero for `i > k`; Sei01 lines 506–511); the Floer complexes enter in §(6a) (Sei01 lines 641–648). Sei01 works over `ℤ/2`, so "the ground ring" is that field there.

## C05 — The planned addition to DGAInfinity is placed in Layer 2 and states its equations through §4.1, which is in Layer 4.

The unit on functors with two entries (line 1397) defines the equations by the bar constructions "(§4.1)". A unit at the end of Layer 2 would then rest on a later layer of its own roadmap. Layer 2 already speaks of the tensor coalgebra `Tᶜ(sA)` and its coderivations without §4.1 (DGAInfinity §2.1 and §2.4), so the unit can say "the induced map `Tᶜ(sA) ⊠ Tᶜ(sB) → Tᶜ(sC)` of the suspended tensor coalgebras commutes with the coderivations" and need §§2.1–2.4 only. The same applies to the `*Needs:*` line of §7.1, which lists §4.1 for this reason alone.

## C06 — §10.3 gives the canonical grading/orientation datum and the complex microstalk by a locator only.

"The canonical grading/orientation datum of a stable quaternionic bundle is CKNS Definition 3.8" and "the complex microstalk is CKNS Corollary 1.3" (lines 1154–1158) tell a reader where to look, not what the object is. One sentence each would do: the datum is the null-homotopy of `X → BSp → BU → B(U/O) → τ_(≤2)` induced by the factorisation of `Sp → τ_(≤2)(U/O)` through `τ_(≤2)(Sp) = 0` (CKNS Lemma 3.7 and Definition 3.8); the microstalk is a functor `(μsh_X)_p → C` that is an equivalence, defined up to non-canonical isomorphism.

## C07 — GPS24a Remark 12.13 does not concern the exponent `α`.

§3.3 (line 422) says that Remark 12.13 "straightens the form so that `α = 1`". The remark asks for `Z` tangent to the hypersurfaces and `Z I_i = I_i` everywhere and refers to Lemma 12.12 for both. Definition 12.2 has `α = 1`; the common exponent `α` in §3.3 is this roadmap's extension (needed for its Check with `I_j = y_j`, which are `½`-linear). Say so, and see the second question below.

## C08 — The `*Needs:*` line of §6.5 omits the twisted complexes in which the cones of continuation elements live.

`W(X, 𝔣)` is "the quotient of `O` by the cones of `C`" (line 752), by GPS20 Definitions 3.10 and 3.17. A cone of a morphism of `O` is not an object of `O`: Definition 3.17 forms `C/cones(W)` with the cones as twisted complexes. The line cites DGAInfinity §§2.3 and 7.3 (quotients by full subcategories); add its Layer 5 section on twisted complexes.

## N01 — "The package adds them there" (lines 1276 and 1279) and "planned addition" (lines 828, 846, 855, 1092, 1119, 1213, 1350, 1397, 1438) describe the state of the work; once the two units exist the text should cite them by their section ids in DGAInfinity and EnhancedDerivedSheaves.

## N02 — In §2.2, line 290, the sentence that defines a coupled `(k, ℓ)`-handle is run on to the previous one without a line break, and the line is twice the length of the others.

## Questions for the author

- GPS24b Theorem 1.1 allows any real analytic `M`. For non-compact `M` the tautological form does not make `T*M` a Liouville manifold (§1.1, third Check), and Layer 6 defines `W` for stopped Liouville manifolds and sectors only. Which section defines `W(T*M, Λ)` when `M` is not compact: the open sectors of §3.1 with a definition of their wrapped category, or `M` as the interior of a compact manifold with boundary? I could not settle from GPS24b which the source uses in general, so this is a question and not part of R06.
- §3.3 allows a common exponent `α` for a sectorial collection. For one hypersurface GPS20 Lemma 2.5 shows that the exponent can be changed. Is there an argument for several hypersurfaces with the Poisson-commutation conditions, or should the cited Lemmas 12.1 and 12.4 be claimed for `α = 1` only?
- §9.5 applies the invariance at points of the zero section and for `Λ` smooth only near `p`. Gui23 Proposition 1.4.1 assumes `Λ` a closed conic Lagrangian submanifold of the complement of the zero section. GPS24b §4.4 supports the local form, including `ξ = 0`. Is the local statement the one in KS90 Proposition 7.5.3?

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions 1–2: `ι_Z ω = λ`, `ι_(X_H) ω = dH` | `ℂ`, `H = y` | `ι_Z(dx∧dy) = ½(x dy − y dx)`; `X_y = ∂_x`; GPS20 (2.1) gives `−∂_x` | true | none |
| Conventions 3: two cotangent models | `T*ℝ` | `ω(∂_p, ∂_q) = 1` for `dp∧dq`; library form is `−dλ_can = dq∧dp`; contact form `dx` at `p = 1`, `−dx` at `p = −1` | true | none |
| §1.3 `[Z, X_I] = (α − 1) X_I` | `ℂ`, `I = y`; `I = ǀzǀ²` | `Z y = ½ y`, `[Z, ∂_x] = −½ ∂_x`; `Z ǀzǀ² = ǀzǀ²`; general: `ι_([Z,X_I]) ω = L_Z dI − dI = (α − 1) dI` | true | none |
| §1.3 comparison with the library | `F = a r + b`, constant `c` | `r = e^τ`, `Z r = r`; `Z c = 0 ≠ α c` | true | none |
| §1.5 mostly Legendrian, `n = 1` | `{0} ∪ {1/k}`, arc, discrete set | lower part has dimension `< 0`, empty; a Legendrian submanifold of a 1-manifold is discrete | true | none |
| §1.5 stratified ⇒ mostly Lagrangian | GPS24a Example 1.9; curve accumulating on a disc in `ℂ²` | two disjoint Legendrian strata, union not mostly Legendrian; closure of a 1-dimensional stratum of dimension 2 | false as written | R04 |
| §2.1 gradient-like | `ℂⁿ`, `φ = ǀzǀ²` | `dφ(Z) = r²`, `ǀZǀ² = r²/4`, `ǀdφǀ² = 4r²`, so `δ ≤ 4/17` | true | none |
| §2.1 `T*S¹` example | `Z = ε sin θ ∂_θ + p(1 − ε cos θ)∂_p` | divergence `1`; `ι_Z ω = p dθ − ε d(p sin θ)`; `dφ(Z) = p²(1 − ε cos θ) + cε sin²θ`; indices `0` at `(0,0)`, `1` at `(π,0)`; unstable manifold `{θ = π}` | true | none |
| §2.1 skeleton mostly Lagrangian | flow line from an index-`n` zero to another zero | closure of a subcritical stable manifold then contains the critical one | true with the stated condition | none |
| §2.2 standard handle | `(ℝ², dx∧dy)`, `Z = 2x∂_x − y∂_y` | `λ = 2x dy + y dx`, `dλ = dx∧dy`, `dφ(Z) = 4x² + 2y²`; `−½ + 3/2 = 1` | true | none |
| §3.1 sector definition | half-plane, `I = y`; `T*[0,1]`; half-plane with `λ + dg` | `ω(∂_x, ∂_y) = 1`, `Z y = ½ y`; `ω(∂_q, −∂_p) = 1`, `d(−p)(−∂_p) = 1`; with `dg` the field is transverse at `0`, not complete | examples true; "complete" excludes a sector | R01 |
| §3.2 inclusions compose | `f + f′∘ι` | support compact since `ι` proper | true | C02 for the library comparison |
| §3.3 corner | `ℂ_(Re≥0)²`, `I_j = y_j` | `dI₁(∂_(y₂)) = 0`, `{y₁, y₂} = 0`, both `½`-linear | true for the README's common `α` | C07 |
| §3.4 product of sectors | half-plane, `I = y + g`, radial `Z` | `Z` tangent everywhere; `Z I − ½ I = ½(y g′ − g) ≠ 0` | the cited fact fails after the stated first step | R02 |
| §4.1 inclusions of stopped sectors | identity with `𝔣′ ⊆ 𝔣`; `(X, ∅) → (X, 𝔣)` | condition `𝔣′ ∩ (∂∞X)° ⊆ 𝔣`; second needs `𝔣 ⊆ ∅` | true; matches GPS24a line 262 | none |
| §4.2 relative skeleton | `ℂ`, one stop | closed ray; non-compact when `𝔣 ≠ ∅` | true | none |
| §4.3 product stop | both empty; `𝔤 = ∅`, `Y = ℂ`; `(ℂ, {±∞})` | `∅`; `𝔣 × {0}`; `(𝔠_X × {±∞}) ∪ (𝔣 × ℝ)`, GPS24a (1.9) | true; formula is GPS24a (1.5) | none |
| §5.1 existence of coverings | `N = 2`; `S²` | `2c₁ ≡ 0` mod 2; `2c₁ = 4`, zero mod 4, nonzero in `ℤ` | true | none |
| §5.2 torsor | `L = S¹` | `H⁰(S¹; ℤ) ⊕ H¹(S¹; ℤ/2) = ℤ ⊕ ℤ/2` | true | none |
| §5.2 "`ℤ`-graded ⇒ orientable" | zero section of `T*K`, `K` a Klein bottle | graded by Sei00 Example 2.10; `w₁(TK) ≠ 0`; relative class mod 2 is `w₁(TL) + w₁(ξǀ_L) = 0` | false | R03 |
| §6.3 direction of `c` | `a ∈ HF(L₀, K)`, `c ∈ HF(L₁, L₀)` | `m₂(a, c) = a ∘ c ∈ HF(L₁, K)`; concatenation in `HF(L′₁, L₀)` | true; GPS20 (3.43), GPS24a (2.25)–(2.26) | none |
| §6.5 direction of `Hom` in `O` | `L^(i) > K^(j)` | `O(L₀, L₁) = CF` for `L₀ > L₁`, GPS20 (3.52) | true | C08 |
| §8.2 `z³ − 3z` | critical values, fibre over `0` | `f(1) = −2`, `f(−1) = 2`; `{0, ±√3}`; `z³ − 3z + 2 = (z − 1)²(z + 2)`, cycles `{0, √3}`, `{−√3, 0}` | true | none |
| §9.1 sections with support | `k_ℝ`, `{0}`; `{x ≤ 0}`; `k_((0,∞))` | `fib(k → k²) = k[−1]`; `fib(k → k) = 0`; `fib(0 → k) = k[−1]` | true | none |
| §9.2 microsupport | `k_([0,∞))`, `k_((0,∞))` | `φ = x`: `k`; `φ = −x`: `0`; open: `k[−1]` at `φ = −x`; closed inward, open outward as Gui23 Example 1.2.3 (iii) | true | none |
| §9.4 inertia index | `φ = ∓x²/2`, `σ = dξ∧dx` | `q = ab + bc − ca`, eigenvalues `½, ½, −1`, `τ = +1`; `q = ab − bc − ca`, eigenvalues `1, −½, −½`, `τ = −1` | true | none |
| §9.4 Leray comparison | `(ℝe₀, ℝe₁, ℝ(e₀+e₁))` | `T(c e₁) = c e₀`, `½σ(c e₁, c e₀) = −c²/2`; library docstring gives `−c²/2` | true | none |
| §9.5 normalisation | `k_ℝ` at `(0,0)`; `k_([0,∞))` at `(0,ξ)`; `k_N` of codimension `c` | shifts `1` and `0` on `k[−1]` and `k`; `d_p = 1`, `τ = 0`, shift `0`; `τ = c − n`, `d_p = c`, shift `0`; Gui23 Example 1.4.5 gives shift `½c = 0 + ½n + ½(c − n)` | true; the sign of `σ` is confirmed by Gui23's `½c` | R05 for the ownership |
| §9.5 without `d_p` | `k_([0,∞))` at `(0,1)` | `½(0 + 1) = ½` | true | none |
| §10.1 `Pr^L` stalks | `U ↦ Sh(U)`, `U ↦ Sh(U^δ)` | limit along `j_*` is skyscrapers at `x`; both stalks `Sh(pt)`; global map `Sh(ℝ) → ∏ Sh(pt)` | true; NS20 Remark 6.1 | none |
| §10.2 `ℤ`-Maslov data | `C = D(ℤ)` | `Pic = ℤ × B(ℤ/2)`, `B²Pic = B²ℤ × B³(ℤ/2)` | true; GPS24b Remark 5.2 | none |
| §10.3–10.4 perverse normalisation | `k₀` on `ℂ`; line in `ℂ²` | `d_p = 2`, `ω⁻¹ = k[1]`, `[−1]` gives `k`; `μ_p(k_N[1]) = k[1]`, `[1][−2]` gives `k`; `k₀[1]` gives `k[1] ∉ C^(≥0)` | true; consistent with CKNS Definitions 6.8, 6.12 | C06 |
| Planned unit: functors with two entries | `k + l = 1`; one object | degree `1 − k − l = 0`; Lyu15 §0.25 for algebras | true | C05 |
| Planned unit: `Cat∞`-valued sheaves | `∅`; a point | value on `∅` terminal; `μsh^pre(∅) = 0` | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, §§1.1, 1.3, 3.1, 3.5, 8.1 | DGFloer §§6.0, 6.2, 6.3 | yes, on main | yes for §6.0 (`ι_X ω = df`, text opened); §§6.2, 6.3 by heading | |
| Conventions, §§1.2–1.4 | ContactGeometry §§2.2, 4.1, 4.3, 6.4, Layer 2 | yes, on main (under SymplecticGeometry) | yes: `ω = −dλ` at §§4.1, 4.3; §6.4 is the adapter to `ω = dλ_D` (text opened) | |
| §§2.2–2.3, 4.1, 5.3, 6.6, 8.1, 10.2–10.3 | ContactGeometry §§1.2, 3.2, 5.1, 5.3, 5.4, 5.6, Layers 4–5 | yes | headings match the use (Darboux, Legendrians, neighbourhood theorem, unit conormals); text not opened | |
| §§1.5, 5.1, 6.1, 8.1, 9.5 | CotangentLagrangian §§1.2, 2.2, 2.3 | yes, on main (under SymplecticGeometry) | headings match; text not opened | |
| §2.1 | HeegaardFloer §1.0a | yes | yes: invariant manifolds at hyperbolic zeros (text opened) | |
| §§6.1–6.3 | HeegaardFloer §§4.1, 5.1, 5.2 | yes | yes for §5.1: compact exact Lagrangians and "the proper cylindrical exact-pair sector with disjoint Legendrian ends" (text opened) | |
| §§5.2, 6.2–6.3, 6.5, 8.2 | FukayaTheory Conventions, FK1.1, FK2.1, FK2.1a, Layer 9 | yes, on main | yes: `ι_(X_H) ω = −dH`, inputs `(a_k, …, a_1)`, compact oriented supports with `b ∈ H²(X; ℤ/2)` (text opened) | |
| §6.2 | HamiltonianFloerOperations §2.2 | yes | heading matches | |
| §§6.5, 6.7, 7.1, 8.2 | DGAInfinity §§2.3, 2.4, 4.1, 7.3 | yes | yes for §§2.3, 2.4, 7.3 (text opened); §7.3 quotients by full subcategories | C05, C08 |
| §2.1 | MorseTheory §§1.2, 3.2; CerfTheory §3.1 | yes | headings match | |
| §§2.2, 3.5 | GeometricTopology §1.3; CerfTheory §3.2 | yes | headings match | |
| §§5.1–5.2, 10.2 | CharacteristicClasses §3.2; AlgebraicTopology §§8.8, 8.8c | yes | headings match | |
| Conventions, §§9.1, 10.1 | EnhancedDerivedSheaves E0.5, E1.3, E1.4, E2.7, Layer E2 | yes | yes: enhanced derived category of a small ringed site, stable; pullback and pushforward of ringed topoi; sheaves of spaces (text opened) | last unit of Layer E2 is E2.9 |
| Conventions, §9.1 | TopologicalSheafCohomology §0.1 | yes | heading "Constant-ring adapter" | |
| §10.1 | GeneralizedCohomology §2.11 | yes | yes: quotient `C/D` of a small stable category, universal property and mapping formula (text opened) | |
| §9.1 | Hyperfunctions §0.1 | yes | yes: supported cohomology of sheaves (text opened) | comparison only |
| §10.4 | EtaleDualityAndPerverseSheaves §2.1 | yes | heading "The abstract heart and its cohomology" | |

The direction check:

    candidate: WrappedFukayaCategoriesDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
    depcheck: 30 roadmaps, 123 edges, 0 problem(s)

No upward or cyclic edge. Every supplier is a roadmap on main.

## Verified sound

- Principles: no route-specific shortcut, no re-planned roadmap, no computational algorithm. The research theorems are cited remarks and are not planned again. The two units planned for suppliers go to roadmaps on main (DGAInfinity Layer 2, EnhancedDerivedSheaves Layer E2); neither is stated on main, in an open roadmap or on the board (searched by object: functors with two or several entries, bilinear `A∞`-functors; `Cat∞`-valued sheaves, sheaves of ∞-categories).
- Library names: all 36 Tau Ceti and Mathlib declarations of the supplier contracts opened at the pins, each in the file the README names. Among them: `sigPos` and `sigNeg` stand before `namespace QuadraticForm` in `Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`, as the README says; `TauCeti.CotangentBundle.symplecticForm` is `−dλ` (`symplecticForm_eq_neg_mextDeriv`); `TauCeti.IsLinearAtInfinity` is `F = a r + b` outside a compact set; `LinearMap.BilinForm.lerayForm` is `y ↦ ½ B(y, T y)` with `T y = −π₀ y`.
- Sampled targets (15): 1.3, 1.5, 2.1, 3.1, 3.2, 4.1, 4.3, 6.1, 6.4, 6.6, 8.1, 9.2, 9.3, 9.5, 10.2, each read against its sources at the locators. Sound as cited: 1.3, 3.2, 4.1, 4.3, 6.1, 6.6, 8.1, 9.2, 9.3, 10.2. With remarks: 1.5 (R04), 2.1 (C03), 3.1 (R01), 6.4 (C01), 9.5 (R05). The author flagged no locator as unverified.
- Further locators opened and found correct: GPS20 Examples 2.2, 2.3, 2.7, 2.15, 2.27, Definitions 2.10, 2.14, 2.17, 2.33, 3.22, 3.25, 3.34–3.36, 3.17, Lemmas 2.5, 2.11, 3.26, 3.27, Propositions 2.25, 2.28, Remarks 2.8, 2.16, 2.30, (2.1), (2.16)–(2.17); GPS24a (1.2)–(1.3), (1.5), (1.9), footnotes 1, 4, 5, Definitions 1.7, 2.25, 12.2, 12.14, Lemma-Definition 2.28, Lemma 7.2, Corollary 3.9, (5.4)–(5.5), §5.3, Remarks 12.3, 12.15; GPS24b §4.4 and (4.9), §5.3, Remark 5.2, Theorem 1.1; Gui23 Definition 1.2.1, Notation 1.2.2, Example 1.2.3, (1.4.1)–(1.4.4), Proposition 1.4.1, Example 1.4.5, Theorem 1.3.8, Remark 10.1.3, §1.1; NS20 §6, Remarks 6.1, 9.5, Lemma 9.1, Definitions 9.2, 9.4, 10.16, 10.18, Theorem 10.17; CKNS Definitions 1.4, 2.1, 2.3, 3.8, 4.23, 4.24, 6.7, 6.8, 6.12, Proposition 6.9, Theorem 4.22, footnote 6; Sei00 §2b, Lemmas 2.2, 2.3, Examples 2.7, 2.10; Sei01 §§(2a)–(2b), (5b); HS26 §2.3; GiP17 Definitions 1.8, 1.9, 6.3; Eli18 (L1); Lyu15 §0.25.
- Completeness: every layer has its dependencies; every section a `*Needs:*` line. Checks: 122 read; one false (R03), one mislabelled (R02), the rest true and each tests something. The organisation is the roadmap's own.
- Headline statements: (1) the skeleton of a Weinstein manifold, §2.1: sound, inputs §1.5 and HeegaardFloer §1.0a; (2) the inertia index as the signature of the Leray form, §9.4: sound, sign checked on two triples; (3) the microstalk: R05. A design has no Lean file; nothing was elaborated (this lane does not elaborate).
- Downstream use: GPS24b Theorem 1.1, 8 clauses: real analytic `M` → Mathlib manifolds; subanalytic closed isotropic `Λ` → none (R06); `W(T*M, Λ)` → §6.5 for `M` compact, see the first question otherwise; `Perf` → DGAInfinity §5.5, uncited (R06); opposite → DGAInfinity §2.3; `Sh_Λ(M)` → §9.3; compact objects → EnhancedDerivedSheaves E0.8, uncited (R06); linking disks and microstalks → §§6.6, 9.5.
- Downstream use: GPS24a Theorem 1.20 (stop removal), 6 clauses: stops `𝔣 ⊆ 𝔤` → §4.1; `𝔤 ∖ 𝔣` mostly Legendrian in `∂∞X ∖ 𝔣` → §1.5; pushforward → §6.7; quotient by a set of objects → DGAInfinity §7.3; linking disks → §6.6; the critical part → §1.5.
- Downstream use: CKNS Theorem 6.13 (perverse t-structure), 5 clauses: complex contact `V` of dimension `2n − 1` → §10.3; `μsh` of the symplectization with the canonical datum → §§10.2–10.3 (C06); complex analytic Lagrangian support → §10.4, by citation; the two subcategories → §10.4; t-structure and heart → EtaleDualityAndPerverseSheaves §2.1.
- Overlap check: read ContactGeometry, CotangentLagrangian, DGFloer (on main), and FukayaTheory, GaugeQuiltFieldTheory, SymplecticGeometry (open and on main); shared objects and owners: Liouville domains and completions → DGFloer §6.2 and Tau Ceti, cited; symplectization and collars → ContactGeometry §§4.1, 4.3, cited; compact branes and their Fukaya category → FukayaTheory, cited; Maslov covers appear in FukayaTheory's Conventions and GaugeQuiltFieldTheory as hypotheses on their own data, and the general notion of §5.1 is stated nowhere else. Sectors, stops, wrapped categories, Weinstein structures, microsupport, microstalks and microsheaves occur in no roadmap on main, no open roadmap and no package on the board.
- Source independence: 24 passages compared with 12 sources; none copied; the closest is the definition of an inclusion of sectors in §3.2, which shares nine consecutive words with GPS20 lines 432–433 in a one-line definition that the mathematics fixes; largest share GPS24a, 66 of 232 locators; contents compared with GPS24a (its Sections 1–13 run results, foundations, cobordisms, linking disks, exact triangle, products, Künneth, generation, stopped inclusions, sectorial hypersurfaces): independent, the layers run geometry at infinity, Weinstein structures, sectors, stops, gradings, the category, products, Lefschetz fibrations, then the sheaf strand.
- Research link: the layers state the vocabulary of Ganatra–Pardon–Shende (2020, 2024) on wrapped Fukaya categories of sectors and their comparison with sheaves, Nadler–Shende (2020) on microsheaves and Côté–Kuo–Nadler–Shende (2022) on perverse microsheaves; rests on the README's cited remarks and on those texts, which I read.

## Not verifiable

- KS90 (Kashiwara–Schapira, *Sheaves on manifolds*) is recorded as uncertified and was not read: Definition 5.1.2, Theorem 6.1.2, Proposition 7.5.3 and §A.3 are taken through Gui23, which restates the first three with those numbers. The alternation, cocycle and parity statements of §A.3 are restated by no text I read; I checked the parity formula only on the instances of the table.
- Syl19 Definitions 2.3 and 2.5 were located (Syl19 lines 253 and 281) but their statements were not compared with the sentence of §4.1; AS10 §3 was located by its heading only; GS26 §§1 and 8.3 were located by keyword only.
- Supplier sections marked "headings match" in the table were resolved by heading, not read in full.
- The publication data of the references (volumes and years of CKNS, GS26, HS26) were not checked.
- Automatic checks set aside as false positives: none.

## Source issues

- **Error** in HS26 at §2.3, the paragraph after the definition of a Weinstein manifold: the source says the ideal boundary of a Weinstein manifold is connected, with no condition on the dimension; it should be for dimension at least four, since the cotangent bundle of the circle has two boundary circles; affects nothing.
- **Misprint** in NS20 at §6, the definition of the presheaf and Remark 6.1: the source writes the kernel of the quotient as sheaves microsupported in the complement of the open set inside the base manifold; it should be the complement inside the cotangent bundle; affects nothing.

## For the human reviewers

- Not tested: KS90 is uncertified; the parity, alternation and cocycle properties of the inertia index (§9.4) and Proposition 7.5.3 (§9.5) were checked only through Gui23's restatements and on computed instances.
- Scope: the roadmap proves no research theorem by design; its targets are definitions and elementary facts, and the Floer-theoretic operations enter as hypotheses on data (README lines 9–10 and 646–650). Whether a dictionary of this kind is wanted is yours to decide.
- Licence: all fifteen read sources are arXiv copies recorded as open-repository; nothing reused beyond locators.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "12e556b3f152e1118c0dac6096506cddcb5afd7b", "job": "REV-DESIGN-WrappedFukayaCategoriesDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
