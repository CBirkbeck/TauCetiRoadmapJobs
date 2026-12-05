# GATE-TemperleyLieb~3: answers to human review

Reviewed head `1440f58`. Repairs are committed as `377b4c8` and not pushed. Four comments are answered, numbered in the order they appear:

- **CBirkbeck**, the AI review of `4e43a01`: F01, C01–C07, N01–N04, one question and one note for the human reviewers. These are H01–H14.
- **kim-em**, three replies: the 18:45 reply listing fixes is H15. The 19:17 restructure is H16 and H17. The 19:37 GL₂/PGL₂ restructure is H18.

Every point of the AI review is repaired at the head as the author describes. The Layer 8 restructure is not acceptable as it stands:

- TemperleyLieb is on main, so it may consume only Mathlib, Tau Ceti and roadmaps on main. QuantumGroupsAtRootsOfUnity is an open roadmap, and it consumes TemperleyLieb, which makes a cycle. ReductiveGroups §10A.2 exists only in an open revision.
- This round therefore restores the self-contained characteristic-zero routes of `c7623d41` and keeps the head's improvements that do not depend on those two roadmaps.
- Whether to keep this or move the material elsewhere is the author's and the reviewers' decision. Under the single direction of supply, TemperleyLieb can never consume QuantumGroupsAtRootsOfUnity, even after it merges, because that roadmap consumes Layers 3 and 7 here.

## H01 (CBirkbeck) — applied

At the head the forgetful functor and the monoidal corestriction have one owner, this roadmap:
- §8.2 (README line 1440) constructs, for every bialgebra `H`, the strong monoidal structure on `forget₂ (FGComoduleCat R H) (ModuleCat R)` and on `TauCeti.FGComoduleCat.corestrict f` along bialgebra maps.
- Scope (line 1840) records the ownership, and Downstream consumers (line 1823) names NonsymmetricTannakaReconstruction.
- NonsymmetricTannakaReconstruction, at the head of its pull request, cites "TemperleyLieb §8.2" on its Layer 0.1 *Needs:* line (its README line 183).
- At the pin, `Finite/Monoidal.lean` gives the monoidal structure for any `[Bialgebra R C]` over a `CommSemiring` (line 64), so "commutative or not" is supported.

## H02 (CBirkbeck) — applied

The characteristic-2 Check (now in §8.6, lines 1603–1609, where this round's restoration puts it) reads: "not simple (`isAtom_binaryForms_iff_of_charP`) and indecomposable (`eq_bot_or_eq_bot_of_le_binaryForms_of_disjoint`), so not a direct sum of simples". This replaces the old "`xy` generates them".

Both inferences check at the pin (`SpecialLinear/BinaryForm/Basic.lean`):
- Not simple: line 736 says the forms are simple iff `d + 1 = (a + 1) pᵐ` with `a < p`. At `d = 2`, `p = 2` this needs `3 = (a + 1)·2ᵐ`, which has no solution.
- Indecomposable: line 554 holds over every field.

## H03 (CBirkbeck) — applied

The attribution in §8.10 is gone. The Webs bullet (line 1929) and the References entry (line 2158) now describe the `SL_n` spider, whose case `n = 2` is the Temperley–Lieb category. This matches Cautis–Kamnitzer–Morrison §1.1 (cautis-kamnitzer-morrison-webs lines 71–76: for `n = 2`, objects indexed by ℕ and crossingless matchings) and Theorem 3.3.1 (line 849).

## H04 (CBirkbeck) — applied

All seven occurrences in the README are `TauCeti.FGComoduleCat.corestrict` (`Comodule/Finite/Corestrict.lean` line 53, `FGComoduleCat R C ⥤ FGComoduleCat R D` for `f : C →ₗc[R] D`). No bare `TauCeti.ComoduleCat.corestrict` remains.

## H05 (CBirkbeck) — applied

`Φ` now means only presentedTLEquiv (lines 176, 745, 836, 842). Layer 8 writes the evaluation functor `Γ`, with `Γ̃`, `Γ^z` and `Ψ`, so §8.8's "`Γ(f_n)` (`f_n` transported by presentedTLEquiv)" is unambiguous.

## H06 (CBirkbeck) — applied

§8.4 (lines 1517–1520) now derives symmetry at `A = ±1` from §3.5, over every commutative ring: there `A = A⁻¹`, so the two braidings coincide and are mutually inverse. Recomputed on two strands at `δ = −2`: `(1 + e)² = 1 + (2 + δ)e = 1`, and at `A = −1`, `(−1 − e)² = 1`. §8.4 no longer appeals to §8.5, so its *Needs:* line has no cycle.

## H07 (CBirkbeck) — applied

Layer 8 now carries locators, and each was checked against the text:
- **EGNO**, printed page numbers read from the running heads:
  - Example 2.3.8, p. 28 (egno-tensor-categories line 1795, head "28 2. MONOIDAL CATEGORIES" at line 1794);
  - Exercise 8.4.3 with (8.11), p. 204 (lines 10102 and 10115–10120);
  - §8.27.5, p. 266 (lines 13394–13397, twisting by `ω ∈ H³(Z(G)^∨, ℂ*)`).
- **Kuperberg**, arXiv:q-alg/9712003v1, fetched by the sources service from arXiv:
  - Theorem 2.2 (line 118): Rumer–Teller–Weyl at `a = −2`, with join going to tensor product and stitch to contraction;
  - the ground field has characteristic 0 (line 88);
  - §2.2 (lines 242 and 251–253): the clasped web spaces.

Kuperberg is cited in §§8.5, 8.7 and 8.8 but has no entry in the roadmap's `sources.toml`. The entry needs adding (open-repository text); this job does not edit the manifest.

## H08 (CBirkbeck) — answered

The pull-request description is outside the files this job edits; the author reports updating it at 18:45. After this round it must also stop naming QuantumGroupsAtRootsOfUnity and ReductiveGroups as suppliers. It must describe `injective_spinRep_one` and `range_spinRep_one_eq_centralizer` as stated in characteristic zero again (H16–H18).

## H09 (CBirkbeck) — applied

The README cites no roadmap by pull-request number and calls no roadmap "open": no "PR", `#NNNN` or "open roadmap" remains, and the gate reports `prnum=0`.

## H10 (CBirkbeck) — applied

§8.4 is on the *Needs:* lines of §8.8 (line 1654, "§§4.2, 7.4, 8.4, 8.5, 8.7") and §8.9 (line 1691, "§§3.5, 3.6, 8.1, 8.3, 8.4, 8.5, 8.7").

## H11 (CBirkbeck) — applied

- Kauffman–Lins, which was cited nowhere, is gone from the References.
- Westbury's Gram determinants are now located through Ridout–Saint-Aubin, §1, p. 2 (line 928 and the References entry).
- Wenzl's quadratic recursion (§6.2) is located through its restatement as Morrison, Proposition 2.3 (References, line 2219).

The paragraphs of §§1.2 and 5.2–5.3 that cited Westbury without a locator no longer do.

## H12 (CBirkbeck) — applied

`StarModule` no longer appears in the README. §4.1 (line 722) asks for the lemma `star (r • x) = r • star x` directly, which is what the `R`-linearity of the reflection needs over a bare commutative ring.

## H13 (CBirkbeck) — answered

Yes, both are headlines. `Suggested.lean` states them on `TauCeti.FGComoduleCat K O(SL₂)` through `binaryFormsRep K d := FGComoduleCat.of (binaryForms K d)`, a real body with no `sorry`:
- `nonempty_tensor_iso_biproduct_binaryFormsRep`: the biproduct over `c : Fin (min a b + 1)` of degree `a + b − 2c`, in characteristic zero;
- `existsUnique_nonempty_iso_binaryFormsRep`: every simple object is isomorphic to the forms of exactly one degree, in characteristic zero.

Both elaborate at the pins (signatures below). Recomputed:
- `a = b = 1` gives degrees `2, 0`, and `4 = 3 + 1`.
- `a = 2`, `b = 3` gives degrees `5, 3, 1`, and `12 = 6 + 4 + 2`.
- `c ≤ min a b` keeps `a + b − 2c ≥ |a − b|`, so no truncated subtraction occurs.
- Uniqueness holds because `finrank (binaryForms K d) = d + 1`.

## H14 (CBirkbeck) — answered

No change is needed:
- The References entry (lines 2205–2210) already describes Chen as a Bachelor of Science (Honours) thesis, Australian National University, 2014, on arXiv:1502.06845.
- It is cited for expository statements of Layers 3, 4, 6 and 7.
- The tensor-ideal headline is located in Goodman–Wenzl (Proposition 2.1, p. 8; Corollary 3.2 and Theorem 3.3, pp. 10–11), published in Comm. Math. Phys. 234 (2003).

## H15 (kim-em) — answered

Each claim of the 18:45 reply was checked at `1440f58` (H01–H14) and holds as stated. The one exception is that the later commits `89b6dec2` and `f12f8928` rerouted §§8.5–8.11 through QuantumGroupsAtRootsOfUnity, which H16–H18 answer. The reply's §8.5 locator, "Kuperberg Theorem 2.2 (circle −2, char 0)", matches the source (H07).

## H16 (kim-em) — disputed

**The defect.** Routing Layer 8 through QuantumGroupsAtRootsOfUnity 10.2 and ReductiveGroups §10A.2 breaks the single direction of supply:
- At `1440f58` the dependency check printed `UPWARD: TemperleyLieb (on main) -> QuantumGroupsAtRootsOfUnity (#445) at README lines [1588, 1618, 1705, 1771, 1820, 1845]` and `CYCLE among: QuantumGroupsAtRootsOfUnity, TemperleyLieb`.
- The cycle is real: QuantumGroupsAtRootsOfUnity's own contract "From TauCetiRoadmap.TemperleyLieb" consumes Layer 7 and §3.5.
- §10A.2 exists only in the open ReductiveGroups revision; main's ReductiveGroups has 10A, 10A.1 and 10B.
- The head contradicted itself: the Scope bullet "The modular theory" (on main) states field-level results in characteristic zero and excludes characteristic `p`, while §8.5 claimed tilting equivalences in every characteristic.
- The head's §8.9 applied §8.3 "over every field", but §8.3 needs `2` invertible, so the twist `p = (1 − z)/2` is undefined in characteristic 2.

**The repair.** The routes are restored to the reviewed self-contained text of `c7623d41`:
- §8.5: full faithfulness in characteristic zero from §5.6 and Tau Ceti's `TauCeti.mem_range_permTensorActionAlgHom_iff_forall_commute_tensorPowerRep` (`[Infinite k]`, `[NeZero (d ! : k)]`), after base change to `K̄`.
- §8.6: tensor-power generation, with `TauCeti.SpecialLinear.isFaithful_standardComodule` and linear reductivity.
- §§8.7 and 8.9: in characteristic zero.
- The overview bullets, the How-to-read sentence, the Layer 8 introduction, Dependencies, the Scope ownership sentence and the Tilting bullet follow. The latter two now leave the every-field, every-`q` comparison and its characteristic-`p` cases at `q = ±1` to QuantumGroupsAtRootsOfUnity, which consumes this roadmap.
- The supplier sections "From QuantumGroupsAtRootsOfUnity" and "From ReductiveGroups" are deleted. So is the Andersen reference, cited only "behind QuantumGroupsAtRootsOfUnity 10.2".
- The Tau Ceti Schur–Weyl and faithfulness entries and Mathlib's `AlgebraicClosure` return to the contracts.

**The same defect elsewhere.** §8.3 listed TemperleyLiebOperatorAlgebras §2.1 as an input, but that roadmap consumes this one and comes after it in the merge order. §8.3 now calls the restriction to endomorphism algebras "the sign isomorphism `e_i ↦ −e_i`, the map that TemperleyLiebOperatorAlgebras §2.1 builds", without a *Needs:* entry or a supplier section. The isomorphism follows from §8.3's equivalence, and the relations are verified in its second Check.

**For the reply.** QuantumGroupsAtRootsOfUnity's head says in several places that TemperleyLieb Layer 8 derives its results from that roadmap's 10.2–10.3 (its README lines 48, 84, 1048 and 1082–1083) and owns those consequences (its Scope, line 1169). That roadmap's pull request has to change those passages. It should own its `q = ±1` corollaries in characteristic `p` and cite Layer 8 here for the characteristic-zero forms.

## H17 (kim-em) — disputed

The every-field statements are true, but their only route was QuantumGroupsAtRootsOfUnity 10.2. Both Lean theorems therefore return to their `c7623d41` form:
- `injective_spinRep_one` is `[CharZero K]`, which is §5.6 at `A = 1`, where `[k] = (−1)^(k+1) k ≠ 0`.
- `range_spinRep_one_eq_centralizer` is `[CharZero K]`, from §8.5's route.
- §8.6's tensor-power generation is restored.

Characteristic zero is the generality the roadmap's on-main Scope declares ("The modular theory", README line 1907).

Should the author want the general forms back here, on-main inputs exist, but this round adds neither:
- for the commutant over every infinite field, SchurWeyl §9.3, which states the symplectic first fundamental theorem over every infinite field "with no characteristic restriction";
- for faithfulness over every field, an independence argument: the cup diagrams are unitriangular over ℤ in the standard basis, ordered by Dyck paths.

## H18 (kim-em) — disputed

§§8.10–8.11 as corollaries of QuantumGroupsAtRootsOfUnity 10.2–10.3 carry the same upward dependency (the check flagged head lines 1771 and 1820). The repair:
- Both "Every `q`" paragraphs are deleted.
- §8.10 keeps the head's general TLDetCat R δ and its `Ψ` over every commutative ring, now with `coordinateMap R 2`, since the paragraph works over `R`.
- §8.10 restores the characteristic-zero proof (line 1724): restriction is an isomorphism `Hom_GL₂(V^⊗n ⊗ D_a, V^⊗m ⊗ D_b) ≃ Hom_SL₂(V^⊗n, V^⊗m)` when `n + 2a = m + 2b`, and the space is `0` otherwise. The equivalence then follows from §8.6 for `GL₂` and §8.1.
- §8.11 restores the `z = 1` argument with §§8.2 and 8.6 (line 1751).
- The two characteristic-2 tilting Checks are deleted. They rested on a §8.5 Check that existed only under the tilting route.
- The head's "over every field: TLDetCat K 2 ≅ twist" also failed in characteristic 2, for the reason in H16. It is now stated in characteristic zero.

## Build and gate

- `lake build TauCetiRoadmap.TemperleyLieb.Suggested`: `Build completed successfully (18776 jobs)`. The only warnings are the `module`-system notice and `declaration uses 'sorry'` on the 10 theorems; `binaryFormsRep` has a real body.
- Gate: `gate TemperleyLieb: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check after the repair: `depcheck: 49 roadmaps, 238 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line. Before the repair: the UPWARD and CYCLE lines quoted in H16.

## Elaborated signatures

`#check @name` for all 11 declarations was appended to `Suggested.lean`, elaborated once with the permitted build, and removed. Every binder the README states is in the elaborated type:
- `injective_spinRep_one`, `range_spinRep_one_eq_centralizer`, `spinRep_one_jonesWenzl`, `nonempty_tensor_iso_biproduct_binaryFormsRep` and `existsUnique_nonempty_iso_binaryFormsRep` carry `[Field K] [CharZero K]`; the last also carries `[Simple X]`.
- `binaryFormsRep` carries `(K : Type u) [Field K] ℕ` and lands in `TauCeti.FGComoduleCat K ↑(coordinateHopfAlgebra K 2)`.
- Layers 4–5 are unchanged: `[CommRing R]`, `[Field K] [Algebra K A] [PartialOrder Λ] [Finite Λ]`, and `[CharZero K]` on the classification.

What changed: only the two Lean statements of H17.

## Adversarial pass (statements changed or restored)

| Statement | Instances | Values | Result |
|---|---|---|---|
| Overview bullet: `TLKar K (−2) ≌ Rep(SL₂)`, char 0 | `X_1 ⊗ X_1` | `V ⊗ V ≅ 𝟙 ⊞ Sym² V`, `4 = 1 + 3`; circle `ω(η) = −1 − 1 = −2` | holds |
| §8.5 `Γ` fully faithful, char 0 | `k = 2`; `k = 4`; `n + m` odd; char 2 | `dim End = 2 = catalan 2`; 3 matchings, invariants of dimension 2, `[13][24] = [12][34] + [14][23]`; `Hom(V, 𝟙) = 0`; `[2] = −2 = 0` in char 2, so §5.6's hypothesis fails there | holds; char 0 needed for this route |
| `injective_spinRep_one` `[CharZero K]` | `n = 0, 1, 2` | `TL = K` for `n ≤ 1`; for `n = 2`, `1` and `e` (rank 1, trace `−2`) are independent | holds |
| `range_spinRep_one_eq_centralizer` `[CharZero K]` | `n = 1, 2` | commutant of `SL₂` on `K²` is `K` (dim 1, `TL_1 = K`); on `K² ⊗ K² = Sym² ⊕ Λ²` it is `K × K` (dim 2 = `dim TL_2`) | holds |
| §8.6 tensor-power generation, char 0 | `d = 2`; char 2 | `Sym² V` is a summand of `V ⊗ V`; `binaryForms 2`: `3 = (a+1)2ᵐ` has no solution with `a < 2` (not simple), indecomposable (line 554) | holds; char-2 negative control kept |
| §8.9 `TLKar K 2 ≌ Rep(SL₂)^z`, char 0 | char 2; untwisted target | `p = (1 − z)/2` undefined at `p = 2` (head's "every field" was false); circle `+2` versus `−2` forbids an untwisted equivalence | holds in char 0 |
| §8.10 restriction iso, char 0 | `(2,0)→(0,1)`; `(2,0)→(0,0)`; `(0,a)→(0,b)`, `a ≠ b` | `2 = 0 + 2`: spanned by the cap, matching `Hom_GL₂(V⊗V, D_1)`; `2 ≠ 0`: `t = 2` acts by `4` versus `1`, so `0`; `detᵃ ≠ detᵇ`, so `0` | holds |
| §8.10 `TLDetCat K 2 ≅` twist | parity | `n + 2a = m + 2b` forces `n ≡ m (mod 2)`, so `z_(n,a) = (−1)ⁿ` is natural; needs `2` invertible (char 0) | holds |
| §8.11 `Karoubi (Mat_ TL_even) ≌ Rep(PGL₂)`, char 0 | `Hom(𝟙, V⊗V)`; simples | dim 1 = `catalan 1` (η); dims `1, 3, 5`; `z_V = −1 ≠ 1`, so `V` is not a `PGL₂`-module | holds |
| §8.3 sign isomorphism (now no supplier) | relations | `(−e)² = δe = (−δ)(−e)`; `(−e_i)(−e_(i±1))(−e_i) = −e_i` | holds |
| Overview and Scope statements about QuantumGroupsAtRootsOfUnity | its head 10.2, 10.3 | 10.2 holds "for every field `k` and every `q ∈ kˣ`, including `q = ±1`"; at `q = 1` it gives `Tilt(SL₂)`; it consumes Layer 7 and §3.5 here | accurate |

Duplication: the pinned Tau Ceti has no injectivity or commutant theorem for `spinRep` and no Clebsch–Gordan or classification statement for `SL₂`-comodules. It has only the Lie-algebra statements `TauCeti.Sl2Std.*`, used as a Check. The library-matches file lists no candidate for any Layer 8 declaration.

## Ownership, sources, suspicious text

- **Ownership.** This round adds no construction: every restored passage was in the README at `c7623d41`.
  - Ownership is now one-directional. QuantumGroupsAtRootsOfUnity, open, consumes this roadmap and owns the every-field, every-`q` comparison. This roadmap, on main, owns the classical case in characteristic zero.
  - NonsymmetricTannakaReconstruction consumes §8.2.
  - Checked against the open heads of QuantumGroupsAtRootsOfUnity and NonsymmetricTannakaReconstruction, and against ReductiveGroups on main. That §10A.2 is defined only by the open ReductiveGroups revision comes from the overlaps listing; that head was not opened.
- **Sources.** Only one manifest entry is missing: Kuperberg (H07).
- **Suspicious text.** None found in the reviews or in the fetched sources.
