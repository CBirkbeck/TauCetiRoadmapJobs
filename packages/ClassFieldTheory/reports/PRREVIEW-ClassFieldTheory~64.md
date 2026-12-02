# Review of ClassFieldTheory (pull request #3462 at fd52519)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 57 changed lines since `1632de0`. The new Layer 13 target (conjugation equivariance of the Hilbert class field isomorphism), its two Lean statements, its three Checks and its source locator were checked; the mathematics is correct and the Checks are true, but the target cites as existing Tau Ceti declarations two names that the pinned Tau Ceti does not contain, which is one finding (P2). There are three small corrections and five format notes (two of them on untouched text), none blocking. One question of licence is left for a human.

## R01 (P2) — The target cites `isGalois_hilbertClassFieldOver` and `nonempty_algEquiv_rayClassFieldOver` as Tau Ceti declarations, and neither exists at the pinned Tau Ceti

An implementer working at the pins finds that the first step of the route ("Tau Ceti's `isGalois_hilbertClassFieldOver` shows that the Hilbert class field H of K is Galois over F", README line 1592, and the `*Needs:*` line, lines 1611–1612) rests on nothing: the statement that `H/F` is Galois is then an unowned input, and the README, which elsewhere states library facts at the pin, asserts one that is not true there.

A search of the pinned Tau Ceti (revision `2fd255d`, the one in `lake-manifest.json`) finds no occurrence of `isGalois_hilbertClassFieldOver`, `nonempty_algEquiv_rayClassFieldOver`, `hilbertClassFieldOver` or `rayClassFieldOver`; `TauCeti/NumberTheory/ClassFieldTheory/ClassFields/` holds `CyclotomicLevel.lean`, `KroneckerWeber.lean`, `RayClassField.lean`, `RaySubgroup.lean` and `RingClass/`, and no `HilbertTower.lean`. The other names of the item are at the pin (`hilbertClassArtinEquiv`, `ClassFields/RayClassField.lean` line 262; `isArithFrobAt_rayClassArtinMap_idealClass`, `Global/AdmissibleModulus/Reciprocity.lean` line 200). The pull request's description itself places the two names on a later Tau Ceti `main`.

The smallest change: make the normality part of this open target, in prose, with no library name. For instance: "Prove that every σ in G extends to a ring automorphism τ of `hilbertClassField K` with `τ|_K=σ` (`exists_ringEquiv_hilbertClassField_extends`); equivalently, H is Galois over F (Sharifi, Proposition 1.3.1)", and remove the two names from the `*Needs:*` line and from the docstring of `exists_ringEquiv_hilbertClassField_extends` (`Suggested.lean` line 230). The Lean statement already carries this target, so nothing else moves. The names can return on an `*In Tau Ceti:*` line when the pin has them.

## C01 — Mathlib's `IsArithFrobAt.conj` does not give the conjugation step for a lift τ of σ ≠ 1

The route says (README line 1605) that this lemma "makes `τ Frob_𝔓 τ⁻¹` a Frobenius at `τ𝔓`". At the pin (`Mathlib/RingTheory/Frobenius.lean` line 206) the lemma is `(H : IsArithFrobAt R σ Q) (τ : G) : IsArithFrobAt R (τ * σ * τ⁻¹) (τ • Q)` under `[SMulCommClass G R S]`: the conjugating element must commute with the base ring `R`. Here `R = 𝓞 K` and τ acts on `𝓞 K` through σ, so the lemma applies only when σ = 1; taking `R = 𝓞 F` instead changes the exponent from `N𝔭` to the norm of the prime of F below, which is a different statement unless the residue degree is 1.

The step itself is true and short: for `x` in the integers of H, `τφτ⁻¹(x) − x^q = τ(φ(τ⁻¹x) − (τ⁻¹x)^q) ∈ τ𝔓` with `q = N𝔭 = N(σ𝔭)`. Saying that the step is this direct computation (the semilinear analogue of `IsArithFrobAt.conj`), and moving the lemma out of `*Needs:*`, makes the route exact.

## C02 — Three passages that enumerate Layer 13's open targets and the contents of `Suggested.lean` now omit the new statements

The module docstring of `Suggested.lean` (lines 55–60) lists "the open headline theorems stated below" and names, for Layer 13, only the principal ideal theorem and the conductor–discriminant formula. The opening paragraph of 13.1 (README lines 1556–1560) says these two "are the open headline targets of this layer". The paragraph on `Suggested.lean` after the acceptance-signature table (README lines 2464–2474) lists what the file states and says it contains no "existence statement whose witness is not pinned", while `exists_ringEquiv_hilbertClassField_extends` is an existence statement with no pinned witness. A reader of any of the three does not learn that the file states the conjugation target. One clause in each (for the last: that the extension of σ is a genuine existence theorem, the lift being unique only up to `Gal(H/K)`) brings them back in line with item 9 of Scope and ownership, which the change did update.

## C03 — The hypothesis `[IsGalois F K]`, and the base field F, are not needed by either Lean statement

Both `hilbertClassArtinEquiv_conj` and `exists_ringEquiv_hilbertClassField_extends` hold for every ring automorphism σ of K: σ extends to `Kˢ` and carries H onto the maximal unramified abelian extension of `σK = K`, which is H, and the Frobenius computation never uses F. Nothing is lost mathematically as stated (for any σ, K is Galois over the fixed field of `⟨σ⟩`, since `Aut(K)` is finite), but a consumer with a non-Galois `K/F` and `σ ∈ Aut_F(K)`, or with a bare `K ≃+* K`, must first build that fixed field. The statement would be more directly usable with `σ : K ≃+* K` and no F, the Galois form being the case the README describes; or keep the signature and say in the README that the hypothesis is for the G-module reading only.

## N01 — Sharifi's notes are cited in 13.1 but are not in References

README line 1610 and the two docstrings cite Sharifi, *Iwasawa Theory*, Propositions 1.3.1–1.3.2; the References section, which says "the mathematical statements use these locators", has no entry for it. Add one (the notes are on the author's page; the locator is correct, pp. 14–15).

## N02 — `exists_ringEquiv_hilbertClassField_extends` is declared in `Suggested.lean` but not named in the README

The README states the extension of σ in prose and names only `hilbertClassArtinEquiv_conj`; naming the second declaration at "every σ in G extends" lets the prose be matched to its formal statement.

## N03 — No Check tells the covariant action from the contravariant one

In both numerical Checks σ is complex conjugation, of order 2, so `Art(σ⁻¹c) = τ Art(c) τ⁻¹` passes them as well. A Check with σ of order 3 acting nontrivially would separate the two: a cyclic cubic field whose class group is `(ℤ/2)²` qualifies, because `c·σc·σ²c` is the extension of a class of ℚ and so trivial, which forces a generator to act with order 3 (the cyclic cubic field of conductor 163 is a candidate; I did not recompute its class group).

## N04 — Untouched text: the Layer 8 row of "From Tau Ceti" omits three names that 8.1 consumes

`LocalNormSubgroups`, `localNormOpenSubgroup` and `localNormSubgroup_le_iff_of_isAbelian` appear in the 8.1 paragraph but not in the supplier row (README line 2374). For a separate pull request.

## N05 — Untouched text: "`V` lies in the class field of `N`" in the docstring of `localClassField_galoisConnection`

`Suggested.lean` line 149 reads, on fields, as the reverse inclusion; "the fixed field of `V` contains the class field of `N`" would remove the ambiguity. For a separate pull request.

## Previous findings

- The previous report on this folder had no finding and no small correction. Its two format notes lie in untouched text that this change does not affect and are not repaired: they are N04 and N05 above.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| `hilbertClassArtinEquiv_conj`: `Art(σc) = τ∘Art(c)∘τ⁻¹` (13.1; Lean `τ.symm.trans (… .trans τ)`) | `K=ℚ(√−23)`, σ complex conjugation, `c=g` a generator of `ℤ/3` | Left: `Art(g⁻¹)=ρ⁻¹`. Right: Lean composite is `x ↦ τ(Art(c)(τ⁻¹x))`; τ a transposition of `S₃`, `τρτ⁻¹=ρ⁻¹`. Trivial-action variant gives `ρ≠ρ⁻¹` | holds; trivial action excluded | none |
| Same, abelian total group | `K=ℚ(√−5)`, `H=K(i)=ℚ(√5,i)` | `(2,1−√−5)=(2,1+√−5)` since `1−√−5=2−(1+√−5)`; `Gal(H/ℚ)≅(ℤ/2)²` abelian: both actions trivial | holds | none |
| Same, `K=F` | σ = 1, τ any element of `Gal(H/K)` | Left `Art(c)`; right `τArt(c)τ⁻¹=Art(c)`, the group being abelian | holds | none |
| Same, contravariant variant `Art(σ⁻¹c)` | the two numerical Checks | σ of order 2: `σ⁻¹=σ`, both variants give the same values | not separated | N03 |
| Covariance of the Lean action | `ClassGroup.mulEquiv_mk0` at the pin | class of `I` goes to class of `I.map g` (`Mathlib/RingTheory/ClassGroup/ExtendedHom.lean` line 116), with `g` the restriction of σ | covariant, as the README says | none |
| Independence of the lift | two lifts τ, τ′ | `τ′=τκ`, `κ∈Gal(H/K)`: `τκ Art(c) κ⁻¹τ⁻¹ = τ Art(c) τ⁻¹` | holds | none |
| Route step "Frobenius at `τ𝔓`" | `IsArithFrobAt.conj` at the pin | needs `SMulCommClass G R S`; with `R=𝓞 K` fails for σ≠1; direct computation gives `τφτ⁻¹(x)−x^q ∈ τ𝔓`, `q=N𝔭=N(σ𝔭)` | step true, citation not applicable | C01 |
| `exists_ringEquiv_hilbertClassField_extends` | σ any ring automorphism of K; `K=ℚ(√−23)` | `x³−x−1` has discriminant `4−27=−23`, `Gal(H/ℚ)≅S₃`, 3 lifts of c; general σ: `σ̃(H)` is the Hilbert class field of `σK=K` | holds, without the Galois hypothesis | C03 |
| "Tau Ceti's `isGalois_hilbertClassFieldOver` shows…" | pinned Tau Ceti `2fd255d` | 0 occurrences of this name and of `nonempty_algEquiv_rayClassFieldOver`; no `HilbertTower.lean` | not at the pin | R01 |
| G-stable subgroup ↔ unramified abelian extension Galois over F | `N ≤ Cl`, fixed field `M` of `Art(N)` | `τArt(N)τ⁻¹=Art(σN)=Art(N)`, so `τM=M` for every lift | holds | none |

- Source locators checked against the text: 1 (sharifi-iwasawa lines 338 and 361–366: Proposition 1.3.1, p. 14; Proposition 1.3.2, pp. 14–15; the action `σ[𝔞]=[σ𝔞]` at lines 334–336). The source gives no proof of 1.3.2; the route is the README's own.
- Library declarations opened at the pin: `ClassFields/RayClassField.lean` lines 241, 262, 278, 293; `Global/AdmissibleModulus/Reciprocity.lean` line 200; `Mathlib/RingTheory/Frobenius.lean` lines 184, 192, 206; `Mathlib/RingTheory/ClassGroup/ExtendedHom.lean` lines 105, 116; `Mathlib/NumberTheory/NumberField/Basic.lean` line 193.
- Cross-roadmap citations resolved: the change adds none. The consumer's citations were read on main: CyclotomicClassGroupsAndStickelberger §0.1 (line 52), §2.5 (line 429) and its supplier contract (line 1311, "conjugation on the right corresponding to the covariant ideal action"), which the new statement matches.
- Duplication: a search of every roadmap on main and at the open heads for the equivariance of the Hilbert class field isomorphism finds only consumers (CyclotomicClassGroupsAndStickelberger; ArithmeticKTheoryPartII §7, which uses only that automorphisms preserve the p-part); no second owner. Mathlib and the pinned Tau Ceti do not state it.
- Overlap check: read LocalAnabelianGeometry, ArithmeticGaloisDuality, IdelicReciprocityCountsAndCyclotomicClassGroups, QuadraticFormInvariants, ArtinRepresentations (open, by search of their heads), LocalGaloisGroups, FilteredLocalGaloisGroups, FunctionFieldArithmetic (main); nothing shared with the changed passages.
- Dependency check, verbatim: `depcheck: 35 roadmaps, 262 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The change adds no supplier roadmap.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassFieldTheory/Suggested.lean` gives ten ``declaration uses `sorry` `` warnings (lines 88, 104, 137, 151, 161, 174, 185, 199, 218, 231) and nothing else. One-tactic probe on a copy of the two new theorems: `simp`, `rfl`, `infer_instance`, `aesop` and the identity witness all fail; neither is padding. Elaborated types compared with the README: both carry all their binders explicitly.
- Merge-base comparison: 15 layers at the base, 0 removed or retitled; 0 headings removed; 0 Lean declarations removed, 2 added; no file changed outside the folder. Title and description read against the head: they agree with the change (one target in 13.1, item 9, two declarations), and the description says itself that the statements were not compiled at the pins.

Source independence: 4 passages compared with 1 source (changed passages only: the statement, the route, the consequence on G-stable subgroups, the docstrings, against sharifi-iwasawa lines 334–363), none shared beyond the formula `σ[𝔞]=[σ𝔞]`; largest share of locators milne-cft; contents not compared, since no layer is added, removed or reordered.

Research link: the equivariant Artin isomorphism `Cl(O_K) ≅ Gal(H_K/K)` is the input by which class groups of cyclotomic fields are read as Galois modules in Iwasawa theory (Sharifi's notes, §1.3) and in CyclotomicClassGroupsAndStickelberger §§0.1, 2.5; the roadmap as a whole is class field theory after Artin–Tate (2009) and Milne. Rests on the README and the source read.

## Not verifiable

- Whether the two names of R01 exist on a later Tau Ceti `main`, as the description says: only the pinned revision was read.
- The class group of the cyclic cubic field of conductor 163, offered as a candidate in N03: not recomputed.

## Source issues

- none

## For the human reviewers

- **Licence.** The new target's only source is Romyar Sharifi's lecture notes *Iwasawa Theory*, unpublished, read from the author's own page; it is not in the roadmap's References. The statement is standard (a consequence of the Frobenius description of the Artin map).
