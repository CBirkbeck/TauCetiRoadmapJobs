# Review of HochschildHomologyAndHKR (pull request #6841 at 51f2e93)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 41 changed lines since `bca30b5`. The new Layer 10 (§§10.1–10.3), the two changed overview sentences, the consumer sentence and the new reference were checked statement by statement, against the cited preprint and against the pinned libraries. The mathematics of the three sections is correct, but there is one finding: §10.1 plans as new work, and in a narrowed form, the universal coefficient sequence that the pinned Tau Ceti already proves with its naturality. There are four small corrections and three format notes, none blocking, and one point of scope for the human reviewers.

## R01 (P2) — §10.1 plans as new work a sequence that the pinned Tau Ceti already proves, and states it in less generality

§10.1 (README line 1980) asks an implementer to "Construct the first and connecting maps, prove exactness by the short exact sequence of complexes for a uniformizer followed by flat extension κ→k", for a complex of finite projective modules over a discrete valuation ring and a field `k` over the residue field. An implementer following it would rebuild a theorem of the library, and a reader would take the three restrictions (discrete valuation ring, finite, `k` a field over `κ`) for hypotheses the sequence needs.

The pinned Tau Ceti has `CochainComplex.homologyKunnethShortComplex_shortExact` (`TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Cochain.lean`): for cochain complexes `K`, `L` of modules over any commutative ring, `L` with projective cycles and projective quotients `L^q/Z^q`, the sequence `0 → ⨁ Hᵖ(K) ⊗ H^q(L) → Hⁿ(K ⊗ L) → ⨁_{p+q=n+1} Tor₁(Hᵖ(K), H^q(L)) → 0` is exact, with `Tor₁` Mathlib's `CategoryTheory.Tor`. The two projectivity hypotheses are instances for every complex of projective modules over a principal ideal domain (`HomologicalComplex.free_cycles_of_isPrincipalIdealRing`, `HomologicalComplex.free_cokernel_iCycles_of_isPrincipalIdealRing`, in `TauCeti/Algebra/Homology/PrincipalIdealRing.lean`), and the maps are natural (`HomologicalComplex.homologyToTor_naturality`). With `K` the module `k` in degree zero and `L = C` this is the sequence of §10.1, for every principal ideal domain, every coefficient module and no finiteness; KhovanovHomology §5.2 on `main` obtains its integral case in exactly this way. The source itself remarks, in the proof of its Proposition 3.3, that the sequence is a reindexed Künneth formula.

The smallest repair: state in §10.1 that the sequence and its naturality are Tau Ceti's, naming these declarations in the `*Needs:*` line (and under "From Tau Ceti" in the supplier contracts), and keep as targets only what the library lacks: the passage from an `ℕ`-indexed complex and the `k`-linearity of the three maps; the identification of `Tor₁ᴰ(H, k)` with `H[ϖ] ⊗_κ k`; compatibility with internal gradings and commuting projectors; and the application to the normalised scalar cochains of a finite projective augmented `D`-algebra with the base-change isomorphism of their terms. The Check stays as it is.

## C01 — The `*Needs:*` line of §10.3 names Mathlib's `CategoryTheory.Tor`, which does not exist over the algebra `B`

The route of §10.3 (line 2000) uses `Tor₂` of `k` over `B = T(V)/J`, which is noncommutative as soon as `dim V ≥ 2`. Mathlib's `CategoryTheory.Tor` (`Mathlib/CategoryTheory/Monoidal/Tor.lean`) is defined for a monoidal abelian category, so for `ModuleCat` of a commutative ring only; the supplier contracts of this README already say so ("Mathlib's monoidal `Tor` does not apply to a noncommutative `Aᵉ`"), and §4.5 builds `Tor` over `Aᵉ` only. An implementer has no `Tor` over `B` to use. The statement does not need one: `HH²(B,k) ≅ Ext²_B(k,k)` through §§4.2–4.4 and the bar resolution tensored over `B` with `k`, then `Ext²_B(k,k) ≅ Ext¹_B(B₊,k) ≅ Hom_B(Z,k) = (Z/B₊Z)*` by the same two exact sequences, with Mathlib's `CategoryTheory.Abelian.Ext` in `ModuleCat B`. Either name `Ext` in place of `Tor` in the `*Needs:*` line, or say that `Tor` over `B` is constructed as in §4.5.

## C02 — The new reference locates its results by labels of the TeX source, which a reader of the paper cannot find

The entry (line 2712) cites "original TeX `prop:relation-module`, `prop:base-change` and `eq:UCT`". In the arXiv version v1 these are Proposition 3.2 (the duality of §10.3), Proposition 3.3 (torsion-freeness of §10.2 and the sequence of §10.1) and equation (3.5), all in §3; I read them there, and they support the three sections (the paper states them for integral models of Nichols algebras and notes after Proposition 3.1 that the arguments hold for finite projective models generated in degree one). Cite those numbers, and put them at the claims in §§10.1–10.3, which carry no locator.

## C03 — The overview announces a description of Layer 10 that the README does not give

The summary now ends "Layer 10 adds … The next section describes each layer", but "How to read the build" stops at Layer 9, and the list "This roadmap owns" in the scope section and the supplier contracts (Mathlib's discrete valuation rings, Dedekind domains, tensor algebras) do not mention Layer 10 either. One sentence for Layer 10 in each of the first two, and the Mathlib notions under "From Mathlib", would make the overview true.

## C04 — The consumer sentence names §4.4, which the consumer does not cite

"ArithmeticNicholsRigidity consumes §§1.2, 2.2, 4.4 and 10.1–10.3" (line 2006). At this head the `*Needs:*` lines of ArithmeticNicholsRigidity cite §§1.2, 2.2 and 10.1–10.3 only (its lines 76, 84, 92, 100), and its supplier paragraph says "Sections 1.2, 2.2 and 4.2–4.4". Make the two lists agree with what the consumer's sections use.

## N01 — Layer 10 departs from the Conventions in notation and spelling

`A` is the Dedekind base in §10.2 while the Conventions fix `A` as the algebra and `k` as the base ring; "scalar-coefficient cochains" (coefficients in the base ring through the augmentation) and `HH²_D(B_D,D)` are used in §§10.1–10.2 before the phrase is explained in §10.3; the layer writes "normalized" where the README writes "normalised"; its paragraphs are single unwrapped lines.

## N02 — Two Checks would pin the hypotheses of §§10.2 and 10.3

For §10.3, `V = k·x` and `J = (x)`: then `B = k` and `HH²(k,k) = 0`, while `J/(T₊J + JT₊)` is one-dimensional in degree one, so the hypothesis that `J` lies in degrees at least two is needed. For §10.2, `B = D ⊕ Dx ⊕ Dy` with `x² = ϖy` (`y` in degree two) is not generated in degree one, and the dual of `x ⊗ x` is a 2-cocycle that is not a coboundary while `ϖ` times it is `−d¹(y*)`: `HH²` has torsion.

## N03 — Untouched text: three lines of `Suggested.lean` exceed 100 characters

Lines 19, 101 and 264, as in the previous review; the pull request does not touch the file.

## Verified sound

Previous review (of another pull request's head, 07afb86): no finding. Its format note on line lengths is N03 above; its question on Loday98 Theorem 3.4.4 concerns untouched text of §9.1 and is not affected by this change.

| Statement | Instances | Values computed (left / right) | Result |
|---|---|---|---|
| §10.1 sequence `0 → Hⁿ(C)⊗k → Hⁿ(C⊗k) → Tor₁(Hⁿ⁺¹(C),k) → 0` | `C = (D →ϖ D)` in degrees n, n+1; `C = D` in one degree; general proof | First: `0 → 0 → κ → κ → 0`. Second: `k → k → 0`. General: `Z`, `B` torsion-free hence flat over a PID; long exact sequence | true; holds for any PID, flat terms, any module (R01) |
| §10.1 Check | same two-term complex | `Hⁿ = 0`, `Hⁿ⁺¹ = κ`, reduced differential 0, `Hⁿ(C⊗κ) = κ = Tor₁(κ,κ)` | true, and separates the sequence from a base-change isomorphism |
| §10.1 `Tor₁ᴰ(H,k) ≅ H[ϖ] ⊗_κ k` | `H = D/ϖ²`, `k = κ` | `Tor₁ = ker(ϖ on D/ϖ²) = ϖD/ϖ² ≅ κ`; right side `H[ϖ] = κ` | true |
| §10.2 `HH²_D(B_D,D)` torsion-free | `B = D[x]/(x²)`; `x² = ϖy` non-example | `d¹ = −μ*`; `μ : B₊⊗B₊ → B_{≥2}` onto a projective, so `im d¹` a summand. First: all `d = 0`, `HH² = D`. Non-example: `ϖ·(x⊗x)* = −d¹(y*)`, torsion | true; "generated in degree one" is needed and present |
| §10.2 finite torsion support | `A = ℤ`, torsion `ℤ/6` | finitely generated torsion module over a Dedekind domain: support `{2,3}`, residue characteristics `{2,3}` | true |
| §10.3 `HH²(B,k)_n ≅ (J/(T₊J+JT₊))_n*` | `B = k[x]/(x²)`; `B = T(V)`; `J = (x)` non-example | `J = (x²)`: right side `k` in degree 2; `Ext²_B(k,k) = k` in degree 2. `J = 0`: both 0. Non-example: `0` against `k` | true under the stated hypothesis |
| §10.3 `Z ≅ J/JT₊` | general | `T ⊗ V = T₊`, `J ⊗ V = JV = JT₊` since `JT = J`; kernel of `T₊/JT₊ → T₊/J` is `J/JT₊` | true |
| Consumer sentence (line 2006) | ArithmeticNicholsRigidity at this head | its `*Needs:*`: §§1.2, 2.2, 10.1–10.3; sentence: §§1.2, 2.2, 4.4, 10.1–10.3 | differs in §4.4 (C04) |
| Description against head | §§10.1–10.3 added; no id renumbered | 9 layers of the merge base all present with their titles; 1 layer added; no Lean declaration changed | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | ArithmeticNicholsRigidity (as consumer) | yes, added by this pull request | yes, except §4.4 | C04; no changed `*Needs:*` line cites another roadmap |

- Source locators checked against the text: 3 (Xiong, arXiv:2610.25242v1, Propositions 3.2 and 3.3 and equation (3.5); Xiong26 lines 415–481). The seeded sample (§§1.3 … 9.2) lies wholly in untouched text that the change does not affect; no locator is flagged as unverified.
- Library declarations opened at the pin: `CochainComplex.homologyKunnethShortComplex_shortExact` and `CochainComplex.homologyToTor` (`TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Cochain.lean`), `HomologicalComplex.homologyKunnethShortComplex_shortExact` and `HomologicalComplex.homologyToTor_naturality` (`…/Kunneth/Sequence/Basic.lean`), the freeness instances of `TauCeti/Algebra/Homology/PrincipalIdealRing.lean`, `CategoryTheory.Tor` (`Mathlib/CategoryTheory/Monoidal/Tor.lean`).
- Record: the 9 layers of the README at the merge base keep their ids and titles; no item removed; Layer 10 is new.
- Cross-roadmap citations resolved: ArithmeticNicholsRigidity (this pull request), KhovanovHomology §5.2 and DGAInfinity Layer 11 on `main` (for ownership).
- Files changed outside the folder: only the pull request's own other roadmap folders.
- Dependency check: `depcheck: 37 roadmaps, 134 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/HochschildHomologyAndHKR/Suggested.lean`: `sorry` warnings only; the file is unchanged, so its signatures and the one-tactic probe stand. Layer 10 adds no headline theorem to the summary's list and no Lean declaration.
- Downstream use (incremental review; the consumer's use only): ArithmeticNicholsRigidity §2.2, 3 clauses: torsion-freeness of `HH²_D` → §10.2; the sequence over `k/κ` → §10.1 (Tau Ceti, R01); `Rel(V)* ≅ HH²(B,k)` → §10.3.

Overlap check: read DGAInfinity, DerivedModuleAlgebra, NoncommutativeGeometry; nothing of Layer 10 shared (DGAInfinity Layer 11 owns quadratic and derived Koszul duality, not the degree-two duality with minimal relations); the universal coefficient sequence is the pinned Tau Ceti's, which KhovanovHomology §5.2 cites for `ℤ` (R01). CharacterTheory §4.7 is added by two open pull requests; the second to merge renumbers its addition and its citations (not this folder).

Source independence: changed passages only: 3 passages compared with 1 source (Xiong, §3, Xiong26 lines 415–481), longest shared run 4 words, none copied; the route of §10.3 has the three steps of the proof of Proposition 3.2, which the mathematics forces; largest share Ginz05, 47 of 133 locators; Layer 10 compared with §3 of Xiong: order and grouping differ, independent.

Research link: Layer 10 states the Hochschild-cohomological inputs (Propositions 3.2–3.3) of Xiong (2026, arXiv preprint) on pre-Nichols algebras and generation of pointed Hopf algebras in characteristic p; Layers 1–9 rest on Hochschild–Kostant–Rosenberg (1962) and Antieau–Vezzosi (2020). Rests on the README's sources and the preprint, read.

## Not verifiable

- none in the changed passages (the preprint was read from arXiv).

## Source issues

- none

## For the human reviewers

- Scope: Layer 10 has one source, a single-author arXiv preprint (arXiv:2610.25242v1, 2026), not yet refereed; its Propositions 3.2–3.3 are standard homological algebra, which I rederived, but the layer exists for that preprint's programme.
