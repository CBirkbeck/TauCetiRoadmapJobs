# Review of PrimitiveGroupSocles (pull request #3294 at 2f30083)

**Verdict:** needs changes

**Summary.** Two of the recognition theorems in `Suggested.lean` are false as elaborated. Their vector space `V` lives in a fresh universe, so for a large `Ω` no such `V` exists (R01, P1). The finite-group socle alternatives of Layer 2 are already owned by ArithmeticDynamicsPartII §7.5a on main, and the README hands that ownership over in the wrong direction (R02, P2). The primitivity and 2-transitivity criteria for a group with a regular normal subgroup are headline statements that can be stated at the pins, but they are missing from the acceptance test (R03, P2). The rest of the mathematics checks out: every Check and worked example I recomputed is correct. There are six small corrections and three format notes, none blocking. For the humans: none of the four cited texts could be read legally, and moving the socle theorem's ownership out of ArithmeticDynamicsPartII is their decision.

## R01 (P1) — The recognition theorems without a finiteness hypothesis are false as elaborated, because `V` is quantified over a universe unrelated to `Ω`

As written, `exists_affine_of_regular_normal` and `exists_affine_int_of_regular_normal` cannot be proved, so the acceptance test for §3.3 can never pass. The binder `(V : Type _)` (`Suggested.lean`, lines 189 and 200) becomes a new universe parameter. With universes printed, the declarations are `exists_affine_of_regular_normal.{u_1, u_2, u_3}` and `exists_affine_int_of_regular_normal.{u_1, u_2, u_3}`, with `G : Type u_1`, `Ω : Type u_2` and `V : Type u_3`. Take `u_3 = 0`, `G = Ω = Multiplicative (Type →₀ ZMod 2)` acting on itself by left multiplication, `N = ⊤` and `p = 2`. Every hypothesis holds (regular, normal, commutative, faithful, `n ^ 2 = 1`), and the conclusion asks for `V : Type` with `Ω ≃ V`. That would make `Type` small in universe 0 through `X ↦ Finsupp.single X 1`. I proved in Lean at the pins that `¬ ∃ V : Type, Nonempty ((Type →₀ ZMod 2) ≃ V)`, using `small_map`, `small_of_injective` and `not_small_type`.

The fix is to put `V` in the universe of `Ω`: `universe u`, `{Ω : Type u}` and `∃ (V : Type u) …` in both declarations. The README's own choice `V = Additive N`, in the universe of `G`, would also do. `exists_affine_of_two_pretransitive_of_abelian_normal` (line 240) is true, since a finite `G` makes `Ω` finite. The same change there would keep the three statements uniform.

## R02 (P2) — The socle alternatives for finite primitive groups have two owners: ArithmeticDynamicsPartII §7.5a on main and §2.2 here, and the README hands the theorem over in the wrong direction

An implementer finds two plans for one theorem, and the README says the opposite of what main shows. ArithmeticDynamicsPartII §7.5a (its README on main, lines 938–948) states, as its own targets, that the socle of a finite faithful primitive group is transitive. It also states the three alternatives: an abelian regular socle; two commuting regular nonabelian minimal normal subgroups, each the other's centralizer in the symmetric group; or a unique nonabelian minimal normal subgroup with trivial centralizer. It cites DM96 Theorem 4.3B. §2.2 here states the same theorem without the finiteness hypothesis. Downstream consumers (line 735) says "§7.5a uses the alternatives of §2.2", but §7.5a cites nothing from this roadmap; it proves the alternatives itself. Scope and ownership (lines 757–761) and the description propose that §7.5a should cite §2.2. A roadmap on main does not take an open roadmap as a supplier, so the shared object stays with the roadmap on main.

The smallest repair:
- In Scope and ownership and in the supplier contracts, record that the finite-group alternatives are ArithmeticDynamicsPartII §7.5a's and cite that section.
- Present §2.2's targets as their extension to arbitrary groups.
- Rewrite lines 735–736 to say that §7.5a states the finite case.

If ownership should instead move here, that is a revision of ArithmeticDynamicsPartII made first; see the section for the human reviewers.

## R03 (P2) — `Suggested.lean` omits the primitivity and 2-transitivity criteria for a group with a regular normal subgroup, a headline that can be stated at the pins

The summary's first headline (lines 15–17) and §1.3 (lines 211–218) make these criteria the main output of Layer 1, and FiniteTwoTransitiveGroups consumes them through its §1.3 contract. The acceptance test covers only their affine special cases (`isPreprimitive_comap_linearHom_iff`, `isMultiplyPretransitive_two_comap_linearHom_iff`). Both elaborate at the pins with Mathlib notions alone. For `N` normal and regular on `Ω` and `a : Ω` they read:

- `IsPreprimitive G Ω ↔ ∀ M : Subgroup N, (∀ g ∈ stabilizer G a, ∀ m ∈ M, MulAut.conjNormal g m ∈ M) → M = ⊥ ∨ M = ⊤`
- `IsMultiplyPretransitive G Ω 2 ↔ ∀ m n : N, m ≠ 1 → n ≠ 1 → ∃ g ∈ stabilizer G a, MulAut.conjNormal g m = n`

Add the two statements, or the `(k + 1)`-transitivity form of §1.3, with `sorry`.

## C01 — Two declarations ask an implementer for nothing

`isComplement'_stabilizer_of_regular` is a single application of Mathlib's `Subgroup.isComplement'_stabilizer` (`Mathlib/GroupTheory/Complement.lean`, line 710):
`Subgroup.isComplement'_stabilizer a (fun _ h => IsCancelSMul.eq_one_of_smul h) (fun g => exists_smul_eq N (g • a) a)` closes it.

`comap_linearHom_eq_semidirectSubgroup` holds by unfolding membership:
`Subgroup.ext fun _ => ⟨fun h => ⟨h, trivial⟩, And.left⟩` closes it.

I checked both terms at the pins. Name `Subgroup.isComplement'_stabilizer` as the route in §1.3 and in the Mathlib contracts. For the two declarations, either mark them as sanity checks or move them to the README as Checks.

## C02 — §2.2's finiteness-free route uses a fact that FiniteGroupInvariants states only for finite groups

FiniteGroupInvariants fixes `G` finite throughout (Conventions, "Carrier", its README line 73). Its §0.3 bullet that distinct minimal normal subgroups meet trivially and commute (line 169) is therefore a statement about finite groups. The contract here (lines 840–842) omits that restriction, and §2.2 (lines 343–344) uses the fact under "No finiteness is assumed". The fact holds for every group: the intersection is normal and lies in both subgroups, and so does the commutator subgroup. Either state it as a one-line target in §2.1 for arbitrary groups, or record the finiteness in the contract and prove the general case here.

## C03 — §4.1 is abstract group theory, contrary to the scope sentence, and two of its items repeat FiniteGroupInvariants §1.5 for finite groups

The scope sentence (lines 754–756) says this roadmap proves statements about minimal normal subgroups, the socle and `IsAlmostSimple` "only for groups acting on sets". §4.1 involves no action at all. Its second item (`socle G = T`) is FiniteGroupInvariants §1.5's "The simple normal subgroup is `socle G`" (its README line 411). Its fourth item, the embedding into `MulAut T` with `T` going onto the inner automorphisms, is the forward direction of `isAlmostSimple_iff`. Say in §4.1 that the finite case is FiniteGroupInvariants §1.5 and that the targets here are its finiteness-free versions, and amend the scope sentence.

## C04 — Two docstrings in `Suggested.lean` claim more than their statements

- `isComplement'_range_constVAddHom_stabilizer_zero` (line 148) says that the translations form a regular normal subgroup and that the group is a semidirect product. The statement is only the complement property.
- `isPretransitive_centralizer_of_regular` (line 79) says that the centralizer "is regular". The statement is only transitivity.

Reword each docstring to its statement, or extend the statement.

## C05 — Eleven declarations of `Suggested.lean` are not named in the README

`sq_eq_one_of_regular_normal_of_two_preprimitive`, `isPretransitive_centralizer_of_regular`, `centralizer_eq_bot_of_isPreprimitive`, `applyMulAction`, `affineEquiv_smul_def`, `isMultiplyPretransitive_two_comap_linearHom_iff`, `isPreprimitive_comap_linearHom_iff`, `exists_affineGroup_mulEquiv_affineEquiv`, `exists_affine_int_of_regular_normal`, `exists_linearEquiv_zmod_mulEquiv_int` and `comap_linearHom_eq_semidirectSubgroup` appear only in Lean. A reader therefore cannot match the prose items of §§1.2, 1.4 and 3.1–3.3 to their formal statements. Name each one at its prose statement.

## C06 — The description names a Mathlib class that does not exist and leaves out the roadmap's suppliers

"The roadmap rests on Mathlib's `MulAction.IsPrimitive`, …": there is no such declaration at the pin; the README correctly uses `MulAction.IsPreprimitive`. The description also does not mention the supplier FiniteGroupInvariants (§§0.3, 0.7, 1.5) or the Tau Ceti suppliers. Suggested text: "The roadmap rests on Mathlib's `MulAction.IsPreprimitive`, `MulAction.IsMultiplyPretransitive` and block theory, on FiniteGroupInvariants §§0.3, 0.7 and 1.5 for minimal normal subgroups, the socle and almost simple groups, and on Tau Ceti's Frobenius kernel and one-dimensional affine group." The last bullet, on ArithmeticDynamicsPartII, should follow R02.

## N01 — Several targets carry no source locator

The items of §2.1, of §§3.1–3.3, of §§4.1–4.2 and of §5.2 have no locator. A section or theorem of the texts already cited would do.

## N02 — `toAffine` and `toAffineInt` are in code font but not declared

They appear in code font at lines 473, 500, 525 and 694 but are not declared in `Suggested.lean`. Write them as proposed names in prose, or declare them.

## N03 — A reference item is cited nowhere

The References list Cameron 1981 "Theorem 4.1 and the remarks after it", but no statement in the README cites it.

## Verified sound

| Statement | Instances tried | Values computed (statement / instance) | Result | Change |
|---|---|---|---|---|
| §1.1 base-point bijection, regularity | `Ω` empty; V₄ ≤ S₄; {1,(01),(23),(01)(23)} | empty: both classes hold vacuously, so a base point is needed; V₄: order 4 = degree; second group: (01) fixes 2, orbits {0,1},{2,3} | holds | none |
| §1.2 `N_H(H_a)/H_a ≅ C`, primitive ⇒ `C = ⊥` | D8 on a square; S₃; C₃ on 3 points | D8: 4/2 = 2, C = ⟨(02)(13)⟩; S₃: H_a self-normalizing, C = 1; C₃: C = C₃ of order 3 | holds | none |
| §1.3 complement, `(k+1)`-transitivity, block correspondence | A₄ with V₄; D8 with rotations; S₅ | A₄: stabilizer of order 3, 6 ordered pairs > 3, so 2- but not 3-transitive; D8: ⟨r²⟩ gives block of opposite vertices; S₅: normal orders 1, 60, 120 ≠ 5 | holds | R03, C01 |
| §1.4 exponent and degree statements | S₃; S₄; AGL(3,2); AGL(1,5); A₄; infinite `Ω` | S₃: x² ≠ 1 at degree 3; 1344 < 1680, so not 4-transitive; AGL(1,5): C₄ regular on 4 points is imprimitive; routes need only \|N\| ≥ 4 | holds | none |
| §2.1 normal subgroups transitive | D8 centre; S₃ via sign on 2 points; `Ω` empty | D8 centre orbits {0,2},{1,3}; S₃ → C₂: A₃ fixes both points; `Ω` empty forces trivial `G` | holds | none |
| §2.2 socle theorem, arbitrary `G` | A₅×A₅ on 60; S₃×S₃ on 6; S₄; S₅ | A₅²: diagonal maximal, T×1 and 1×T regular, mutual centralizers; S₃²: minimal normal subgroups of order 3 intransitive | holds | R02, C02 |
| §3.1 affine group | ZMod 5; (ZMod 2)²; (ZMod 2)³; 𝔽₄ over 𝔽₄ and 𝔽₂; ZMod 3 | orders 20, 24, 1344, 12 vs 24, 6; 24 ∤ 12, so not 3-transitive; ZMod 3 gives S₃ (bound of four needed) | holds | none |
| §3.2 criteria for `V ⋊ H` | H = ⊥ on 𝔽₄; H = {±1} on ZMod p; V = 0 | 𝔽₄: prime field invariant, imprimitive; H transitive on p−1 vectors only for p = 3; V = 0: both sides true | holds | C01 |
| §3.3 Lean recognition, no finiteness | G = Ω = Multiplicative (Type →₀ ZMod 2), N = ⊤, p = 2, u₃ = 0 | hypotheses hold; conclusion needs V : Type with Ω ≃ V; Lean refutes it | false | R01 |
| §3.3 Checks | D8 with C₄; D8 with V₄; S₄; A₄ | 4·\|Aut ℤ/4\| = 8 = \|D8\|; H = {e,(13)} fixes (02)(13); 24 = 24; index 2 with H of order 3 | holds | none |
| `exists_affine_of_two_pretransitive_of_abelian_normal` | universe check | finite `G` makes `Ω` finite, so `V` exists in every universe | holds | none |
| §4.1 almost simple socle | S₅; A₅×C₂ | S₅: normal 1, A₅, S₅ all contain A₅; A₅×C₂: C(A₅) = C₂, normal, not containing A₅ | holds | C03 |
| §4.2 normalizer in Sym | A₅ ≤ S₅; PSL(3,2) on 7; C₅ on itself | 120 = \|Aut A₅\|; 168 vs 336, PGL(2,7) has no index-7 subgroup; C₅: normalizer 20 → Aut 4 with kernel C₅ | holds | none |
| §5.1 Burnside (Lean) | S₂; S₃; S₄; A₅ on 6; PΓL(2,8) on 28 | N = C₂, A₃, V₄ (p = 2, 3, 2); A₅: C = 1, stabilizer order 10; PSL(2,8): D18 maximal, suborbits 1,9,9,9 | holds | none |
| §5.1 one-simple-factor step | N = T², both factors regular | \|N_a\| = \|Ω\|; common suborbit size divides \|Ω\| and \|Ω\|−1, so 1, hence N_a = 1, contradiction | holds | none |
| §5.1 Frobenius step | N_a TI in N | n ∉ N_a gives N_a ∩ nN_an⁻¹ = N_{a,na} = 1; kernel order = index = \|Ω\| | holds | none |
| §5.2 two cases | PSU₃(2); Sz(2); AGL(1,5); one point | 216/3 = 72 = 3²:Q₈ on 9; Sz(2) has order 4·5·1 = 20; one point: no minimal normal subgroup | holds | none |
| 3-transitive ⇒ exponent 2, infinite `Ω` | x² ≠ 1, y ∉ {1, x, x²} | an automorphism fixing x sends x² to x² ≠ y | holds | none |
| 4-transitive ⇒ degree 4, infinite `Ω` | exponent 2, x, y, z ∉ {1, x, y, xy} | an automorphism fixing x and y fixes xy | holds | none |
| Regular-normal criteria (absent) | statability probe | both statements elaborate at the pins with `sorry` | absent | R03 |
| Ownership against ArithmeticDynamicsPartII | §7.5a on main, lines 938–948 | same finite alternatives and centralizer API stated there as own targets | two owners | R02 |

- Source locators checked against text: 0 of 20 (none of the four sources legally readable; see below).
- Library declarations: 57 Mathlib and built Tau Ceti names resolved by `#check`. Tau Ceti opened at the pin: `Perm/Centralizer.lean` 67, 82; `GroupAction/Primitive.lean` 59, 71; `FrobeniusGroup/Basic.lean` 238, 248, 254, 289; `TrivialIntersection.lean` 115; `Affine/Basic.lean` 50, 66, 78, 166; `Affine/Primitive.lean` 70; `AffineSpace/AffineEquiv.lean` 45, 57, 74; `ZMod/MulAut.lean` 37; `GroupAction/Free.lean` 92; `GroupAction/Transitive.lean` 117; `WreathProduct/Primitive.lean` 101.
- Mathlib opened: `Complement.lean` 710, `ConjAct.lean` 247, `Blocks.lean` 315, `MultiplePrimitivity` (class fields printed); every file and declaration pair in the Mathlib contracts was found.
- Cross-roadmap citations resolved: FiniteGroupInvariants §§0.3, 0.7, 1.5, 3.1 on main; ArithmeticDynamicsPartII §7.5a on main; FiniteTwoTransitiveGroups at its head cites §§1.3, 1.4, 2.1, 3.1–3.3, 5.1, 5.2, all present here.
- Dependency check: `depcheck: 47 roadmaps, 415 edges, 0 problem(s)`; no UPWARD or CYCLE line. Suppliers on main: FiniteGroupInvariants and ArithmeticDynamicsPartII; nothing changes outside the folder.
- Elaboration: `lake env lean` of `Suggested.lean`, 24 `sorry` warnings and nothing else; elaborated types of all 28 declarations compared with the README, universes printed for the three existentials.
- Padding probe: two declarations close with one term (C01); none of the others closes with one tactic.
- Overlap check: read FiniteTwoTransitiveGroups, LocalFiniteGroupTheory, PolynomialGaloisGroups, OddOrderTheorem, FiniteGroupExtensionSplitting, ArithmeticDynamicsPartII and FiniteGroupInvariants. Shared: the finite socle alternatives (owner ArithmeticDynamicsPartII §7.5a, R02) and the socle of an almost simple group (owner FiniteGroupInvariants §1.5, finite case, C03); FiniteTwoTransitiveGroups is a consumer only.

Source independence: 0 passages compared with 0 sources (none of the four cited texts is legally readable here); largest share Dixon–Mortimer, 12 of 20 locators; contents compared with Dixon–Mortimer through the README's own section locators only: Layers 1, 2, 5 draw on DM §§4.2/7.2, 4.3, 4.1/7.2 in another order and Layers 3–4 on none, with the order L1 → L2 → L5 forced by the *Needs:* lines of §5.1. Independent as far as the locators show; text and table of contents not read.

Research link: Burnside's theorem (Layer 5) is the first step of the classification of finite 2-transitive groups (Cameron 1981, Proposition 5.2, as cited) and the frame of FiniteTwoTransitiveGroups; the socle alternatives of Layer 2 are used for the Markoff-triple permutation groups of Meiri–Puder 2018 in ArithmeticDynamicsPartII §7.5a. Rests on the READMEs, not on a source read.

## Not verifiable

- Dixon–Mortimer, *Permutation Groups* (GTM 163): the sources service classes the DOI prefix 10.1007 as paywalled; all DM locators (§§1.2, 1.3, 1.4, 2.2, 5.1) are unverified.
- Cameron, *Permutation Groups* (CUP 1999): the DOI landing page is on a host the service does not classify; locators in §§1.3, 1.4, 2.2, 5.1 and the scope are unverified.
- Cameron, Bull. LMS 13 (1981): the DOI landing page returned HTTP 403; Proposition 5.2 in §5.1 is unverified.
- Burnside, *Theory of Groups of Finite Order*, 2nd ed., §154: public domain, but the only copies found (archive.org) are on a host the service does not classify.
- Ownership against open pull requests was checked through the roadmap index and the sibling checkouts; FiniteTwoTransitiveGroups was read at its head through the roadmap tool.

Automatic checks set aside as false positives: the signature listing's three "dropped binder" leads (a ring binder shadowed by the declaration's own division-ring binder, and a group structure that is an existential witness rather than a section variable); the citation listing's three "found nowhere" names (`IsMinimalNormal.regular_of_commutative`, `.exists_prime_pow_eq_one_of_commutative` and `.eq_centralizer_of_ne`), which are declarations of this roadmap's own `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of locators (Dixon–Mortimer, 12 of 20) and the other three sources could not be read legally, so wording and arrangement were not compared with any text.
- Ownership: the description proposes that ArithmeticDynamicsPartII §7.5a (on main) re-point to §2.2 here. Moving the socle theorem out of that roadmap would be a revision of a roadmap on main; R02 asks this roadmap to cite main meanwhile.
- Licence: the README (line 864) names the external formalisation MarotiOrdersOfPrimitiveGroups (GitHub) covering Layer 2 material; I did not compare `Suggested.lean` with it or read its licence.
