# Review of TannakianCategories (pull request #3922 at a6cd9c2)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both small corrections of the previous review are repaired: §3.3 now proves `𝒢 ≃ FIB(Rep_k(𝒢))` for every affine gerbe, by a route through §2.2(iii) that agrees with Deligne 1990, 3.4–3.6, and the two Checks name their nonzero base. There is one small correction, not blocking, on a sentence of the pull request's description that makes two roadmaps on main consumers of §1.3. Nothing is left for a human to decide.

## C01 — The description says the torsor dictionary "supplies" comparisons that RelativeFarguesFontaine and VectorBundlesAndIsocrystals own themselves

The summary block of the description says: "Its torsor dictionary supplies the scheme-theoretic comparisons used by RelativeFarguesFontaine and VectorBundlesAndIsocrystals". A reader takes those two roadmaps to consume §1.3. The README says the opposite in "Scope and ownership" (lines 803–805): RelativeFarguesFontaine §7.0 and VectorBundlesAndIsocrystals Layer 6 "own their scheme and adic torsor comparisons; the scheme-theoretic part is an instance of §1.3", and both are on main, earlier than this roadmap, so neither can take anything from it.

Text that would be right: "Its torsor dictionary over a Noetherian base has as instances the scheme-theoretic comparisons that RelativeFarguesFontaine and VectorBundlesAndIsocrystals state over `O_E` and `ℤ_p`".

## Previous findings

The previous review (of `1256f13`) had no finding; its two small corrections:

- C01 — repaired: §3.3 states "prove it is an equivalence (Deligne 1990, (3.2.1) and 3.4–3.6, pp.129–131, with Théorème 1.12(iii) …)", with a route through §2.2(iii), and the classification runs over all Tannakian categories and affine gerbes. No new problem.
- C02 — repaired: §0.2 "Over a nonzero `R`, the zero natural transformation is not a tensor morphism"; §2.1 "equivalent for `B ≠ 0` to finite-dimensional `k`-vector spaces".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 3.3, `𝒢 → FIB(Rep_k(𝒢))` is an equivalence for every affine gerbe | `TORS(G)`; final gerbe; band `μ₂` over ℝ, nonzero class | `Q` trivial torsor, `G_Q = G`, `FIB(Rep_k G) = TORS(G)`; `G_Q = S × S`, `Rep = Vect`, `FIB = ` final; `Q` over ℂ, odd part ℍ-modules, `End(𝟙) = ℝ` | True; Deligne 3.4, 3.6 (Deligne1990 lines 665–676, 728–736) | none |
| 3.3 route, step by step | `G_Q` affine; faithfully flat; `Rep` identification; one-object criterion | 3.6: affine over `S × S`, flat; 1.6: transitive ⇒ faithfully flat (line 135); (3.2.1) line 654; 3.5 lines 677–683, `S ≠ ∅`; §2.2(iii) needs exactly affine, faithfully flat, `S ≠ ∅` | Each step has a provider; *Needs* gained §§2.1–2.2 | none |
| 3.3, classes of Tannakian categories ↔ classes of affine gerbes | both composites | `Rep_k(𝒢)` Tannakian by §2.1 with `ω_Q`; `C ≃ Rep_k(FIB(C))` by §3.2; `𝒢 ≃ FIB(Rep_k(𝒢))` above | True | none |
| 3.3, `A`-gerbes and `H²_fpqc(k, A)`, `A` commutative affine | `A = 0`; `A = μ₂`, `k = ℝ`; `A = μ₂`, `k` algebraically closed | 1 class, `Vect`; `H² = Br(ℝ)[2] = ℤ/2`, 2 categories; `H² = 0`, only `Rep(μ₂)` | True; §4.20 of the supplier is for a small site, the transport to `(Aff_k, fpqc)` is in the target | none |
| 0.2 Check, zero transformation | `R ≠ 0`; `R = 0` | unit component `0 ≠ id_R`; `0 = id` on the zero module, so excluded correctly | True | none |
| 2.1 Check, trivial groupoid | `B ≠ 0`; `B = 0` | `k → B` faithfully flat, descent gives `Vect_fd(k)`; zero category, excluded correctly | True | none |

The rows for the untouched statements stand as in the previous review, of `1256f13`.

- Source locators checked against the text: 7 in 2 sources (Deligne 1990: (3.2.1), 3.4, 3.5, 3.6 on printed pp.129–131, 1.6 on transitivity, Théorème 1.12(iii); Deligne–Milne 3.14, DeligneMilne line 1648–1651, which asks the general case as a question).
- Library declarations opened: none; the diff changes no Lean statement and names no library declaration.
- Cross-roadmap citations resolved: AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.6, 4.12, 4.20 on main; §§2.1, 2.2, 3.2 of this README.
- Title and description read against the head: the supplier list, the layers and the five Lean declarations agree; one sentence of the summary block is C01. "classification by affine gerbes" is now what §3.3 states.
- Automatic checks: all passed on this head. Nothing outside the folder changes.
- Elaboration of `Suggested.lean`: four `sorry` warnings and nothing else. The file is unchanged since `1256f13`.
- Dependency check: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`.

Overlap check: read NonsymmetricTannakaReconstruction, GenericQuantumGroupTensorCategories, TensorFibreFunctorsAndReconstruction and HopfBraidingAndDoubles by scope; the changed passage (gerbes and their representations over `(Aff_k, fpqc)`) shares only gerbes, bands and the `H²` classification, owner AlgebraicModuliForArithmeticGeometry Layer 4, cited; TensorFibreFunctorsAndReconstruction and NonsymmetricTannakaReconstruction both name this roadmap as owner of Tannakian gerbes and the symmetric theory. Nothing else shared.

Source independence: changed passages only: 2 passages (the route of §3.3 and its statement) compared with 2 sources (Deligne 1990, 3.1–3.6; Deligne–Milne 3.14), none shared; largest share Deligne 1990, 23 of 69 source mentions; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: §4.4 states the theorems of Coulembier–Etingof–Ostrik (2023) and Deligne (2002) on symmetric tensor categories of moderate growth; Layers 2–3 are Deligne's (1990) reconstruction theorem and the gerbe of fiber functors, used for non-neutral categories such as motives. Rests on the README's summary and §4.4 and on the Introduction of Coulembier–Etingof–Ostrik.

## Not verifiable

- Saavedra Rivano 1972, III 3.2.5: not read; cited only through Deligne–Milne 3.14.
- Deligne 1990 is an image-only scan read through OCR: the displays (3.2.1) and (3.5.1) are illegible; the surrounding sentences state what they are.

## Source issues

- **Error** in DeligneMilne at 3.14, p.35: the source says that whether an affine gerbe is equivalent to the fibre functors of its representation category is open in general; it should be answered positively by Deligne 1990, 3.4–3.6 with Théorème 1.12(iii); affects a stated result.

## For the human reviewers

- none
