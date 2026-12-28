# Repair report: CrystalsAndSyntomicWindowsPartVI, design, round 2

Files changed: `packages/CrystalsAndSyntomicWindowsPartVI/design/README.md`,
`packages/CrystalsAndSyntomicWindowsPartVI/design/plan.json` (mirrors, round-trips in the file's own
JSON format, `validate_plan` returns no problem) and `packages/CrystalsAndSyntomicWindowsPartVI/sources.toml`
(the KT03 locator). The review lists one finding (F01), five small corrections and three format notes.
Each has its own section below. No section id, layer id or target id changed.

## F01 (P2) — applied

3.5 Check: "the constant presheaf `ℤ/p` on `Spec 𝔽_p` is valid" became "the presheaf
`U ↦ Γ(U, ℤ/p)` of sections of the constant sheaf is valid by (ii), `H¹ = Hom(Ẑ, ℤ/p) = ℤ/p`". New
Check: the constant presheaf has stalks but is not valid (`Spec(𝔽_p × 𝔽_p)`: `(ℤ/p)²` against `ℤ/p`;
empty chart: `0`). Plan tests mirrored.

## C01 (small correction) — applied

No README edit: the filed family citations stay. The report records (`## Filed text`, `## Checks`)
that the section check refuses them today. There are 28 lines, because C03 adds
AbelianDualityAndLiftingPartII §1.2 to 2.4's Needs. The package stage re-resolves each citation, and
the intake places this roadmap after the six suppliers.

## C02 (small correction) — applied

Conventions, *Acceptance test*: 2.4(d), 2.3(b) and WinCmp were dropped from the Lean plan; they are
not headlines and stay in the README. The plan keeps 0.8(c)–(f), with their definitions, and 2.2(h).
The paragraph now says that the window (3.6(b)) is not statable: it needs étale Godement cochains,
which neither pin has, and the chart sheaf of a coefficient system.

## C03 (small correction) — applied

2.4, new opening: the three statements are assumed in the generality of their homes, and `A` lies
within it. It is an abelian scheme, having a universal vector extension (AbelianDualityAndLiftingPartII
§1.2(c)), and `G` is a principal ideal domain. The routes use the statements only at `X`'s data,
listed. 3.7(c)(iii) points there. 2.4's Needs and Dependencies add §1.2.

## C04 (small correction) — applied

References, [KT03]: "the main theorem of Chapter I, p. 541" became "p. 541 (the rank and
leading-coefficient formulas when one primary part of `Ш` is finite), as cited in [OAI26TCD], §1.1".
The `sources.toml` locator changed the same way. Checked at OAI26TCD line 50 (printed page 2):
"[39, p. 541]".

## C05 (small correction) — applied

The Conventions already tie SchemeAndStackFoundations §§2.26 and 2.27 to RankGapsOnThickCrosses' two
titles, and the Needs lines cite them by layer and title. The Dependencies paragraphs of Layers 2
and 3 now give the title beside each bare §2.26 and §2.27. Whichever of the two pull requests merges
second renumbers its additions, and these citations can then be followed by title.

## N01 (format note) — applied

The pairing class `P` became `𝒫` in 2.4(c), the 2.4 opening, 3.7(e), (g) and plan 3.7e. The matrix
`B = P mod ρ` of 2.3(d) became `P₁`, after `d₁` and `θ₁`. In Layers 2–3, `B` now names only the dual
group and the filed `B` of 3.7(a), (b). `k` and `a` are filed and kept.

## N02 (format note) — applied

Conventions: `ℓ` is now "the subfield of `k((T))` of series returning under `a`", with all
coefficients in one finite subfield of `k`. The 2.2 Check now defines `ε_∞`: the derivation at `∞`
sends `T^i` to `ε_∞·i·T^i`, with `ε_∞ = −1` (parameter `T⁻¹`, CrystalsAndSyntomicWindows §1.1(h)).
The plan test is mirrored.

## N03 (format note) — applied

Conventions: a strictly henselian ring is Tau Ceti's `TauCeti.IsStrictlyHenselianLocalRing`, a
henselian local ring with separably closed residue field (`TauCeti/RingTheory/Henselian/Strict.lean`,
line 99, at the pin). The name was added to the Needs of 2.4 and 3.5, their Dependencies, `### From Tau Ceti` and the
plan prerequisites of 2.4a, 2.4c, 2.4e and 3.5d.

## Answers to the questions for the author

- *The isomorphism with `CochainComplex.mappingCocone`.* Computed at the pinned Mathlib
  (`Algebra/Homology/HomotopyCategory/MappingCone.lean`, `d_fst_v`, `d_snd_v`; `MappingCocone.lean`,
  `fst`, `snd`; `HomComplexShift.lean`, `leftShift`; `Shift.lean`, `shiftFunctor_obj_d'`):
  - the cone's differential is `(x, y) ↦ (−dx, φx + dy)`;
  - the cocone is its shift by `−1`, which multiplies `d` by `−1`;
  - `mappingCocone.fst` carries its explicit minus and the sign `(−1)^1` of `leftShift (−1) 0`, so it
    reads `x`;
  - `mappingCocone.snd` carries the sign `(−1)^2`, so it reads `y′`.

  So in the `fst`/`snd` coordinates the cocone's differential is `(x, y′) ↦ (dx, −f x − dy′)`, and
  `(x, y) ↦ (x, −y)` is a chain isomorphism from the fibre. Witness: for `f = id_ℤ` in degree 0, the
  fibre has `d x = (0, x)`, which maps to `(0, −x)`, the cocone's `d x`. 1.1 now names these
  coordinates. `.snd` was added to the Needs of 1.1, the Mathlib contracts and the plan prerequisites of 0.8a.
- *3.5(a), "by `F.pre`'s restriction maps".* The parenthesis was wrong for a general presheaf on
  charts, which has no restriction maps, so it was removed. The route now describes the sheaf as in
  (a): families of stalk elements that are locally germs. For a valid presheaf, its sections over a
  chart are exactly the germ families of the chart's group.

## Checks

The dependency check, run after the last edit:

    candidate: CrystalsAndSyntomicWindowsPartVI is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
    depcheck: 179 roadmaps, 1068 edges, 0 problem(s)

It shows no UPWARD and no CYCLE line.

The section check, run after the last edit, gives 28 findings, all of the form `UNRESOLVED: … <family
supplier> §<id>: no roadmap has that name`. By citation:

- AbelianDualityAndLifting §1.1 ×4
- AbelianDualityAndLiftingPartII §1.1 ×1, §1.2 ×2, §3.5 ×2
- CrystalsAndSyntomicWindows §1.1 ×4, §2.3 ×2, §3.4 ×2
- CrystalsAndSyntomicWindowsPartII §1.1 ×1, §1.2 ×1, §2.4 ×3, §3.5 ×2
- CrystalsAndSyntomicWindowsPartIV §3.4 ×3
- NeronModelsAndHeights §1.1 ×1

The check also printed `sections: citations of roadmaps not on main read against the head of the open
pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)`. It
gave no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The UNRESOLVED lines are the filed family
citations of C01: those six roadmaps are board packages with only a filed text and a triage. None is
on main, in the merge order or in an open roadmap pull request (checked with `ls` of the board
packages, ORDER and the content checkout). The one line added in this round, AbelianDualityAndLiftingPartII
§1.2 on 2.4's Needs, is of the same kind. 2.4 uses that clause (C03), and 2.3 already cites it.

`roadmaps resolve` gave the same seven leads as before, all family suppliers, and no Lean name it
cannot find. `TauCeti.IsStrictlyHenselianLocalRing` and `CochainComplex.mappingCocone.snd` were
checked by hand at the pins.

Lean: a design has no `Suggested.lean`, so nothing was elaborated and no `#check @` file was run. The
plan validator (`design.validate_plan`) returns `[]`. The design summary reads "4 layers, 8 targets,
26 tests, 0 gaps"; the one new test is F01's Check.

## Adversarial pass (new and changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.5 Check, sections presheaf of `ℤ/p` on `Spec 𝔽_p` | charts `Spec(𝔽_p^m)`, `m = 0, 1, 2` | presheaf `0, ℤ/p, (ℤ/p)²`; sheaf the same; `H¹ = H¹(Ẑ, ℤ/p) = Hom(Ẑ, ℤ/p) = ℤ/p` | valid, not acyclic | corrected (F01) |
| 3.5 Check, naive constant presheaf | charts `m = 0, 2` | presheaf `ℤ/p`, `ℤ/p`; sheaf `0`, `(ℤ/p)²`; restricts (same element), has stalks (identity germs) | has stalks, not valid | added (F01) |
| 3.5(a)(iv) against the same point | structure presheaf of `Spec 𝔽_p` | `H¹(Ẑ, 𝔽̄_p) = 0` (additive Hilbert 90) | (iv) holds; the Check's contrast stands | none |
| 2.4 opening: `A` within the homes | filed homes: CSW I §4 (abelian schemes with a UVE), CSW II §4 (any commutative group), CSW II §5(e) (dual pairs over a PID with `p = 0`); ADL-II filed §2(c) | a UVE asks "`A` is an abelian scheme"; `𝔽_p[T, T⁻¹]` is a localisation of the PID `𝔽_p[T]`, and `p = 0` in it | all three cover `(A, U)` and `(A, B, 𝒫)` | opening added (C03) |
| 2.4 opening: data used | OAI26lib ProbeExact.lean, lines 54–73 and 140–166 | `AS.vtil_injective` at `U` over `X.S`, maps `r`, `Frob∘r`; `Cartier.injective`, `Cartier.exact_C` with the unit `p`-basis; `RestrictedV.rpower_fro` at `DualPair A A' P` | only `X`'s data | stated (C03) |
| 3.7(c)(iii) pointer | its route (c)(iii) | uses 2.4(e)(ii)–(iv) at each Euler lift over a strictly henselian ring | same generality | pointer (C03) |
| Acceptance test: 3.6(b) not statable | the pinned Mathlib and Tau Ceti, searched for Godement | Tau Ceti `Topology/Sheaves/Godement/Basic.lean` (sheaves on topological spaces) only; nothing on étale sites; Mathlib none | not statable | stated (C02) |
| 1.1, cocone coordinates | `f = id_ℤ` in degree 0 | fibre `d x = (0, x)`; cocone in `fst`/`snd` `d x = (0, −x)`; image of `(0, x)` is `(0, −x)` | chain map | clause added (question 1) |
| 2.2 Check, `ε_∞` | `ε_∞ = −1` and `+1` | `δ_∞(T⁻¹) = T⁻¹`, resp. `−T⁻¹`; `ι_∞(δT) = T⁻¹` | only `−1` | defined (N02) |
| Conventions, `ℓ` | `Σ c·Tⁱ` with `c ∈ 𝔽_(p²)`; `Σ gᵢTⁱ` with `gᵢ` generating `𝔽_(p^(i!))` | `a²` fixes the first; no power of `a` fixes the second | in `ℓ`, not in `ℓ` | defined (N02) |
| 2.3(d)(2) with `P₁` | `ν v` zero on `I_vec` | `ν(D v) = 0`, so `d₁(ins v) = −P₁((ν v)^(p))` | unchanged up to notation | renamed (N01) |
| strictly henselian | `𝔽̄_p`, `𝔽_p`, `ℤ_p` | the first is one; `𝔽_p` is not (residue field not separably closed); `ℤ_p` is not | the Tau Ceti class is the one meant (a local ring) | named (N03) |
| [KT03] locator | OAI26TCD lines 50 (p. 2) and 3135–3136 (p. 63) | `[39, p. 541]` for the rank and leading-coefficient formulas; `pp. 537, 541` for the conditional theorem | as cited | corrected (C04) |
| 3.5(a) route, sheaf | a presheaf on charts with no restriction maps | sheaf sections = locally-germ families; valid ⇒ chart sections = germ families of the chart's group | well defined | parenthesis removed (question 2) |

## Beyond the filed text

- The 3.5 Check *The constant presheaf is not valid* (F01's negative control).
- Conventions: the definition of a strictly henselian ring by Tau Ceti's class (N03), and the clause
  defining `ℓ` (N02).
- The opening of 2.4 on the generality and the data of the three statements (C03).
- The 1.1 clause naming the `fst`/`snd` coordinates, and the 3.5(a) route sentence.
- The Acceptance-test paragraph, which is the design's and not filed (C02).

## For the maintainers

- **The six family suppliers (C01).** Their sections cannot resolve until they have roadmap text.
  The package stage re-resolves every citation of them; the ids are the triages' layering. The review
  offers a route for 2.4(a) that needs no Addition 3: `x ↦ x − L·x^(p)` is étale with surjective
  geometric fibres, and a section exists over a strictly henselian ring. It is not adopted here. The
  filed route cites Addition 3, and the short route would add its own inputs (Lang–Steinberg over an
  algebraically closed field, and sections of étale schemes over a strictly henselian ring).
- **SchemeAndStackFoundations ids (C05).** Seven open pull requests add a §2.26, and three of them also add a
  §2.27, to that roadmap. This design means RankGapsOnThickCrosses' two sections. If another of those
  pull requests merges first, RankGapsOnThickCrosses' additions take new ids. Then the bare ids in the
  Conventions, 1.1(e), (i), the route of 2.2(e)(ii) and the Dependencies paragraphs must follow them.
- **Names other roadmaps cite.** None changed: no section, clause or Lean name was renamed. The
  letters `𝒫` and `P₁` are local notation.
- **Sources.** Nothing was fetched. KT03 stays uncertified and was not requested again. No
  `needs-references.toml` entry was written.
- **Ownership against open pull requests.** The round adds no construction. The one new library name
  is Tau Ceti's own class.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Conventions (rings of the punctured line: `ℓ` "returning at the ends") | Conventions, second bullet | reworded: `ℓ` defined as in CrystalsAndSyntomicWindows filed §1(a) (N02) |
| §1 (fibre "via `(x, y) ↦ (x, −y)`") | 1.1, *Complexes* | reworded: the formula is read in Mathlib's `fst`/`snd` coordinates; the statement is unchanged |
| §3(d) (`B = P mod ρ`) | 2.3(d) | reworded: the letter `P₁` (N01); identities unchanged |
| §4 (the classes (Cart), (AS), (RV); the dual pair `(B, P)`; strictly henselian) | 2.4, opening and (a)–(e) | reworded: the classes stay universally quantified as filed, and the opening says which data the routes use (C03); the letter `𝒫` (N01); "strictly henselian" is Tau Ceti's class (N03) |
| §5(a) route (sheaf attached to the presheaf) | 3.5(a) route | reworded (question 2); statements unchanged |
| §7(c)(iii), (e), (g) (classes; "a class P making them a dual pair") | 3.7(c)(iii), (e), (g) | reworded: pointer to 2.4's opening; the letter `𝒫` (N01) |
| Citations of CrystalsAndSyntomicWindows Parts I, II and IV, AbelianDualityAndLifting and its Part II, and NeronModelsAndHeights | Needs lines of 1.1, 2.2–2.4, 3.5–3.7 | same; refused today by the section check (`UNRESOLVED … no roadmap has that name`, 28 lines), as C01 records; the package stage re-resolves them |

## Doubts about the filed text

None new.
