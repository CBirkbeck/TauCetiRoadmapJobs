# Review of SchurWeyl (pull request #6785 at 909aba8)
Folder: `TauCetiRoadmap/RepresentationTheory/SchurWeyl/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 19 changed lines since `1508465`. What was checked: the new §8.4, recomputed at `r = 1`, `t = 0`, `(r,t) = (2,2)` and `(2,3)`; its needs line against the pinned Mathlib and Tau Ceti; its object against ModularSchurWeyl on `main` and the open heads; its use in AccessibleTensorTowersAndCompactReconstruction §2.1; the build and the dependency check. The mathematics of §8.4 is correct, but two findings block. First, its orbit-indicator basis of the commutant of the place permutations is already stated on `main`, over every commutative ring, as ModularSchurWeyl Layer 0, and its rank is a theorem of the pinned Tau Ceti; SchurWeyl cannot cite ModularSchurWeyl without a cycle. Second, §8.4 asks to construct an action and a tensor basis that the pinned Tau Ceti has, and its needs line names no declaration. There are two small corrections (one on untouched text) and one format note. Nothing is left for a human to decide.

## R01 (P2) — The orbit-indicator basis of `End_(S_t)(H^⊗t)` and its count are already ModularSchurWeyl Layer 0 on `main` together with a theorem of the pinned Tau Ceti, so §8.4 gives the object a second owner

After the merge two roadmaps on `main` would each plan the same basis of the same algebra, one over `ℂ` in the letters `r, t` and one over every commutative ring in the letters `d, n`, and an implementer cannot tell which to build or cite.

ModularSchurWeyl Layer 0 (`TauCetiRoadmap/ModularSchurWeyl/README.md`, "Layer 0: Tensor space and its two centralizers") constructs `Φ_R : S_R(d,n) → End_{R[𝔖_n]}(T)` for every commutative ring `R` and states, as §8.4 does, that two pairs of words lie in one simultaneous place-permutation orbit exactly when their matrices of letter-pair counts agree, that commuting with the place permutations means being constant on these orbits, and that the indicators form an integral basis. Its `Suggested.lean` carries this as `exists_schurAlgebra_equiv_centralizer`, whose indicator clause is `m.val = ∑ t, Finsupp.single (I t, J t) 1`. Its Check "ten degree-two monomials in four matrix entries, so the centralizer of the place permutations has dimension ten" is §8.4's formula at `r = t = 2`: `binomial(5,3) = 10`. The count itself is proved at the pin: `TauCeti.SchurAlgebra.finrank` in `TauCeti/Algebra/AlgebraicGroup/MatrixMonoid/SchurAlgebra.lean` gives `(card ι * card ι).multichoose d`, and Mathlib's `Nat.multichoose_eq` turns `multichoose (r²) t` into `(r² + t − 1).choose t = binomial(t+r²−1, r²−1)` for `r ≥ 1`. So the first half of §8.4, up to and including the dimension formula, is ModularSchurWeyl Layer 0 composed with a library theorem.

A citation from §8.4 to ModularSchurWeyl is not available: ModularSchurWeyl takes §§1.1–1.5 of SymmetricGroupBlocks and §§1.1–1.2 of TypeAHeckeAlgebras, and both of those take SchurWeyl (Layers 3–5 and 7), so the edge would close a cycle.

Smallest change, either of two:

- Drop §8.4. In AccessibleTensorTowersAndCompactReconstruction §2.1 cite ModularSchurWeyl Layer 0 and `TauCeti.SchurAlgebra.finrank` for the dimension, and state there the two lines that are new: `Σ_j m_j² = dim End_(S_t)(H^⊗t)` and `max_j dim U_j ≥ r^t / binomial(t+r²−1, r²−1)`. The bound is shaped by that roadmap's growth argument and is its own statement. Adjust the description's sentence "SchurWeyl §8.4's explicit commutant polynomial".
- Or add the rank formula to ModularSchurWeyl as a corollary at the end of its Layer 0 (it then names `TauCeti.SchurAlgebra.finrank`), and keep the multiplicity bound in the consumer as above.

## R02 (P2) — §8.4 asks to "construct the actual place-permutation action of S_t on H^⊗t" and a tensor basis that the pinned Tau Ceti already has and Layer 8 already consumes, and its needs line names no declaration

An implementer reading §8.4 builds a second action beside the one every other unit of Layer 8 uses, and cannot tell from "Mathlib finite tensor bases, finite permutation representations, finite-dimensional commutants and weak compositions" (lines 973–974) what is supplied and what is to be proved.

At the pin, `TauCeti/RepresentationTheory/Symmetric/TensorAction/Basic.lean` has `TauCeti.permTensorAction`, `TauCeti.permTensorActionAlgHom`, the word basis `TauCeti.tensorPowerBasis` and `TauCeti.permTensorAction_tensorPowerBasis`, which says a place permutation carries a basis word to a basis word; these are Tau Ceti's, not Mathlib's, and the opening of Layer 8 (line 853) lists the first as consumed. They include the degree `t = 0`. On the Mathlib side the pieces exist under names: `Basis.piTensorProduct`, `Subalgebra.centralizer`, `Sym.card_sym_eq_multichoose`, `Nat.multichoose_eq`. I found no Mathlib declaration stating `Σ_j m_j² = dim End_G(V)` for a semisimple module, so that step is a target of this unit and not a supply.

Smallest change (for whatever of §8.4 survives R01): write `H = ℂʳ` with the action `TauCeti.permTensorAction` and the basis `TauCeti.tensorPowerBasis` in place of "construct the actual place-permutation action", and replace the four prose items of the needs line by the declarations used.

## C01 — Another open pull request, #3027, adds a different §8.4 to this README

At that head §8.4 is the `(GL_n, GL_m)`-duality on polynomials in `n × m` matrices; here it is the place-permutation commutant. The two heads merge cleanly as text, so `main` would carry two sections numbered 8.4. The second to merge renumbers its addition and its citations (here: the three citations in AccessibleTensorTowersAndCompactReconstruction).

## C02 — Untouched text: README §8.1 and Layer 8 of `Suggested.lean` set the Schur–Weyl decomposition as a target, and the pinned Tau Ceti has it

`TauCeti.schurWeylDecomposition`, `TauCeti.schurWeylDecomposition_comp_permTensorAction` and `TauCeti.schurWeylDecomposition_comp_tensorPowerRep` are in `TauCeti/RepresentationTheory/ClassicalGroups/WeylModule/Decomposition.lean` at the pin. In a separate pull request §8.1 would keep its statement and name them on an `*In Tau Ceti:*` line, and the `sorry`'d `schurWeylDecomposition` would leave `Suggested.lean`.

## N01 — Form of §8.4

It stands after Layer 8's `### Examples` and `### Dependencies` rather than after §8.3; its formulas are plain text where the rest of the README uses code spans (`dim End_(S_t)(H^(⊗t)) = binomial(t+r²−1, r²−1)`); "Retain r=1, t=0 and the distinction between…" reads as an instruction to an editor and would serve better as two Checks (`r = 1`: both sides 1; `r = 2, t = 3`: the image of `ℂ[S₃]` has dimension `1 + 4 = 5`, its commutant `16 + 4 = 20`); and `## Downstream consumers` has no line for the roadmap that uses §8.4.

## Previous findings

- The earlier review of this folder read another pull request (#6701), whose §8.4 was the `(GL_n, GL_m)`-duality. Its R01 and R02 concern that section, which this head does not contain: they do not apply.
- Its C01 (§8.1 is proved by the pinned Tau Ceti) lies in untouched text and is C02 here. Its C02 (two pull requests add a §8.4) is C01 here, now against #3027. Its N01 concerns the other §8.4.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §8.4 `dim End_(S_t)(H^⊗t) = binomial(t+r²−1, r²−1)` | `(r,t) = (1,t), (r,0), (2,2), (2,3)` | `1 = C(t,0)`; `1 = C(r²−1,r²−1)`; `9+1 = 10 = C(5,3)`; `16+4 = 20 = C(6,3)` | holds |
| §8.4 orbits ↔ letter-pair counts | pairs of words as words over `[r]×[r]` | orbits = multisets of size `t` on `r²` letters = `multichoose(r², t)` | holds |
| §8.4 hypothesis `r ≥ 1` | `r = 0`, `t = 2` | true dimension 0; `multichoose(0,2) = 0`; truncated `binomial(1, 0−1) = 1` | hypothesis needed for the stated form |
| §8.4 `Σ m_j² = dim` | `(2,2)`: `m = (3,1)`; `(2,3)`: `m = (4,2)` | `9+1 = 10`; `16+4 = 20` | holds |
| §8.4 `max dim U_j ≥ r^t / binomial` | general; `(2,2)`, `(2,3)`, `(1,t)`, `t = 0` | `r^t = Σ m_j d_j ≤ max d · Σ m_j ≤ max d · Σ m_j²`; `1 ≥ 0.4`; `2 ≥ 0.4`; `1 ≥ 1`; `1 ≥ 1` | holds (uses `m_j ≥ 1`) |
| §8.4 image versus commutant | `r = 2, t = 3` | image of `ℂ[S₃]`: `1 + 4 = 5` (sign shape killed); commutant: `20` | distinct, as the text says |
| R01: ModularSchurWeyl Layer 0 against §8.4 | clause by clause; Check at `d = n = 2` | orbits ↔ count matrices, constancy on orbits, indicator basis: the same; `10 = C(5,3)` | two owners |
| R01: `TauCeti.SchurAlgebra.finrank` | `ι = Fin r`, degree `t` | `(r·r).multichoose t = (r²+t−1).choose t` | the count is proved at the pin |
| R01: cycle if §8.4 cited ModularSchurWeyl | supplier sections read | ModularSchurWeyl ← SymmetricGroupBlocks §§1.1–1.5, TypeAHeckeAlgebras §§1.1–1.2 ← SchurWeyl Layers 3–5, 7 | cycle |
| R02: Tau Ceti action and basis | `TensorAction/Basic.lean` at the pin | `permTensorAction`, `permTensorActionAlgHom`, `tensorPowerBasis`, `permTensorAction_tensorPowerBasis` present | not cited by §8.4 |
| Headline: Schur–Weyl (§8.1), cited by §8.4 | `d = n = 2` | `4 = 1·3 + 1·1` | holds |
| Consumer use: AccessibleTensorTowersAndCompactReconstruction §2.1 | its bound `b_(kt) ≥ r_k^t / binomial(t+r_k²−1, r_k²−1)`, `r_k > 0` | the §8.4 bound at `r = r_k` | §8.4 states what is used |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.4 | no other roadmap (Layer 4 and §8.1 are this roadmap's own) | — | — | the object's owner on `main`, ModularSchurWeyl Layer 0, is not cited and cannot be (R01) |

Downstream use: the §8.4 bound, 5 clauses: `H`, `r ≥ 1` → hypothesis; the place action → `TauCeti.permTensorAction` (R02); the commutant's basis and dimension → ModularSchurWeyl Layer 0 with `TauCeti.SchurAlgebra.finrank` (R01); `Σ m_j²` → §8.4 itself with §8.1 and Maschke; the bound → §8.4 itself.

- Source locators checked: none; §8.4 cites no source and derives its statement from an orbit count, which is visible in its text. No target of the seeded sample lies in the changed or affected text, and the README flags no locator as unverified.
- Library declarations opened at the pins: `TauCeti.SchurAlgebra`, `SchurAlgebra.basis`, `SchurAlgebra.finrank`; `TauCeti.finrank_homogeneousSubcoalgebra`; the four declarations of `TensorAction/Basic.lean`; the centralizer theorems of `TensorAction/SchurWeyl.lean`; `TauCeti.schurWeylDecomposition` and its two `_comp_` lemmas; Mathlib `Nat.multichoose_eq`, `Sym.card_sym_eq_multichoose`, `Basis.piTensorProduct`.
- Cross-roadmap text resolved: ModularSchurWeyl Layer 0, its scope section, its supplier contracts and its `Suggested.lean` on `main`; SymmetricGroupBlocks and TypeAHeckeAlgebras for the direction of supply; AccessibleTensorTowersAndCompactReconstruction §2.1 at this head; SchurWeyl §8.4 at #3027's head.
- Record against the merge base: 0 layers removed or retitled, 0 headings removed, 1 section added; no old line changed. `Suggested.lean` is unchanged, so no signature was re-compared and no headline was added or removed.
- Elaboration of `Suggested.lean`: 51 `declaration uses sorry` warnings, no error, no other message.
- Dependency check: `depcheck: 39 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed; the one inherited-gap note is set aside below.
- Pull request text against the head: "SchurWeyl §8.4's explicit commutant polynomial" describes the change; no other change outside the pull request's own folders.

Overlap check: read SymmetricFunctions, ClassicalGroups and ModularSchurWeyl (on `main`), and searched every open head and `main` for the letter-pair orbit basis. SymmetricFunctions and ClassicalGroups share nothing with §8.4. The commutant of the place permutations with its orbit-indicator basis is shared with ModularSchurWeyl Layer 0, which owns it on `main` (R01). The open roadmaps listed as closest (TableauCombinatorics, SymmetricFunctions and ClassicalGroups at other open heads) were not given as checkouts; the search of all open heads covers this object.

Source independence: changed passages only. 2 passages compared (the statement of §8.4 and its needs line) with 0 sources, since §8.4 cites none; the wording was set beside ModularSchurWeyl Layer 0 and shares the standard terms only. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: Layer 8 is classical Schur–Weyl duality (Fulton–Harris, Theorem 6.3; Goodman–Wallach, §9.1.1) and Layer 10 the matrix-invariant theorems of Procesi, Donkin and Zubkov, per the README's references. §8.4's commutant count is the rank of Green's Schur algebra (Green, Theorem 2.6c, as ModularSchurWeyl cites it), used by this pull request's braid-image growth argument.

## Not verifiable

- The article the pull request's description names as the origin of the growth bound was not read; §8.4 does not cite it and its statement was verified by computation.
- Procesi (1976), Procesi (1984) and Domokos–Kuzmin–Zubkov (2002) are behind paywalls and were not read; the change cites none of them.

Automatic checks set aside as false positives: the supplier gap reported as inherited from `main`. The `gap:` token in §10.10 and in the consumer list names a gap that NonabelianLevelStructures §5.1 declares and that §10.10 meets; this roadmap declares no gap.

## Source issues

- none

## For the human reviewers

- none
