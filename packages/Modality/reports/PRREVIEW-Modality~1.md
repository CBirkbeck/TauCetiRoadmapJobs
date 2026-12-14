# Review of Modality (pull request #5800 at fdac40e)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings, none of them a false statement. Sections 3.2–3.3 are confined to characteristic zero although the source they cite for the proofs works in every characteristic; Sumihiro's theorem is used in three sections, once in arbitrary characteristic, without being stated anywhere as a target; and §5.5 defines the moment map of the doubled quiver again although the pinned Tau Ceti already has it with the same signs. There are four small corrections and three format notes, one question for the author, and two points for the human reviewers (texts that could not be read).

## R01 (P2) — Sections 3.2 and 3.3 are stated in characteristic zero only, while the source cited for their proofs establishes them over every algebraically closed field.

The Conventions and the opening of Layer 3 put §§3.1–3.5 in characteristic zero, and item 2 of §3.2 (line 171) lifts semi-invariants "in characteristic zero, as in the proof of [Kn, Theorem 2.2]". A library user in characteristic p then has no statement that a Borel subgroup with an open orbit has finitely many orbits, although the theorem is true there and the cited paper proves it.

In [Kn] the notation paragraph before §2 (printed p. 286–287) fixes an algebraically closed field of arbitrary characteristic with characteristic exponent p, and the proof of Theorem 2.2 (p. 287) lifts a power `f^q`, `q = p^l`, of each semi-invariant, so that the character group of Z lies in that of X after inverting p; Lemma 2.1, Theorem 2.3 and Corollaries 2.4–2.6 carry no hypothesis on the characteristic. The remark after Corollary 2.6 (pp. 289–290) says that Vinberg's proof was in characteristic zero and that the statement holds in full generality. So the restriction comes from the route chosen in item 2 (a G-equivariant splitting by complete reducibility), not from the mathematics.

The smallest change: state the three items of §3.2 and the theorem of §3.3 over an algebraically closed field of any characteristic, with the rank comparison as Knop has it (ranks are unchanged by inverting p), and keep the splitting argument as the characteristic-zero route beside the p-power lifting. Sections 3.4 and 3.5 rest on linear reductivity and on Akhiezer's argument and stay in characteristic zero; the standing sentence of Layer 3 and the Conventions line change accordingly.

## R02 (P2) — Sumihiro's theorem is used in §§3.2, 3.5 and 3.6 but is nowhere stated as a target, and §3.6 uses a form of it that no section provides.

§3.2 says its reduction "includes the equivariant form of Sumihiro's theorem for normal varieties under a connected linear algebraic group" (line 174), §3.5 takes "an equivariantly embedded projective model" from it (line 218), and §3.6 uses "Sumihiro's invariant affine torus charts in arbitrary characteristic [Su]" (line 238). No section gives the statement with its hypotheses, so an implementer does not know what is to be proved: the cover by invariant quasi-projective opens with a linearised embedding, the completion, or the affine cover for tori. For §3.6 there is in addition no provider at all: Layer 3 confines §3.2 to characteristic zero, the *Needs:* line of §3.6 does not list §3.2, and no roadmap on main states the theorem (the two that mention it, ToricWeakFactorization §1.1 and AnalyticToricGeometryPartII, only cite the paper). A citation is not a supplier.

The smallest change: add one unit to Layer 3 that states the two forms used, for a normal variety with an action of a connected linear algebraic group over an algebraically closed field of any characteristic: every point has an invariant quasi-projective open neighbourhood with an equivariant embedding into the projectivisation of a rational module; and for a torus the invariant opens can be taken affine. [P21, proof of Lemma 4] gives the locator [Su, Corollary 2, p. 8] for the torus form. Then list that unit in the *Needs:* lines of §§3.2, 3.5 and 3.6.

## R03 (P2) — §5.5 defines the moment map of the doubled quiver anew, while the pinned Tau Ceti already has it with the same sign convention.

§5.5 says "Define the moment map of the doubled space at vertex i by" the incoming-minus-outgoing formula (line 349), and `Suggested.lean` builds a second one in matrix coordinates (`forward`, `backward`, `moment`, lines 380–392). The pinned library has `TauCeti.QuiverRep.momentMap` in `TauCeti/RepresentationTheory/Quiver/Preprojective/MomentMap.lean`: for a representation of `Quiver.Symmetrify Q` it is the sum over arrows with head v of `x_a x_{a*}` minus the sum over arrows with tail v of `x_{a*} x_a`, the same formula, and the same file proves that the doubled path algebra acts through the preprojective algebra exactly when it vanishes. The README's list of what it takes from Tau Ceti does not mention it. As written, an implementer builds a second moment map and nothing ties the fibres of §5.5 to the library's object.

The smallest change: in §5.5 and under "From Tau Ceti" cite `TauCeti.QuiverRep.momentMap` as the definition, and state the displayed matrix formula as what it becomes on the representation of the doubled quiver with coordinate vertex spaces (a comparison to prove). The coordinate definitions in `Suggested.lean` can stay as what makes the fibre statements writable, with a docstring that names the library map they compute.

## C01 — §1.3 spells out the conditions of a geometric quotient without saying that the notion is SchemeAndStackFoundations §1.17.

Line 71 lists the requirements (invariant surjective morphism, fibres the orbits, quotient topology, invariant functions). SchemeAndStackFoundations §1.17 on main defines `IsGeometricQuotient` with these conditions for groupoids in algebraic spaces, action groupoids included. A reader cannot tell whether a second notion is meant. Cite §1.17 for the definition in the text and in the *Needs:* line of §1.3; Rosenlicht's existence theorem and the partition stay here.

## C02 — Layer 8 is placed over ℂ, and the criterion of §8.3 in characteristic zero, though nothing in the arguments given uses either.

§8.1 is the action case of [Stacks, 06PB], which has no hypothesis on the base; §8.2 combines `dim S = dim G + dim_G X` (§1.1, any algebraically closed field) with the quotient dimension formula of VirtualFundamentalClass §0.3 (any field); and the numerical argument of §8.3 uses only §§5.2–5.4, which Layer 5 proves over every algebraically closed field. In `Suggested.lean` the statement of §8.3 carries `[CharZero k]` (line 444), which its sketch never calls on. Soibelman works over ℂ, which explains the choice but is not a reason to keep it. Would you state §§8.1–8.2 over an algebraically closed field and drop the characteristic hypothesis in §8.3, or say in one sentence which step needs it?

## C03 — The one proved theorem of `Suggested.lean` follows from the definitions in two `simp` calls.

`evalBlocks_mem_actions` (line 518) says that an algebra homomorphism carries a tuple satisfying the unit and multiplication equations to one that satisfies them; it asks an implementer for nothing. If it is kept as a check that `evalBlocks` lands in `actions`, say so in its docstring; otherwise the sentence in §6.1 already covers it.

## C04 — The affine count in step 2 of §5.1 is cited to a paper that itself only quotes it.

[Hen, Theorem 4.4(2)] does state `A_{rδ}(t) = t + n₀` with n₀ the number of vertices minus one (author version, §4.3.1), but its proof there is a one-line reference to another paper. Since the count for affine quivers is an input of the isotropic case and no supplier provides it, either name the primary source with its locator or say in step 2 that the count is proved here and by which route (the classification of indecomposables of an affine quiver over a finite field).

## N01 — `Suggested.lean` declares everything in the library's namespaces (`TauCeti.SchemeAction.Modality`, `TauCeti.Modality.…`) rather than `TauCetiRoadmap.Modality`; a reader cannot tell a proposed name from a library one. `open TauCeti TauCeti.SchemeAction` inside `TauCetiRoadmap.Modality` gives the same short names.

## N02 — `E_{n,t}(A)` in the running text of §6.2 (lines 391 and 399) is TeX subscript syntax outside a code span; put it in backticks as in the displays.

## N03 — The module docstring says where the unstated material lives but not, theorem by theorem, what is missing. One line each would do: Vinberg, Akhiezer and Popov (a Borel subgroup of a reductive group as a group object over `Spec k` acting on a scheme; the pin has Borel subgroups only on the Hopf-algebra side), the component theorems of §6.4, the local results of Layer 7 (the unreduced module scheme), and the stack statement of §8.2 (dimension of an algebraic stack).

## Questions for the author

- The description says the 1991 paper of de la Peña was not available and was checked through a summary, a later account and [G, p. 13]. From which text were the locators [dP91, §§1.2, 1.5] and [dP91, §2] in §6.5 taken? I could not read [dP91] either (the publisher's page is closed), so they are unconfirmed on both sides; if they come from the later account [dP], citing that account's own numbers would be verifiable.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 strata, `d + s = dim G` | trivial action; one orbit; G finite | d=0, s=dim G; d=dim G−s; orbit closure dim 0 | holds; [F, §2.3] and Stacks 03LM, 045X, 02FZ read | none |
| 1.1 two formulas, `dim S = dim G + dim_G X` | empty Y; point with 𝔾ₘ; trivial action | −∞ both sides; 0 and dim S=1=1+0; dim X and dim S = dim G + dim X | holds | none |
| 1.2 zero iff finitely many orbits | ℤ/2 on two points; 𝔾ₘ on 𝔸¹; trivial action on a curve | 0, one orbit; 0, two orbits, strata pure of dim 0 and 1; 1, infinitely many | holds; [F, Lemma 2.3.1] read | none |
| 1.3 `μ(Y) = dim_G Y` | Y one orbit; trivial action; h = id in 2.3 | quotient a point, 0; quotient Y, dim Y; recovers [GN, Prop. A.2] | holds; [K80, p. 71] and [GN, §2, A.2] read | C01 |
| 1.4 sheets, finite-cover lemma | SL₃ pairs with cover {independent, dependent≠0, 0} | max(6−6, 4−3, 0−0) = 1 | holds; [P21, Def. 1, Lemma 2] read; cover need not be constructible | none |
| 1.5 `t_G` | finitely many orbits, G connected; ℤ/2 on two points | t = number of orbits; one orbit, two components (connectedness needed) | holds; CB10 definition read in arXiv v2 | none |
| 2.1 slices | H trivial, Z finite section; Z a whole orbit | dim Z = dim_G Y; dim orbit ≠ 0 | holds with finiteness; [CB] not read | none |
| 2.2 Popov's comparisons | identity map; projection X×Y→Y with trivial action on Y | equality; dim Y ≤ modality of source | holds; [P21, Lemma 3] read | none |
| 3.1 torus theorem | 𝔾ₘ on 𝔸² weights (1,−1); weights (1,1) | gen=1, strata: 2−1, 0−0 → 1; gen=1, fixed locus dim 0 ≤ 1 | holds; [V, §2, Prop. 1, Lemma 1] read | none |
| 3.2 complexity | Z=X; flag variety | equalities; c=0, one open B-orbit | holds; [Kn, 2.1–2.4] read; source is characteristic-free | R01, R02 |
| 3.3 Vinberg, intermediate group Check | rows (1,b),(0,a) on 𝕜² | open orbit y≠0, axis fixed: max(2−2, 1−0) = 1 ≠ gen = 0 | Check true; [V, Thms 1–3 and example] read | R01 |
| 3.4 nullcone, visible actions, SL₃ Check | SL₃ on 𝕜³⊕𝕜³ | strata 6−6, 4−3, 0−0; modality 1; quotient a point; not visible | consistent; [P18, 2.8–2.10] read; [PV] not read | none |
| 3.5 Akhiezer; SL₂ quasi-affine | m=0; SL₂ on 𝕜² | bound gives equality; orbits dim 0 and 2, modality 0 = gen | holds; [Akh, (1), Thm 2], [P18, Thm 2.5] read | R02 |
| 3.6 Popov's classification | S(d)=𝔾ₘ⋉𝔾ₐ on 𝔸²; 𝔾ₐ² on 𝔸² | fixed line, open orbit, infinitely many orbits | matches [P21, Thms 1–3, Prop. 2, (10)–(32)] | R02 |
| 5.1 roots, `p = 1 − q`, affine count | Kronecker δ, 2δ, (1,2) | q=0,0,1; p=1,1,0; `(u+1)/u → 1` | holds; `isPositiveRoot` matches W·M and real roots | C04 |
| 5.2 Kac B, C | Kronecker (1,2), δ, 2δ | 0 params one orbit; 1; 1; additive form Σαᵢ²+p | holds; [K82] not read | none |
| 5.3–5.4 summand strata, canonical decomposition | Kronecker (1,2), (2,2) | triples (0,0,1) and (1,2,2) recomputed from partitions | Checks true; `eulerForm` at the pin is Σdᵢeᵢ−Σ_{a:i→j}dᵢeⱼ, matching Hom(Nᵢ,Nⱼ) | none |
| 5.5 moment map, fibre dimension | λ=0; one orbit; λ·α≠0 | dim R + dim_G R; dim R; empty | consistent with 1.1: fibre dim = dim End − q; sign equals pinned `momentMap` | R03 |
| 6.1 tame ≤ n, wild ≥ n²+1 | n=1; pairs with scalar centraliser | 2; 2n² − (n²−1) = n²+1 | holds by 2.4 | C03 |
| 6.2 semicontinuity, threshold formula | t=0; t>n²; exact stratum s | whole variety; empty, −∞; `dim E_t + t ≥ dim Mod_s + s` at t=s | formula and direction of degeneration correct; [H, Lemma 1] read | N02 |
| 6.3 family count | r=0; finite type | trivial; empty list | proof by cofinite subsets checked | none |
| 6.4 components, additivity | free algebra; Kronecker (1,2) | fibre count gives `μ_g(C)=Σμ_g(Cᵢ)`; 0 vs modality 1 | holds; [CS, 1.1, 1.2, 4.3], [GS, §2.3] read | none |
| 6.5 three loops | d=2n, s=n; d=2 | 4s(d−s)=4n² ≤ d²; End ≥ n²+1; m₂ ≥ 2 | holds; B is not strictly wild (commutative local), consistent with the strict bound | none |
| 7.1 local codimension | Ext²=0, End=𝕜 | n² − 1 + dim Ext¹ − (n²−1) = dim Ext¹ | holds; [GP95, §1.9] read, [G96] not read | none |
| 7.2 algebra laws | HH¹=0=HH³ | orbit dim r² − r + dim Z(A) | matches [GP95, 1.4, 1.6, 1.7] | none |
| 8.2 inertia dimension, good and very good | point with 𝔾ₘ; s=0 stratum | −1 and 0; condition vacuous at s=0 | holds; [S, 2.2.2, 2.2.3, p. 8] and Stacks 0AFR read | C02 |
| 8.3 Soibelman's criterion | Kronecker (1,1); 2δ | p=1 > 0, origin codim 2 > 1; δ+δ gives 2 > 1, hypothesis fails | holds; [S, 3.2.1, 3.2.3] read | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §§0.7, 0.9a | yes | yes | 0.9a carries the level sets of fibre dimension (05F9) |
| 0.2, 2.3, 6.2, 7.1 | SchemeAndStackFoundations §0.7 | yes | yes | local and fibre dimension, semicontinuity |
| 1.2, 1.3 | ReductiveGroups §3.5 | yes | yes | identity component, open and closed of finite index |
| 2.1 | ReductiveGroups §3.1 | yes | yes | closed subgroups |
| 3.1 | ReductiveGroups §§4.2–4.3, Layer 1 | yes | yes | characters and weights of tori; comodules |
| 3.2 | ReductiveGroups §§6.1–6.2, 7.1–7.4, Layers 1, 5, 7C | yes | yes | minimal parabolics are the parabolics of §7.3 of semisimple rank one; Lie–Kolchin in Layer 5 |
| 3.4 | ReductiveGroups §§6.1–6.2, Layer 1 | yes | yes | linear reductivity in characteristic zero |
| 3.5 | ReductiveGroups Layer 5, §§4.2–4.3, 6.2, 7.2, 10A, 10B | yes | yes | simple heads of given highest weight in 10B |
| 3.6 | ReductiveGroups §§3.1, 3.3, 3.5, 4.1–4.3, 6.1, 7.1–7.2, Layer 5 | yes | yes | |
| 3.6 | SchemeAndStackFoundations §§1.13, 1.15–1.16 | yes | yes | torsors, contracted products; representability proved here |
| 4.1, 4.2 | ReductiveGroups Layer 1 | yes | yes | |
| 4.2, 5.1, 5.3 | QuiverRepresentations §§1.1, 2.1, 4.2 | yes | yes | reflection functors with the dimension formula |
| 5.2 | SchemeAndStackFoundations §§0.7, 0.8, 0.9, 0.9a | yes | yes | spreading out, geometric irreducibility on a dense open |
| 5.2 | SieveMethodsAndPrimePatterns §5.4 | yes | yes | the unit "Uniform algebraic point counts" inside §5.4 |
| 5.2 | ExponentialSumsAndCircleMethodPartII §8.10 | yes | yes | |
| 5.4, 5.5 | QuiverRepresentations §§2.1, 4.1 | yes | yes | §4.1 allows oriented cycles |
| 5.5 | McKaySkewGroup §5.1 | yes | yes | relation written in another product convention; the README translates it |
| 6.1, 6.3 | BiserialAlgebras §0.2 | yes | yes | `IsTame` by polynomial families with finite exceptions |
| 6.4, 6.5 | QuiverRepresentations §§0.1, 1.1, 2.1, 3.2 | yes | yes | |
| 7.1 | HochschildHomologyAndHKR §§1.2, 4.2–4.3 | yes | yes | §4.2 states the homotopy 𝕜-linearly; its right-linearity is read off the formula |
| 7.2 | HochschildHomologyAndHKR §§1.2, 3.2–3.3 | yes | yes | centre and derivations |
| 8.1 | SchemeAndStackFoundations §§1.14, 1.18–1.21 | yes | yes | §1.20 has only `I_{BG} = [G/G]`; the general action case is this roadmap's |
| 8.2, 8.3 | VirtualFundamentalClass §§0.2–0.3 | yes | yes | |
| 8.3 | ReductiveGroups §3.3 | yes | yes | quotient by a normal subgroup |
| Scope | LanglandsParameterStacks §2.2; QuiverRepresentations §5.1; QuiverRepresentationsPartII §§2.5–2.7 | yes | yes | deferrals only |

- Source locators checked against the text: 56, in [P21], [P18], [F], [GN], [V], [Akh], [Kn], [K80], [GP95], [S], [CS], [GS], [Hen], [H], CB10 (arXiv v2) and eight Stacks tags (03LM, 045X, 02FZ, 05F9, 0559, 0B2L, 06PB, 0AFR); all agree. Tags 0478, 01TB and 054K of §0.1 were not opened.
- Library declarations opened at the pin: 40 names of the supplier lists, all present (Mathlib `Scheme.Hom.isConstructible_image`, `Scheme.Hom.dense_smoothLocus_of_perfectField`; Tau Ceti `eulerForm`, `titsPolarForm`, `vertexPreReflection`, `orbitClosure`, `StackInGroupoids.inertia` and the rest); one object found that the README does not cite (`TauCeti.QuiverRep.momentMap`, R03).
- Cross-roadmap citations resolved on main: 11 roadmaps, 51 sections or layers, all present.
- Dependency check: `depcheck: 29 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 31 `sorry` warnings and no other message; the elaborated types of the 31 sorried theorems were compared with the README statements, and every instance binder of the `variable` lines is present (the "dropped binder" leads are instance arguments that the printed type shows).
- One-tactic probe by reading: no sorried theorem restates a definition; the only one-step statement is the proved `evalBlocks_mem_actions` (C03).
- Downstream use: modality and the finiteness criterion, 9 clauses: field → Mathlib `IsAlgClosed`; group, variety, action → `GrpObj`, `ModObj` with the instance hypotheses of the file; orbit dimension → Tau Ceti `orbitClosure` and §0.2; strata → §0.2; dimension of a locus → §0.1; maximum → §1.1; finitely many orbits → §1.2.
- Downstream use: Kac's count `dim_{G(α)} I(α) = 1 − q(α)`, `t = 1`, 7 clauses: quiver → Mathlib; positive root → §5.1 with Tau Ceti `vertexPreReflection`; arrow space and group → §4.2; indecomposable locus → §4.2; count → §5.2; multiplicity → §§1.5, 5.2; comparison of the coordinate supremum with the action's modality → §4.2 (text only).
- Downstream use: `dim_G X = dim I([X/G])`, 5 clauses: quotient stack → Tau Ceti `actionQuotient`, SchemeAndStackFoundations §1.21; inertia → Tau Ceti `StackInGroupoids.inertia`; `I ≃ [S/G]` → §8.1; stack dimension → VirtualFundamentalClass §§0.2–0.3; `dim S` → §1.1.

Overlap check: read QuiverRepresentations (main, and the headings of its open revision), ZigzagPreprojective, SchemeAndStackFoundations, BiserialAlgebras, SpeciesAndHereditaryArtinianRings; the geometric quotient is SchemeAndStackFoundations' (§1.17, C01), tame families are BiserialAlgebras' (§0.2, cited), the Dynkin correspondence is QuiverRepresentations' (§5.1, cited); Kac's theorem beyond finite type, Rosenlicht quotients and Sumihiro's theorem have no other owner, so they are this roadmap's (R02 for the last).

Source independence: 14 passages compared with 11 sources, none shared beyond standard phrases of at most seven words; largest share [P21], 10 of 91 locators; contents compared with [P21] (seven sections: introduction, conventions, modality, statement, two auxiliary sections, proof): independent, no layer corresponds to a section. [CB], second with 9 locators, could not be read.

Research link: the layers state Vinberg (1986), Akhiezer (1988), Knop (1995) and Popov (2018, 2021) on modality and complexity, Kac (1980, 1982) and Crawley-Boevey (2001) on quiver parameter counts, Geiß (1995) and Crawley-Boevey–Schröer (2002) on module varieties, and Soibelman (2016) on very good quotient stacks; rests on the sources read.

## Not verifiable

- [CB] (Theorem 3.3, Lemma 3.4, Lemmas 4.1–4.3, Theorem 4.4; sampled for §§0.2, 5.5): publisher page closed; the author's page was refused as not naming the author. [S, §3.2] confirms that Lemma 4.3 is the summand formula.
- [K82] (Theorems A–C, p. 146, §4; sampled for §§1.5, 5.2) and [K83]: publisher pages closed.
- [PV] (sampled for §§1.3, 1.4, 3.4): closed. [P21, §3] and [P18, §2.7] confirm Theorem 4.4, §§5.2 and 6.10 and Corollary 3 of Proposition 5.1 by citation; Theorems 2.3, 3.5 and 4.6–4.9 unconfirmed.
- [GP93, §1.2, p. 27] (sampled for §6.3): closed. The statement was checked by proof only.
- [G96, §§3.3, 3.7] (sampled for §7.1): the author's page was refused as not naming the author; [GP95, §1.9] read instead.
- [Ros], [Su], [LW], [G], [dP], [dP91], [CB13], [CB95], [Gab]: closed or not found in a legal place.
- CB10: the content of pp. 1342–1343 was read in arXiv v2 (its pp. 11–12); the journal page numbers were not seen.
- [V] and [Akh] were read in the Russian originals (pp. 1–13 and 129–130); statement numbers agree, the page numbers of the translations were not seen.
- Ownership against open pull requests was checked with the search over all open heads, not by reading each.

Automatic checks set aside as false positives: the lead that a cited name of the SieveMethodsAndPrimePatterns roadmap occurs nowhere in the pinned libraries (it is that roadmap's own declaration, and is cited as such); the leads that 43 declarations lost a section binder (the binders are present as unnamed instance arguments).

## Source issues

- **Error** in PV at §5.2: the source defines modality through irreducible invariant families for an arbitrary group, as [P18] records (PV itself was not read); it should assume the group connected or pass to the identity component, since a disconnected group may have no such family; affects nothing; corrected in print at [P18], footnote 1 (author version, p. 3).

## For the human reviewers

- **Not tested.** [CB] (9 of 91 locators, second largest share) and [K82] (7) could not be read; wording and arrangement were not compared with them. The largest share, [P21], was read.
- **Licence.** The section "Reading alongside Crawley-Boevey" links three sets of lecture notes on the author's own university page (README lines 589–591); they are unpublished notes, used as reading only, not as locators for targets.
