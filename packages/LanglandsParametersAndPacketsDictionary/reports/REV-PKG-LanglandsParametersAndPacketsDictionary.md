<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34373#issuecomment-7709524818 -->
Review (claude) of a6d98e7

Verdict: needs_changes

**Source independence:** 14 passages compared with 8 sources, none shared beyond formulas and definitions that can be written in one way (the longest, the definition of `Z¹(u → W, Z → G)`, about 14 words); largest share kaletha-rigid, 27 of about 140 locators; contents compared with kaletha-rigid: independent (§§1.6–1.8 follow its §§3–4 in the order their needs lines force, 1.7 on 1.6 and 1.8 on 1.7; the eight layers correspond to no run of its sections). Borel's text could not be read.

**Research link:** Layers 1, 4 and 5 are the vocabulary in which Kaletha (2016) states the refined local Langlands conjecture and Hansen–Kaletha–Weinstein (2022) the Kottwitz conjecture; Layer 7 is the parameter formalism of Arthur (2013) and Mok (2015). Rests on the README's Summary and Downstream consumers and on the sources read (kaletha-rigid §5.4, hkw-kottwitz §2, mok-unitary §2).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The bullet of §5.3 on the refined conjecture says that over `ℝ` it asks only for injective enhancements, and cites Kaletha's (1.1) "for rigid inner twists"; (1.1) is the statement for G alone, and for pure, extended pure and rigid inner twists the conjecture is a bijection over `ℝ` as well

   A reader who takes the bullet at its word (`packages/LanglandsParametersAndPacketsDictionary/README.md`, the bullet after the definition in §5.3, lines 865–867) will state the rigid or the pure form of the conjecture over `ℝ` with a merely injective map, which is not the conjecture and, over `ℝ`, not the theorem.

   How I know. Kaletha's (1.1) (*Rigid inner forms*, p. 1; `kaletha-rigid` lines 40–42) is the map `Π_φ^G → Irr(π₀(S_φ/Z(Ĝ)^Γ))` for the quasi-split group alone, "an injection (bijection if F is p-adic)": this is type (a) of §5.3. For rigid inner twists the expected statement is diagram (5.7), p. 41, whose top arrow is a bijection for every local field of characteristic 0 (`kaletha-rigid` lines 1986–1995), and §5.6, p. 46, proves for `F = ℝ` that all characters of `π₀(S⁺_φ)` are obtained (points 3 and 4, `kaletha-rigid` lines 2277–2281). For pure inner twists Gan–Gross–Prasad, §9, desideratum (2), p. 31, asks for a bijection `Π_φ → Irr(A_φ)` over every local field. For extended pure inner twists Kaletha, *Rigid inner forms vs isocrystals*, §4, p. 13, asks for a bijection onto `Irr(S♮_φ, [x_iso])`. The roadmap's own Check agrees: for `U(1)` of `ℂ/ℝ` (§1.2 and §1.8) there are two pure inner twists and `π₀(S_φ) = Ĝ^Γ = {±1}` has two characters, so type (b) is bijective there.

   Smallest change: replace the second sentence of the bullet by one that separates the types, for instance: "The refined local Langlands conjecture asks for a bijective enhancement of types (b), (c) and (d) over every local field for which the type is defined (Kaletha, *Rigid inner forms*, diagram (5.7), p. 41; *Rigid inner forms vs isocrystals*, §4, p. 13; Gan–Gross–Prasad, §9, p. 31), and of type (a) for a bijection over nonarchimedean F and an injection, which need not be surjective, over `ℝ` (Kaletha, *Rigid inner forms*, (1.1), p. 1)." Tested on the instance above: `U(1)` over `ℝ`, type (b), two members and two characters.

2. **F02** (P2) Part (ii) of the unit added to AutomorphicLFunctionsAndLocalFactors (§AL.4.1.3) asks for the meromorphic continuation to `ℂ` of the partial Asai functions and their nonvanishing at `s = 1`, names "Shahidi's, through the Langlands–Shahidi method" as the proof, and cites nothing that provides it

   Everything the roadmap says about unitary groups in §7.2 (the parity of a conjugate self-dual constituent, hence `Ψ(U_{E/F}(N))`) rests on the dichotomy (iii) of this unit, and (iii) is derived from (ii). An implementer of the unit finds for (ii) neither a supplier section nor a source that states it.

   How I know. The unit's needs line (`packages/LanglandsParametersAndPacketsDictionary/additions/conjugate-self-dual-cuspidal-sign.md`, last line) lists AL.4.1.1, AL.4.1.2, AL.3.3.8, AL.3.6.1, AL.3.6.3 and ReductiveGroupsPartII RG2.5.2. I read each on main: AL.4.1.1 defines the unramified factor; AL.4.1.2 gives absolute convergence in a half-plane and says in so many words that no continuation follows for an arbitrary representation of the L-group; AL.3.3.8 is the Jacquet–Shalika bound; AL.3.6.1 and AL.3.6.3 are about Rankin–Selberg functions. None states continuation or nonvanishing of an Asai function, and no roadmap on main has a section on the Langlands–Shahidi method for the Siegel Levi subgroup of a quasi-split unitary group (the three roadmaps that name the method use it for other groups; two roadmaps on main, TwistedAutomorphicDescents and GanGrossPrasadUnitaryGroups, ask AutomorphicLFunctionsAndLocalFactors for this same dichotomy and do not have it). The source line gives Mok, §2.5, pp. 35–36, "for the continuation and the nonvanishing at `s = 1`, which it takes from Shahidi". At that place (`mok-unitary` lines 1474–1492) Mok writes the factorization (2.5.9) for the Asai functions with all their local factors, as defined by Goldberg and Shahidi, and asserts in one clause, with a reference to Shahidi, that both are nonzero at `s = 1`. He does not state a continuation to `ℂ`, and he does not speak of the partial products `L^S`. So (ii) as written (partial functions, continuation to the whole plane) is supported by no locator the package gives; the README says as much in its supplier contract ("which are Shahidi's").

   Smallest change, either of two. (a) State (ii) as an imported theorem with its primary source: read Shahidi's nonvanishing theorem and the continuation of the partial functions in the constant term of the Siegel Eisenstein series at their own locators, record them in the consumer's README and in the manifest, cite them in the unit's source line, and say in the unit which earlier sections (Eisenstein series and constant terms) the proof would use or that it is taken from the source. (b) Weaken (ii) to what (iii) uses and what can then be sourced exactly: that both partial functions are meromorphic in a neighbourhood of `s = 1` and nonzero there; the passage from Mok's completed functions to the partial ones needs one more sentence (the omitted local factors are finite and nonzero at `s = 1`), with its own justification at ramified and archimedean places. Under either repair, parts (i) and (iii) and the three Checks stand as they are: I recomputed them (table below).

**Summary.** The package is careful and almost everything I computed or read at its locator holds, but two points must be repaired before it is accepted. A sentence of §5.3 misstates the refined local Langlands conjecture over `ℝ` and attributes the misstatement to a formula of Kaletha that is about something else; and part (ii) of the unit added to AutomorphicLFunctionsAndLocalFactors rests on a theorem of Shahidi that no cited section provides and that the cited pages of Mok do not state in the form claimed. There are also eight small corrections and two format notes, none blocking.

## C01 — The exact sequence (3.5) of Kaletha is on p. 13, not p. 12

In §1.7 (line 402) the inflation–restriction sequence is cited as "Kaletha, (3.5), p. 12". In the arXiv version the manifest pins, p. 12 ends with the first sentence of §3.3 and (3.5) stands on p. 13 (`kaletha-rigid` line 600, after the marker of p. 13). Write "(3.5), p. 13".

## C02 — In §5.3 the source of an enhancement of type (a) is not the set `Π_φ` that §5.2 defines

§5.2 defines `Π_φ` as the union of the packets over the classes of 𝒯; §5.3 then defines every enhancement as an injective map "from `Π_φ`", including type (a) "for G alone", where no 𝒯 is in play and the intended source is the packet `Π_φ(G*)` of the quasi-split group (the Check on the Klein-four parameter reads it so). Say "(a) from `Π_φ(G*)` to `Irr(S̄_φ)`".

## C03 — The parenthesis that describes Kaletha's functor `Ȳ_{+,tor}` in §1.8 is not its definition

§1.8 (line 432) glosses the functor as "from `X_*(S/Z)` modulo the augmentation of `X_*(S)` for maximal tori S, glued along conjugation". For a torus this is `Ȳ₊ = X_*(S/Z)/I·X_*(S)`, of which the functor is the torsion subgroup (equivalently the image of the kernel of the norm; Kaletha, §4.1 and Fact 4.1, p. 17); for a reductive group the coroot lattice `X_*(S_sc)` is divided out as well before the limit over maximal tori (p. 18). Since "Define" stands in front, either give these two clauses or say that the definition is Kaletha's of §4.1 and that the parenthesis is only a reminder.

## C04 — The locator given for the equivalence of §4.2 supports the definition of bounded parameters, not the equivalence

§4.2 states the third headline (essentially tempered exactly when a central twist is tempered) with "(Arthur, outline §1, p. 3; Borel, §10)". Arthur's p. 3 defines parameters of bounded image and nothing more (`arthur-endoscopic-classification`, p. 3); Borel's text is cited by locator alone. The proof route in the bullet below is the roadmap's own and I checked it (table). Attach the two citations to the definitions and say that the equivalence is proved here by the route given.

## C05 — The manifest entry for Arthur's book records the text of a 19-page outline; the monograph's §1.4, cited in §§7.1 and 7.2, was not read

The entry `arthur-endoscopic-classification` (`packages/LanglandsParametersAndPacketsDictionary/sources.toml`) carries the monograph's title and year and the status of a read text, and its locator field says that the monograph's §1.4 is cited "by locator alone". The two are different works. The README is honest about it ("read in the author's outline"), so this is bookkeeping: either the monograph's §1.4 citations are marked in the README as cited by locator alone, as Borel's are, or they are replaced by Mok §2.3 and the outline, which carry the same definitions and were read.

## C06 — Another open revision of ReductiveGroups adds a different section under the id 9D.10

The package adds "§9D.10 Inner twists over an arbitrary field" to ReductiveGroups, and main has no 9D.10 (its Layer 9D ends at 9D.9). The open revision of ReductiveGroups in pull request 3027 adds, at its head, a "§9D.10 Unitary groups of Hermitian spaces" (`TauCetiRoadmap/ReductiveGroups/README.md` at that head, line 6270). The second to merge renumbers its addition and its citations.

## C07 — "As in Deligne" in the Conventions names a work that neither the references nor the manifest record

The paragraph on the norm (line 64) says the convention is "as in Deligne, Gross–Reeder and Haines". Gross–Reeder (§2, p. 6) and Haines (§4, p. 9) I checked; no work of Deligne is in `## References` or in the manifest. Drop the name or add the reference with a locator.

## C08 — The parenthesis of Layer 1 on Corollary 5.4 could say that it departs from the source

§1.8 states that the left kernel of the pairing on `H¹(u → W, Z → G)` is the image of `H¹(F, G_sc)`, and gives `SU(2)` over `ℝ` as the instance. This is right and it contradicts the wording of the corollary it cites (see Source issues). One clause saying so would save the next reader the comparison.

## N01 — In §7.2 parities are words in one clause and signs in the next

"Symplectic for `Sp_{2n}(ℂ)`, orthogonal for `SO_N(ℂ)`, and `(−1)^{N−1}κ` for unitary groups" uses, without saying it, orthogonal `= +1` and symplectic `= −1`. Say it once.

## N02 — A few locators of the README are not in the manifest's locator field

Kaletha §§4.5–4.6 and the remark after Corollary 3.8 are cited in the README (§§1.7–1.8); the manifest's locator string for that work does not list them. Add them when the manifest is next touched.

## Questions for the author

- §2.1–§2.3 take the definitions of parabolic and Levi subgroups of the L-group and of relevance from Borel, §3, which nobody could read. The statements I could test (§2.2's classification, the two Checks, §2.3's descent) are correct by my own computation. Is there a second, readable source for the definition `P = N(P°)` with `pr(P) = W_F`, so that the layer does not rest on a waived text alone?
- ReductiveGroups §9D.10 (any field) and EndoscopicTransferAndUnitaryTraceComparison §1.6 (characteristic 0) will both define inner twists once the addition is on main. Which should a later roadmap in characteristic 0 cite? A sentence in the Scope section would settle it.

## Verified sound

**Elaboration.** `lake env lean` on `packages/LanglandsParametersAndPacketsDictionary/Suggested.lean` at the pins: exit code 0, no output (no warning, no `sorry`: the file declares nothing). The three imports exist at the pins. There is no declaration, so the one-tactic probe and the `#check` comparison have nothing to run on; no padding. No `set_option`, no sorry'd data.

**Headline theorems** (from the Summary): (1) Weil–Deligne form, §3.2; (2) cohomology of u, §1.6; (3) essential temperedness, §4.2. Each is named in the module docstring as not statable, with the missing carrier. I checked the reasons against the suppliers as they are: ReductiveGroupsPartII §§RG2.5.1–RG2.5.2 mark the dual group, its Galois action and the L-group "*Lean:* none (README-only)", and no roadmap's Lean file declares them; `TauCeti.NormTorus.diagonalRootsOfUnity` (`TauCeti/Algebra/AlgebraicGroup/NormTorus/Basic.lean`) is one level of u as an abstract group, without Galois action or transition maps. The `GLₙ` special cases of (1) and (3) are statable on `TauCeti.LocalWeilDeligneParameter` and `TauCeti.ClassFieldTheory.IsBoundedParameter`, and the docstring declines them as stand-ins, which is what the rule on weakened substitutes asks.

**Dependency check.** Output: `depcheck: 24 roadmaps, 108 edges, 0 problem(s)`. No UPWARD or CYCLE line. Every roadmap cited as a supplier is on main; none is on the list of roadmaps never to be cited.

**Library declarations opened at the pin** (all exist under the names the README uses): in `TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean`: `WeilGroup`, `weilToAbsolute`, `weilDegree` (degree 1 = arithmetic Frobenius lift, `weilDegree_eq_ofAdd_one_iff`), `ker_weilDegree`; in `.../WeilGroup/ArtinMap.lean`: `weilArtinMap`, `weilDegreeAbelianization_weilArtinMap` (degree of `Art(x)` = normalized valuation, as the Conventions say); `.../WeilGroup/Reciprocity.lean`: `localWeilArtinEquiv` (under `[CharZero K]`, as the README says); `.../WeilGroup/Archimedean/Basic.lean`: `WeilGroupReal`, `WeilGroupComplex`, `WeilGroupReal.j` (`j_sq : j² = includeComplex (−1)`), `includeComplex`, `normHom` (`z ↦ |z|²`, `j ↦ −1`); `.../WeilGroup/BoundedParameter.lean`: `IsBoundedParameter` (compact closure of the range), `WeilGroupReal.logNormUnipotent`; `TauCeti/RepresentationTheory/WeilDeligne/Basic.lean`: `WeilDeligneParameter` (field `conj_N : r w * N * r w⁻¹ = q ^ deg w • N`, the README's relation), `IsFrobeniusSemisimple` (elements of nonzero degree act semisimply; over `ℂ` with open kernel this equals the README's "every `ρ(w)` semisimple", inertia acting through a finite group); `.../WeilDeligne/Local/Basic.lean`: `LocalWeilDeligneParameter`; `.../WeilDeligne/Special.lean`: `WeilDeligneParameter.special` (weights `ω^i`); `TauCeti/Algebra/AlgebraicGroup/SpecialLinear/Basic.lean`: `SpecialLinear.coordinateHopfAlgebra`, `SpecialLinear.pointsMulEquiv`; `TauCeti/Algebra/AlgebraicGroup/Representation/JordanDecomposition/Basic.lean`: `HopfAlgebra.Point.jordanDecomposition`, `isSemisimple_isUnipotent_unique`; `TauCeti/Topology/Algebra/PointTopology/Basic.lean` and `Group.lean`: `instTopologicalSpaceWithConv`, `isTopologicalGroup`; `TauCeti/Topology/Algebra/Group/Profinite/ZHat/Basic.lean`: `zHat`. Mathlib: `SemidirectProduct`, `Matrix.SpecialLinearGroup`, `ContinuousMonoidHom`, `TopologicalAbelianization`, `continuousCohomology`.

**Backticked names of the roadmap's own:** none; the README writes its proposed names in prose, and every backticked identifier is a library declaration or a name of another roadmap (`LLevi`, `WeilLGroup`, `galoisActionOnPoints_finite`, `rec`, `recGL`, `HasWhittakerModel`, `IrrAdmissible`), each found where cited.

**Sampled sources** (15 targets; what I read at the locator):

- 0.2: Haines §4, p. 9: `val(Φ) = −1`, `|w| = q^{val w}`, `W_F ⋉ ℂ` with `wzw⁻¹ = |w|z`; Remark 4.0.2, p. 10. Agrees, including the sign.
- 0.4: Haines p. 9 (parameters respect Jordan decompositions) read; Borel §8 not readable.
- 1.1: Kaletha p. 2: an inner twist identifies the L-groups. Agrees.
- 1.7: Kaletha §3.2 (p. 12), Fact 3.4 and Proposition 3.5 (p. 13), Proposition 3.6 (pp. 13–14), Corollary 3.8 and the remark on `SL₂/ℝ` (p. 15), §5.1 and Fact 5.1 (p. 28). Agree; (3.5) is on p. 13 (C01).
- 2.1: Kaletha, proof of Lemma 5.7, p. 45 (standard Levi `M̂ ⋊ W_F`). Agrees. Borel §3 not readable.
- 2.2: Borel §3 only: not readable; the statement and both Checks recomputed (table).
- 2.4: Haines p. 9 (third condition of an admissible homomorphism); Kaletha §5.5, p. 44. Agree.
- 3.1: Haines p. 9; Gross–Reeder §3.2, pp. 14–15 (conditions 1–3; discreteness under the anisotropic-centre assumption, which the README records in §4.1). Agree.
- 3.3: Fargues–Scholze, Definition VIII.1.1, p. 278. Agrees.
- 5.1: Gan–Gross–Prasad §9, pp. 30–31 (generic characters by their stabilizer); Kaletha §5.4, p. 41. Agree.
- 5.2: Haines Conjecture 4.0.1, p. 9; Kaletha §5.4, pp. 41–42 (packet empty exactly when not relevant); GGP §9, p. 30. Agree.
- 5.3: Kaletha (1.1), p. 1, and (5.7), p. 41; Kaletha *isocrystals* §4, p. 13 (`S♮_φ` as the quotient by the image of `[S_φ ∩ Ĝ_sc]°`); GGP §§9–10, pp. 30–33. Definitions agree; the bullet on the conjecture does not (R01).
- 6.1: Arthur 1989, §4, printed pp. 24–26 ("we do not impose the usual condition that ψ be relevant", p. 25) and §6, pp. 37–38; Arthur outline §1, pp. 3–5 (`φ_ψ`, `Ψ⁺`); Mok §2.2, p. 10. Agree.
- 6.2: Arthur outline §1, pp. 2–4 (`O(2n)`-orbits, `S_ψ`); GGP §8, p. 26. Agree; the outline's §4 read in part.
- 7.3: Mok §2.3, pp. 18–19 (localization into `Ψ⁺_v`, split places with `ψ_w̄ = ψ_w^∨`); Arthur outline §2, p. 6. Agree.

Further locators read: Gross–Reeder §2, p. 6 (`|Fr| = q⁻¹`), Lemma 2.1, p. 9, Proposition 2.2, p. 10 (`ρ(Fr) = φ(Fr)φ(diag(q^{−1/2}, q^{1/2}))`, `N ∈ 𝔥(q⁻¹)`); Kaletha (3.2), (3.3), Theorem 3.1, the choice of ξ (pp. 10–11), §3.4 (pp. 15–16), §4.1 (pp. 16–18), Theorem 4.8 (p. 24), Lemmas 4.9–4.10 (pp. 25–26), Theorem 4.11 (p. 26), Proposition 5.3 (p. 33), Corollary 5.4 (p. 34), the `SL₂` example (p. 43); HKW §2.1–2.2 (pp. 9–10), §2.3 (p. 12); Kottwitz §1.3.3 (p. 3), §§2.3–2.7 (pp. 8–9), §10.2 (p. 46), Proposition 10.4 (p. 50), §11.5 (p. 53), §13.4 (p. 66), headings and first sentences; Mok (2.1.6), p. 8, (2.1.9), p. 9, §2.3, pp. 16–17, (2.3.6), p. 18, Definitions 2.4.3 and 2.4.5, Remarks 2.4.4 and 2.4.6, pp. 23–24, (2.5.9) and Theorem 2.5.4(a), pp. 35–36. Printed page numbers were read from the running heads (Arthur 1989: the scan's page k carries the printed number k + 11).

**Adversarial table.**

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, norm | `ℚ₃`, `x = 3`; `W_ℝ`: `2`, `j`, `j·2` | `deg Art(3) = v(3) = 1`, `‖Art(3)‖ = 3`, `\|3\|_F = 1/3`; `‖2‖ = N(2) = 4`, `‖j‖ = \|−1\| = 1`, `‖j·2‖ = 4` | holds | none |
| 0.2 `Ad(d(w))e = ‖w‖e` | `q = 3`, Fr arithmetic; opposite `d` | `diag(√3, 1/√3)·e·diag(1/√3, √3) = 3e`; opposite gives `e/3` | holds | none |
| 0.4 independence of K | kernel of `ᴸG_{K'} → ᴸG_K` | kernel `{(1, γ) : γ ∈ Gal(K'/K)}`, finite; a unipotent element of it has finite order, so is 1 | holds | none |
| 1.2 cocycle convention | `ψ⁻¹στ(ψ)` | `= Ad(z(σ))·σ(Ad z(τ)) = Ad(z(σ)σ(z(τ)))`, the stated convention | consistent | none |
| 1.2 Checks | `GL₂`, `SL₂`, `PGL₂` p-adic; `U(1)/ℝ` | `H¹ = 1, 1, ℤ/2`; `H¹(ℝ, U(1)) = ℝˣ/N(ℂˣ) = ℤ/2` | holds | none |
| 1.3 isomorphisms over `F̆` | `G_m/ℚ₃`, `b₁ = 1`, `b₂ = 4` | `v(4) = 0`, same class in `B(G_m) = ℤ`; `g ∈ F_n` would give `N(gσ(g)⁻¹) = 1 ≠ 4ⁿ` | holds; the negative control separates `F̆` from `F^nr` | none |
| 1.3 `σ(f) = f` | `f = ψ₂Ad(g)ψ₁⁻¹` | `σ(f) = ψ₂Ad(b₂σ(g)b₁⁻¹)ψ₁⁻¹ = ψ₂Ad(g)ψ₁⁻¹` | holds | none |
| 1.3 Check `SL₂` | `π₁(SL₂)_Γ` | `0`, one basic class, so `SL₁(D)` not extended pure | holds | none |
| 1.4 `B(ℝ, G_m)` | `ν(z) = z^m` | `x(j)σ(x(j)) = \|x(j)\|² > 0` must equal `ν(−1) = (−1)^m`: m even; classes `m = 2n ↔ n ∈ ℤ` | holds | none |
| 1.4 `GL₂/ℝ` | `ν(z) = zI`, `x(j) = J` | `J·J̄ = J² = −I = ν(−1)`; `J_b(ℝ) = {g : JḡJ⁻¹ = g} = ℍˣ` | holds | none |
| 1.6 `H²` of a level | `Λ = (ℤ/n[Γ_{E/F}])₀^Γ` | constants c with `[E:F]c = 0 mod n`: order `(n, [E:F])`; `ℝ`: 2 for n even; `ℂ`: `u = 1` | agrees with Theorem 3.1; `ℂ` case is the README's own and correct | none |
| 1.6 Check | `Hom(u, μ₂)^Γ`, F p-adic | `Hom(μ_n, μ₂) = ℤ/2` for n even, norm `= [E:F]·` kills it for `[E:F]` even: `ℤ/2` | holds | none |
| 1.7 Checks | `SL₂`, `Z = μ₂`: p-adic; `ℝ` | p-adic: 2 classes ≅ `H¹(F, PGL₂)`; `ℝ`: 1 over the split form, 2 over `SU(2)`, total 3 | holds (Corollary 3.8 and its remark) | none |
| 1.8 left kernel | `SU(2)/ℝ`, `Z = 1`; `SL₂/ℝ`, `Z = μ₂`; `U(1)/ℝ` | `H¹(ℝ, SU(2)) = ℝˣ/Nrd(ℍˣ) = ℤ/2`, `Z(PGL₂(ℂ)) = 1`: both classes pair trivially; 3 classes onto 2 characters of `μ₂` (`N(z) = z² = 1`); `Z(Ĝ)^Γ = {±1}`, norm image `zz⁻¹ = 1`, perfect | README right; source's corollary is not (Source issues) | C08 |
| 1.9 Checks | `GL₂`, slope 1/2; `PGL₂` | `κ = 1 ∈ ℤ` ↔ identity character of `ℂˣ`; `Z(SL₂(ℂ))^Γ = μ₂` | holds | none |
| 2.2 classification | P with `P° = P̂_J`, `(g, w) ∈ P` | `g·μ̂(w)(P̂_J)·g⁻¹ = P̂_J`, `μ̂(w)P̂_J = P̂_{wJ}` standard, so `wJ = J` and `g ∈ N(P̂_J) = P̂_J`; `U(3)`: stable J are `∅`, `{α₁, α₂}` | holds | none |
| 2.3 Checks | `D^×`, `GL₂` | split rank of `D^×` mod centre 0: no proper F-parabolic; Borel of `GL₂` rational | holds | none |
| 3.1 finiteness on inertia | cocycle c, `k ∈ ker` on `I'` | `c(xk) = c(x)·x(c(k)) = c(x)`; no small subgroups in `Ĝ(ℂ)` | holds | none |
| 3.2 map `φ ↦ (ρ, N)` | Gross–Reeder's Fr geometric | `d(Fr_geom) = diag(q^{−1/2}, q^{1/2})`: their formula; `Ad(ρ(w))N = ‖w‖N`, their `N ∈ 𝔥(q⁻¹)` at `Fr_geom` | conventions agree | none |
| 3.2 Checks | `GLₙ` principal; `q = 3`, `n = 2` | exponents `{(n−1)/2 − j}` = `{i − (n−1)/2}`, the twist of `special n`; `Ad(diag(√3, 1/√3))E₁₂ = 3E₁₂`; ExceptionalTheta §0.7's `r_LP(Fr) = diag(√3, 1/√3)`; LanglandsParameterStacks §1.13: `q^{−deg_geom}` | holds in all four | none |
| 4.1 `S♮` two forms | map `x ↦ x⁻¹Ad(φ(w))x` on the identity component of the preimage of `S_φ ∩ Ĝ_der` | continuous, values in a finite kernel, 1 at `x = 1`: constant 1 | holds | none |
| 4.1 Checks | `SL₂` Klein four; `GL₂`, `Z = μ₂`; `PGL₃`, `SL₃` principal | `S̄ = (ℤ/2)²`, `S⁺ = Q₈`, 4 + 1 representations; `GL₂/μ₂ ≅ PGL₂ × G_m`, `(g, t) ↦ gt` kernel `±(1, 1)`, `S⁺ = μ₂ × ℂˣ`, `π₀ = μ₂`; `μ₃`, then 1 | holds | none |
| 4.2 equivalence | `GL₁`; `χ‖·‖^s ⊕ χ‖·‖^{−s}`; a nonsplit torus | twist by `φ⁻¹`; ratio `‖·‖^{2s}` unbounded in `PGL₂`; `Ĝ_ad = 1` and `a = φ⁻¹`; route: positive part of the cocycle in `Ĝ/Ĝ_der` lifts through `X_*(Z°) ⊗ ℝ ≅ X_*(Ĝ/Ĝ_der) ⊗ ℝ`, and `Ĝ → Ĝ_ad × Ĝ/Ĝ_der` is proper on points | holds both ways | C04 (locator only) |
| 5.1 Check | `SL₂`: `ψ(ax)` under `diag(t, t⁻¹)` | `a ↦ t²a`; `Fˣ/Fˣ²` has 4, 2, 1 elements for p odd, `ℝ`, `ℂ` | holds | none |
| 5.3 bullet on the conjecture | `U(1)/ℝ` type (b); (5.7) over `ℝ` | 2 members, 2 characters; Kaletha §5.6 points 3–4: all characters occur | bullet false for (b)–(d) | R01 |
| 5.3 Check `GLₙ` | `S♮_φ`, `π₀(S⁺_φ)` | `S_φ` connected, `S♮_φ` a connected 1-dimensional quotient, so `Z(Ĝ) → S♮_φ` onto; `S⁺ = Ẑ·(S⁺)°` | holds | none |
| 6.1 Check | principal Arthur parameter of `GLₙ` | `φ_ψ = ⊕‖·‖^{(n−1)/2−j}`, invariant under inversion, so independent of the Frobenius convention; AutomorphicFormsOnReductiveGroups §2.5 gives `\|·\|^{1/2} ⊕ \|·\|^{−1/2}` for `GL₂(ℝ)` | holds | none |
| 6.2 Check | split `SO₂`, χ | classes of χ and `χ⁻¹` differ unless `χ² = 1`; one `O₂`-class | holds | none |
| 7.1 strings | exponents of `μ ⊠ ν_b` | `(b−1)/2 − j`, largest `e`, length `2e + 1 = b` | holds | none |
| 7.2 membership | `SO_{2n+1}`: `1 ⊠ ν_{2n}`; `(1 ⊠ ν_{2n−1}) ⊞ 1`; `Sp_{2n}`: `μ ⊞ μ^∨ ⊞ 1`; `SO₃`: `2(χ ⊠ ν₁)` | `(+)(−1)^{2n−1} = −`: symplectic, in; two orthogonal of multiplicity 1, out; `N = 2n + 1`, determinant `ω_μω_μ⁻¹ = 1`, in, not elliptic; orthogonal with even multiplicity, in | holds | none |
| 7.2 unitary parity | `N = 1`, `κ = +1` | `(−1)^{0}κ = +1`: conjugate orthogonal, `χ\|_{𝔸_F} = 1`, Mok's `Z⁺_E` | agrees with Mok Theorem 2.5.4(a) | N01 |
| AL.4.1.3 inert factor | `e_i ⊗ e_j ↦ ±α_j e_j ⊗ e_i` | diagonal: `1 ∓ α_iX`; pair block `[[0, ±α_i], [±α_j, 0]]`: `1 − α_iα_jX²`; product of the two signs `∏_{i,j}(1 − α_iα_jX²)` | holds | none |
| AL.4.1.3 Check 3 | `α = (2, 3)` | `(1−2X)(1−3X)(1−6X²)(1+2X)(1+3X)(1−6X²) = (1−4X²)(1−9X²)(1−6X²)²` | holds | none |
| AL.4.1.3 (iii) | orders at `s = 1` | each `≤ 0` by (ii), sum `−1` (AL.3.6.1, AL.3.6.3): one is `−1`, one 0; unramified factor nonzero since `\|α_i\| < q_v`, `\|a_ib_j\| < q_v` | follows from (ii) | R02 on (ii) |
| AL.4.1.3 Check 1 | `m = 1`, `χχ^c = 1` | inert: `(1 ∓ χ(ϖ_v)X)⁻¹`; split: `(1 − χ_w χ_w̄(ϖ)X)⁻¹`; `χ\|_{𝔸_F}` trivial on norms, so 1 or `ω_{E/F}` | holds | none |
| 9D.10 composition | `c_{η∘ψ}(σ)` | `ψ⁻¹η⁻¹σ(η)σ(ψ) = ψ⁻¹(c_η(σ))·c_ψ(σ)` | holds | none |
| 9D.10 quasi-split uniqueness | exact sequence `Aut(G*)(F) → Out(G*)(F) → H¹(F, G*_ad) → H¹(F, Aut G*)` | an F-pinning makes the first map onto, so the fibre over the base point is a point | holds | none |
| 9D.10 test in characteristic p | `SL_p`, `diag(t, 1, …, 1)`, `t ∉ F^p` | a scalar s with `s^p t = 1` would give `t ∈ F^p` | holds | none |

**Supplier citations** (every item of a needs line that cites another roadmap, resolved on main; "read" means I read the statement, "heading" that I read the heading and searched the section for what is used).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ClassFieldTheory Layer 9 | yes | yes | heading: the local Weil group |
| 0.3 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | read: `Ĝ` over `ℤ`, pinned action with finite image |
| 0.3 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | read: Galois, finite and Weil forms, `WeilLGroup` |
| 0.4 | ReductiveGroups §4.1 | yes | yes | heading: Jordan decomposition |
| 1.1 | ReductiveGroups §9D.10 | in the package's addition | yes | read: the unit states all five clauses of the contract |
| 1.1 | ReductiveGroups §7.2 | yes | yes | read: absolute root datum with Galois action |
| 1.1 | ReductiveGroupsPartII §RG2.5.1, §RG2.5.2 | yes | yes | read: *dual-based-root-datum*, *l-group-change-of-pinning* |
| 1.2 | EndoscopicTransferAndUnitaryTraceComparison §1.1 | yes | yes | read: `H¹(Γ, H)` for profinite Γ and discrete H, with twisting; no characteristic hypothesis on this part |
| 1.2 | ReductiveGroups §9D.10 | addition | yes | as above |
| 1.3 | BunGAndNewtonStrata §0.6, §1.11, §1.12, §1.13, §1.18, §1.44 | yes | yes | read: `B(G)` on `G(F̆)`, `B(G)_basic ≅ π₁(G)_Γ`, decent representatives, `J_b`, basic classes, connected centre; any characteristic |
| 1.3 | ReductiveGroupsPartII §RG2.1.1 | yes | yes | read: `H¹(L, H) = 1` for L henselian with algebraically closed residue field, any characteristic |
| 1.4 | EndoscopicTransferAndUnitaryTraceComparison §1.1, §1.2 | yes | yes | read: local Tate–Nakayama, archimedean included |
| 1.4 | ReductiveGroupsPartII §RG2.1.5 | yes | yes | heading: `π₁` |
| 1.4 | ReductiveGroups §4.3 | yes | yes | heading: tori |
| 1.6 | ArithmeticGaloisDuality §R02.1.2, §R02.1.5, §R02.4.2 | yes | yes | heading and search: cochains into inverse limits; extensions and `H²`, unbalanced products; local terms with archimedean places |
| 1.6 | ClassFieldTheory Layers 5 and 8 | yes | yes | heading: local invariant and duality; local existence |
| 1.6 | ProfiniteCohomology Layer 7 | yes | yes | heading: Shapiro's lemma |
| 1.6 | ReductiveGroups §9D.1 | yes | yes | heading: groups of multiplicative type |
| 1.7 | EndoscopicTransferAndUnitaryTraceComparison §1.1, §1.9, §1.11 | yes | yes | read; characteristic 0, as §1.7 assumes |
| 1.7 | ReductiveGroups §9D.10 | addition | yes | as above |
| 1.8 | EndoscopicTransferAndUnitaryTraceComparison §1.2, §1.9, §1.11 | yes | yes | read: §1.11 gives the real fibre and image of Kottwitz's map, which §1.8 uses |
| 1.8 | ArithmeticGaloisDuality §R02.1.5 | yes | yes | heading and search |
| 1.8 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | read: *dual-centre-and-fundamental-group*, *dual-isogenies-and-products* (1) |
| 1.9 | BunGAndNewtonStrata §1.11, §1.18 | yes | yes | read |
| 1.9 | EndoscopicTransferAndUnitaryTraceComparison §1.11 | yes | yes | read |
| 1.9 | ReductiveGroupsPartII §RG2.5.2; ReductiveGroups §9D.1 | yes | yes | read: `X^*(Z(Ĝ)^I) = π₁(G)_I` |
| 2.1 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | read: *l-group-levi-subgroup*, `LLevi` |
| 2.1 | ReductiveGroups §7.3 | yes | yes | heading and search: parabolics, Levi decompositions |
| 2.2 | FlagVarieties §3.1, §3.2 | yes | yes | read: unique standard representative; pointwise self-normalization |
| 2.2 | ReductiveGroups §7.3; ReductiveGroupsPartII §RG2.5.1 | yes | yes | read: the action preserves `B̂` and the pinning |
| 2.3 | FlagVarieties §2.2, §3.1 | yes | yes | read |
| 2.3 | ReductiveGroups §7.1, §7.2, §7.3 | yes | yes | heading and search: conjugacy of Borel pairs; Galois action; `P_G(λ)` |
| 2.3 | ModularCurves §0.5 | yes | yes | heading and search: effective descent |
| 3.1, 3.3 | LanglandsParameterStacks §0.1 | yes | yes | read: the section equivalence |
| 3.2 | NilpotentOrbits Layer 2 | yes | yes | heading and search: Jacobson–Morozov, conjugacy of triples |
| 3.3 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | read: coefficient maps |
| 4.1 | ReductiveGroups §§3.1, 3.3, 3.5 | yes | yes | headings: closed subgroups, quotients, component group |
| 4.1, 4.2 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | read |
| 4.2 | ReductiveGroups §4.3 | yes | yes | heading |
| 5.1 | SmoothRepresentationsOfLocalGroups SR.2.3 | yes | yes | read: *whittaker-functionals* |
| 5.1 | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | yes | yes | read: `HasWhittakerModel` on the globalizations of §2.7 |
| 5.1 | ReductiveGroupsPartII §RG2.1.2 | yes | yes | heading: root data in a group |
| 5.2 | SmoothRepresentationsOfLocalGroups SR.0.4; AutomorphicFormsOnReductiveGroups §2.4 | yes | yes | heading; read (`IrrAdmissible`) |
| 6.2 | ReductiveGroups §9B.6 | yes | yes | heading: orthogonal groups |
| 7.1 | AutomorphicFormsOnReductiveGroups §§3.2, 4.2 | yes | yes | headings |
| 7.1 | AutomorphicLFunctionsAndLocalFactors §AL.R.4, §AL.3.7.2 | yes | yes | read: unramified components almost everywhere determine the constituents with their twists |
| 7.2 | ModularityAndLanglandsExtensions §3.4 | yes | yes | read: exactly one of the two poles |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | in the package's addition | (i), (iii) yes; (ii) unsupported | R02 |
| 7.3 | SmoothRepresentationsOfLocalGroups SR.5.2 | yes | yes | read: `rec`, a uniformizer to arithmetic Frobenius, duals |
| 7.3 | AutomorphicFormsOnReductiveGroups §2.5 | yes | yes | read: `recGL` commutes with contragredients |
| 7.3 | EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e, §§11.0g–11.0h | yes | yes | read 11.0d–e; headings of 11.0g–h |
| ReductiveGroups §9D.10 (addition) | ReductiveGroups §§9D.3–9D.5, 9D.8, Layer 7 | yes | yes | read: existence and isomorphism theorems, centre, étale-local splitting, forms and the automorphism sheaf with its pinned splitting |
| ReductiveGroups §9D.10 (addition) | SchemeAndStackFoundations §§1.13–1.16; ModularCurves §0.5 | yes | yes | read 1.15–1.16: torsors, `innerForm`, `twistingBijection` |
| AL.4.1.3 (addition) | AL.4.1.1, AL.4.1.2, AL.3.3.8, AL.3.6.1, AL.3.6.3 | yes | for (i) and (iii) yes; none gives (ii) | R02 |
| AL.4.1.3 (addition) | ReductiveGroupsPartII RG2.5.2 | yes | yes | read |

**The two additions as supplier sections.** Both carry the next free id of their layer or group on main (9D.9 and AL.4.1.2 are the last units; neither README mentions 9D.10 or AL.4.1.3), are written in the supplier's form (a `###` heading with prose, tests and a needs line; a `####` heading with hypotheses, Checks, source and needs lines), carry no record line and no gap. Neither statement exists on main or at an open head in the generality needed: inner twists are stated in EndoscopicTransferAndUnitaryTraceComparison §1.6 in characteristic 0 only, and no roadmap states the Asai dichotomy. 9D.10 has no source line and its route is visible and correct (table). AL.4.1.3 is R02.

**Duplication audit by object.** Weil groups, Artin map, Weil–Deligne parameters of `GLₙ`, boundedness, Jordan decomposition, point topology: Tau Ceti's, cited and not restated. Dual group and L-group: ReductiveGroupsPartII, cited. Nonabelian `H¹`, Tate–Nakayama, Kottwitz's map: EndoscopicTransferAndUnitaryTraceComparison, cited. `B(G)` for nonarchimedean fields: BunGAndNewtonStrata, cited; the archimedean `B(F, G)` of §1.4 is stated nowhere else. Crossed cocycles and ℓ-adic parameters: LanglandsParameterStacks, cited and compared. The narrower forms on main (complex parameters of split groups and raw and fixed-split component groups in ExceptionalThetaCorrespondencesForG2 §§0.7–0.8; `(ϱ, χ_ϱ)` and discrete global parameters in ModularityAndLanglandsExtensions §§3.8, 3.13; the unitary packets of EndoscopicTransferAndUnitaryTraceComparison §§11.2–11.4, which use "extended pure inner twist", `S♮_φ` and relevance without defining them in general) are each compared in a Check that I recomputed. Ownership against the open pull requests was checked through their heads for the objects above; no open head defines rigid or extended pure inner twists, the four component groups, enhancements or the archimedean Kottwitz set.

Overlap check: read LocalLanglandsCorrespondenceForG2, ExcursionOperatorsAndSpectralActionPartII, EndoscopicTransferAndUnitaryTraceComparison, GanGrossPrasadUnitaryGroups; complex parameters of split groups over p-adic fields: ExceptionalThetaCorrespondencesForG2 §0.7 owns the split case, this roadmap the general one with an agreement Check; inner twists in characteristic 0: EndoscopicTransferAndUnitaryTraceComparison §1.6, over any field: ReductiveGroups §9D.10; `B(G)`, `J_b`: BunGAndNewtonStrata; unitary packets and pairings: EndoscopicTransferAndUnitaryTraceComparison §§11.2–11.4; nothing else shared.

**Completeness.** Eight layers, each with Examples and Dependencies; every target has a needs line and a locator or its own route; organisation by the mathematics (no layer named after a source). No machine path, pull-request number or process word in the README, the Lean file, the manifest or the additions.

Downstream use: the refined conjecture for a rigid inner twist (Kaletha's diagram (5.7), named in §5.3), 9 clauses: local field of characteristic 0 → Conventions; quasi-split `G*`, finite central Z → §1.7; Whittaker datum → §5.1; tempered φ → §§3.1, 4.2; `π₀(S⁺_φ)` → §4.1(d), ReductiveGroupsPartII §RG2.5.2; rigid inner twists and their classes → §1.7; `Irr(G_t(F))` → SR.0.4, AutomorphicFormsOnReductiveGroups §2.4; central character → §§1.8–1.9; bijective Whittaker-normalized enhancement → §§5.2–5.3 (after R01).

Downstream use: the datum of the Kottwitz conjecture for local shtuka spaces (Hansen–Kaletha–Weinstein §2.1, named under Downstream consumers), 6 clauses: basic b → §1.3, BunGAndNewtonStrata §1.18; `G_b` → BunGAndNewtonStrata §1.13; discrete φ → §4.1; `S_φ` → §4.1; `λ_b` → §1.9; `Irr(S_φ, λ_b)` → §5.3(c) with `S♮_φ = S_φ`.

Downstream use: a discrete global Arthur parameter of a quasi-split unitary group with its localizations (Mok §§2.3–2.4, named in Layer 7), 6 clauses: formal parameters → §7.1; conjugate self-duality → §7.1; sign of a constituent → §7.2 with AL.4.1.3 (R02); κ and the L-embedding → §7.2; ellipticity → §7.1; localization in `Ψ⁺` → §§7.3, 6.1.

Source independence: 14 passages compared with 8 sources, none shared beyond formulas and definitions that can be written in one way (the longest, the definition of `Z¹(u → W, Z → G)`, about 14 words); largest share kaletha-rigid, 27 of about 140 locators; contents compared with kaletha-rigid: independent (§§1.6–1.8 follow its §§3–4 in the order their needs lines force, 1.7 on 1.6 and 1.8 on 1.7; the eight layers correspond to no run of its sections). Borel's text could not be read.

Research link: Layers 1, 4 and 5 are the vocabulary in which Kaletha (2016) states the refined local Langlands conjecture and Hansen–Kaletha–Weinstein (2022) the Kottwitz conjecture; Layer 7 is the parameter formalism of Arthur (2013) and Mok (2015). Rests on the README's Summary and Downstream consumers and on the sources read (kaletha-rigid §5.4, hkw-kottwitz §2, mok-unitary §2).

## Not verifiable

- Borel, *Automorphic L-functions*, §§3, 8, 10: cited by locator alone (settled as waived). It is the only source of §2.2 and the first source of §§0.4, 2.1, 2.3, 2.4, 3.1 and 4.2. I checked those statements by computation and against Haines and Kaletha where they overlap, not against Borel.
- Arthur's monograph, §1.4 (cited in §§7.1 and 7.2): the text read under this key is the author's outline (C05).
- Dillery, Lust–Stevens, Jiang–Zhang: cited for scope and downstream use only; not in the sample, not opened.
- Kottwitz, Definition 10.2 and Proposition 10.4: located at the pages given; I read their statements only as far as the headings and first lines.
- The remaining supplier sections marked "heading" in the table were confirmed to exist and to treat the cited subject; I did not read them in full.

Automatic checks set aside as false positives: the lead that ReductiveGroups §9D.10 is defined only by an open revision, which would then have to merge first (the id cited is this package's own addition; the open revision's 9D.10 is a different section, see C06); the lead that AutomorphicLFunctionsAndLocalFactors has no AL.4.1.3 (it is the package's addition).

## Source issues

- **Error** in kaletha-rigid at Corollary 5.4, p. 34: the source says the pairing of `H¹(u → W, Z → G)` with `π₀(Z(Ĝ̄)⁺)` has trivial left kernel for every local field; it should be trivial on `H¹_sc`, or for p-adic F or tori, since for `SU(2)` over `ℝ` both classes pair trivially; affects a stated result.
- **Gap** in mok-unitary at §2.5, p. 36: the source says both Asai functions are nonzero at `s = 1` by a theorem of Shahidi, without locator or statement of which partial or completed function is meant; it should give the theorem and its hypotheses; affects the proof.

## For the human reviewers

- Licence: the manifest gives a University of Toronto address for Arthur's outline (`arthur-endoscopic-classification`), while the cached text's header names the Clay Mathematics Institute's copy of his collected works; the entry is classed as an author's page.
- Not tested: Borel's Corvallis article (waived) is the sole source of the definitions of Layer 2 (§§2.1–2.3); wording and arrangement were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a6d98e71a699f930230fd9772df13229a67d53a0", "job": "REV-PKG-LanglandsParametersAndPacketsDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
