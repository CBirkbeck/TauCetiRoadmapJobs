# Review of HochschildHomologyAndHKR (pull request #6841 at e8d403a)

**Verdict:** needs changes

**Summary.** An incremental re-review: the folder is unchanged since `51f2e93` (the new commit only renumbers the CharacterTheory addition from §4.7 to §4.8 in two other folders), so the one finding of the previous review stands as it was: §10.1 plans as new work, and in a narrowed form, the universal coefficient sequence that the pinned Tau Ceti already proves with its naturality. The mathematics of §§10.1–10.3 is correct. There are five small corrections (four carried, one new on the description) and three format notes, none blocking, and one point of scope for the human reviewers.

## R01 (P2) — §10.1 plans as new work a sequence that the pinned Tau Ceti already proves, and states it in less generality

§10.1 (README line 1980) still asks an implementer to "Construct the first and connecting maps, prove exactness by the short exact sequence of complexes for a uniformizer followed by flat extension κ→k", for a complex of finite projective modules over a discrete valuation ring and a field `k` over the residue field. An implementer following it would rebuild a theorem of the library, and a reader would take the three restrictions (discrete valuation ring, finite, `k` a field over `κ`) for hypotheses the sequence needs.

The pinned Tau Ceti has `CochainComplex.homologyKunnethShortComplex_shortExact` (`TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Cochain.lean`): for cochain complexes `K`, `L` of modules over any commutative ring, `L` with projective cycles and projective quotients `L^q/Z^q`, the sequence `0 → ⨁ Hᵖ(K) ⊗ H^q(L) → Hⁿ(K ⊗ L) → ⨁_{p+q=n+1} Tor₁(Hᵖ(K), H^q(L)) → 0` is exact, with `Tor₁` Mathlib's `CategoryTheory.Tor`. The two projectivity hypotheses are instances for every complex of projective modules over a principal ideal domain (`HomologicalComplex.free_cycles_of_isPrincipalIdealRing`, `HomologicalComplex.free_cokernel_iCycles_of_isPrincipalIdealRing`, in `TauCeti/Algebra/Homology/PrincipalIdealRing.lean`), and the maps are natural (`HomologicalComplex.homologyToTor_naturality`, in `…/Kunneth/Sequence/Basic.lean`). With `K` the module `k` in degree zero and `L = C` this is the sequence of §10.1, for every principal ideal domain, every coefficient module and no finiteness; KhovanovHomology §5.2 on `main` obtains its integral case in exactly this way.

The smallest repair: state in §10.1 that the sequence and its naturality are Tau Ceti's, naming these declarations in the `*Needs:*` line (and under "From Tau Ceti" in the supplier contracts), and keep as targets only what the library lacks: the passage from an `ℕ`-indexed complex and the `k`-linearity of the three maps; the identification of `Tor₁ᴰ(H, k)` with `H[ϖ] ⊗_κ k`; compatibility with internal gradings and commuting projectors; and the application to the normalised scalar cochains of a finite projective augmented `D`-algebra with the base-change isomorphism of their terms. The Check stays as it is.

## C01 — The `*Needs:*` line of §10.3 names Mathlib's `CategoryTheory.Tor`, which does not exist over the algebra `B`

The route of §10.3 (line 2000) uses `Tor` of `k` over `B = T(V)/J`, which is noncommutative as soon as `dim V ≥ 2`. Mathlib's `CategoryTheory.Tor` (`Mathlib/CategoryTheory/Monoidal/Tor.lean`) is defined for a monoidal abelian category, so for modules over a commutative ring only; the supplier contracts of this README say so themselves, and §4.5 builds `Tor` over `Aᵉ` only. The statement does not need it: `HH²(B,k) ≅ Ext²_B(k,k)` through §§4.2–4.4, then `Ext²_B(k,k) ≅ Ext¹_B(B₊,k) ≅ Hom_B(Z,k) = (Z/B₊Z)*` by the same two exact sequences, with Mathlib's `CategoryTheory.Abelian.Ext` in `ModuleCat B`. Either name `Ext` in place of `Tor` in the `*Needs:*` line, or say that `Tor` over `B` is constructed as in §4.5.

## C02 — The new reference locates its results by labels of the TeX source, which a reader of the paper cannot find

The entry (line 2712) cites "original TeX `prop:relation-module`, `prop:base-change` and `eq:UCT`". In arXiv version v1 these are Proposition 3.2 (the duality of §10.3), Proposition 3.3 (torsion-freeness of §10.2 and the sequence of §10.1) and equation (3.5), all in §3. Cite those numbers, and put them at the claims in §§10.1–10.3, which carry no locator.

## C03 — The overview announces a description of Layer 10 that the README does not give

The summary ends "Layer 10 adds … The next section describes each layer" (lines 61–62), but "How to read the build" stops at Layer 9 (line 85), and the list "This roadmap owns" in the scope section and the supplier contracts (Mathlib's discrete valuation rings, Dedekind domains, tensor algebras) do not mention Layer 10 either. One sentence for Layer 10 in each of the first two, and the Mathlib notions under "From Mathlib", would make the overview true.

## C04 — The consumer sentence names §4.4, which the consumer does not cite in any `*Needs:*` line

"ArithmeticNicholsRigidity consumes §§1.2, 2.2, 4.4 and 10.1–10.3" (line 2006). At this head the `*Needs:*` lines of ArithmeticNicholsRigidity cite §§1.2, 2.2 and 10.1–10.3 only (its lines 76, 84, 92, 100), and its supplier paragraph says "Sections 1.2, 2.2 and 4.2–4.4". Make the two lists agree with what the consumer's sections use.

## C05 — The description still says CharacterTheory gains §4.7; at this head the addition is §4.8

The description reads "RepresentationTheory.CharacterTheory gains §4.7 for the integer-dimension-preserving nonmodular irreducible comparison". The new commit renames that section to "4.8 Nonmodular degree preservation" and repoints the one citation in ArithmeticNicholsRigidity (§3.4's `*Needs:*`). The sentence should say §4.8. The sentence about this folder ("gains §§10.1–10.3 … without renumbering existing targets") agrees with the head.

## N01 — Layer 10 departs from the Conventions in notation and spelling

`A` is the Dedekind base in §10.2 while the Conventions fix `A` as the algebra and `k` as the base ring; "scalar-coefficient cochains" and `HH²_D(B_D,D)` are used in §§10.1–10.2 before the phrase is explained in §10.3; the layer writes "normalized" where the README writes "normalised"; its paragraphs are single unwrapped lines.

## N02 — Two Checks would pin the hypotheses of §§10.2 and 10.3

For §10.3, `V = k·x` and `J = (x)`: then `B = k` and `HH²(k,k) = 0`, while `J/(T₊J + JT₊)` is one-dimensional in degree one, so the hypothesis that `J` lies in degrees at least two is needed. For §10.2, `B = D ⊕ Dx ⊕ Dy` with `x² = ϖy` (`y` in degree two) is not generated in degree one, and the dual of `x ⊗ x` is a 2-cocycle that is not a coboundary while `ϖ` times it is `−d¹(y*)`: `HH²` has torsion.

## N03 — Untouched text: three lines of `Suggested.lean` exceed 100 characters

Lines 19, 101 and 264; the pull request does not touch the file.

## Previous findings

- R01 — not repaired: §10.1 unchanged, "Construct the first and connecting maps, prove exactness by the short exact sequence of complexes for a uniformizer followed by flat extension κ→k"; `*Needs:*` names no Tau Ceti declaration. Written again as R01.
- (small corrections C01–C04 and format notes N01–N03 of the previous report: none applied, the folder is unchanged; carried under the same numbers.)

## Verified sound

| Statement | Instances | Values computed (left / right) | Result |
|---|---|---|---|
| §10.1 sequence `0 → Hⁿ(C)⊗k → Hⁿ(C⊗k) → Tor₁(Hⁿ⁺¹(C),k) → 0` (R01) | `C = (D →ϖ D)` in degrees n, n+1; `C = D` in one degree | First: `0 → 0 → κ → κ → 0`. Second: `k → k → 0`. Tau Ceti's sequence with `K = k[0]`, `L = C`: same three terms | true; the library's statement at the pin covers it for any PID (R01) |
| §10.1 Check | same two-term complex | `Hⁿ = 0`, `Hⁿ⁺¹ = κ`, reduced differential 0, `Hⁿ(C⊗κ) = κ = Tor₁(κ,κ)` | true |
| §10.3 `HH²(B,k)_n ≅ (J/(T₊J+JT₊))_n*` (C01) | `B = k[x]/(x²)`; `J = 0`; `J = (x)` non-example | `J = (x²)`: both sides `k` in degree 2. `J = 0`: both 0. Non-example: `0` against `k` | true under the stated hypothesis; route needs `Ext` over `B`, not Mathlib's `Tor` |
| Consumer sentence (line 2006) (C04) | ArithmeticNicholsRigidity at this head | its `*Needs:*`: §§1.2, 2.2, 10.1–10.3; sentence: §§1.2, 2.2, 4.4, 10.1–10.3 | differs in §4.4 |
| Description against head (C05) | CharacterTheory addition | description: §4.7; head heading: `### 4.8 Nonmodular degree preservation`; citation in ArithmeticNicholsRigidity §3.4: §4.8 | description stale by one id |

The rows for the untouched statements stand as in the previous review, of `51f2e93`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | ArithmeticNicholsRigidity (as consumer) | yes, added by this pull request | yes, except §4.4 | C04; no changed section, and no `*Needs:*` line of Layer 10 cites another roadmap |

- Change since `51f2e93`: 0 lines in the folder; outside it, 2 lines (the heading `4.7 → 4.8` in `TauCetiRoadmap/RepresentationTheory/CharacterTheory/README.md` and its citation in `TauCetiRoadmap/ArithmeticNicholsRigidity/README.md`), both in the pull request's own other folders. This README cites neither id.
- Source locators checked against the text: none new (no passage changed); the seeded sample lies wholly in untouched text.
- Library declarations opened again at the pin: `CochainComplex.homologyKunnethShortComplex_shortExact` (`TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Cochain.lean`), `HomologicalComplex.homologyKunnethShortComplex_shortExact` and `HomologicalComplex.homologyToTor_naturality` (`…/Kunneth/Sequence/Basic.lean`), the two freeness instances of `TauCeti/Algebra/Homology/PrincipalIdealRing.lean`, `Mathlib/CategoryTheory/Monoidal/Tor.lean`.
- Cross-roadmap citations resolved: ArithmeticNicholsRigidity (this pull request; lines 76, 84, 92, 100, 195–197).
- Record: the 9 layers of the README at the merge base keep their ids and titles; Layer 10 is new; no Lean declaration changed.
- Files changed outside the pull request's own folders: none.
- Dependency check: `depcheck: 38 roadmaps, 138 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/HochschildHomologyAndHKR/Suggested.lean`: 10 `sorry` warnings, nothing else; the file is unchanged, so its signatures and the one-tactic probe stand.

Overlap check: read DGAInfinity, DerivedModuleAlgebra, NoncommutativeGeometry; nothing of Layer 10 shared (DGAInfinity Layer 11 owns quadratic and derived Koszul duality, not the degree-two duality with minimal relations); the universal coefficient sequence is the pinned Tau Ceti's, which KhovanovHomology §5.2 cites for `ℤ` (R01). One other open pull request changes this roadmap (the marking of core roadmaps) and merges cleanly with this one.

Source independence: changed passages only: none changed since `51f2e93`, 0 passages compared; as in the previous review, 3 passages of Layer 10 compared with 1 source (Xiong, §3), longest shared run 4 words, none copied; largest share Ginz05, 47 of 133 locators; arrangement not compared again (no layer added, removed or reordered since `51f2e93`).

Research link: Layer 10 states the Hochschild-cohomological inputs (Propositions 3.2–3.3) of Xiong (2026, arXiv preprint) on pre-Nichols algebras and generation of pointed Hopf algebras in characteristic p; Layers 1–9 rest on Hochschild–Kostant–Rosenberg (1962) and Antieau–Vezzosi (2020). Rests on the README's sources and the preprint, read.

## Not verifiable

- none in the changed passages.

## Source issues

- none

## For the human reviewers

- Scope: Layer 10 has one source, a single-author arXiv preprint (arXiv:2610.25242v1, 2026), not yet refereed; its Propositions 3.2–3.3 are standard homological algebra, rederived in the previous review, but the layer exists for that preprint's programme.
