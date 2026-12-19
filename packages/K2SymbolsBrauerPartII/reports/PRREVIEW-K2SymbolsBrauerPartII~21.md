# Review of K2SymbolsBrauerPartII (pull request #7211 at 1580e81)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `f50dae0`. Checked: the eleven changed passages (overview, the rewritten route and Needs line of §2.4, the Layer 2 Dependencies, the Needs lines of §§5.0b, 5.0c, 5.1 and 5.2, two paragraphs of §5.2, the scope paragraph, and the Tau Ceti, KTheoryFiniteLocalFields and SeveriBrauerVarietiesAndMerkurjevSuslin contracts), the Tau Ceti theorem that §2.4 now transports, the supplier sections cited, the Weibel, Milne and Tate locators of the changed passages, the record against the merge base, and the elaboration. No finding remains in this folder: the second ownership of §2.4 is repaired from this side, and the mutual supply with SeveriBrauerVarietiesAndMerkurjevSuslin is the deferred finding D01, which stands and can only be settled in that roadmap's folder. Two small corrections, one of them on untouched text, and no format note. Nothing is left for a human to decide.

Previous findings:

- R01 — not repaired: deferred (D01)
- R02 — repaired in this folder. §2.4 keeps its statement and Checks, and its route is now "The pinned Tau Ceti proves this equality on symbols … Transport it to this roadmap's carriers", naming `TauCeti.ClassFieldTheory.brauerGroupEquivBr_brauerClass`; the cochain computation is gone from this README. SeveriBrauerVarietiesAndMerkurjevSuslin §1.5 still plans the same cochain proof, which is that folder's to settle (it is a new roadmap and the library has the theorem).
- C01 — repaired: the scope paragraph now ends its KTheoryFiniteLocalFields list before "SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 owns the bijectivity of that map in degree two".
- C02 — repaired: `### From SeveriBrauerVarietiesAndMerkurjevSuslin` lists §§1.2, 1.6 and 3.2 with the sections that use them.
- C03 — repaired, partly: the description now says "the graph between sections stays acyclic. Between roadmaps the two cite each other"; its list of the cited sections is incomplete (C01 below).
- C04 — not repaired; untouched text (C02 below).
- N01 — repaired: both shorthands now read "SeveriBrauerVarietiesAndMerkurjevSuslin §3.2".

## C01 — The description lists §§1.2, 1.3, 2.1 and 2.2 as what SeveriBrauerVarietiesAndMerkurjevSuslin cites from this roadmap, but it cites §2.3 as well, and another sentence says it cites these objects from Tau Ceti

The description's paragraph on this roadmap says: "`SeveriBrauerVarietiesAndMerkurjevSuslin` cites §§1.2, 1.3, 2.1 and 2.2 of this roadmap." At this head that roadmap also cites §2.3: in the route of its §1.5 ("the matrix corner of K2SymbolsBrauerPartII §2.3"), on the Needs line of its §1.5 ("K2SymbolsBrauerPartII §§1.2, 1.3, 2.1, 2.2, 2.3") and in its contract ("Only §§1.2, 1.3, 2.1, 2.2 and 2.3 are used"). The description's paragraph on that roadmap says instead that "the cyclic symbol algebra, the Brauer symbol … and the class of the symbol algebra are cited from Tau Ceti"; its README at this head names neither `TauCeti.SymbolAlgebra` nor `TauCeti.ClassFieldTheory.brauerGroupEquivBr_brauerClass`, and takes the algebra from §2.1 here. A reader cannot tell from the two sentences which way the supply runs.

Would read: "`SeveriBrauerVarietiesAndMerkurjevSuslin` cites §§1.2, 1.3 and 2.1–2.3 of this roadmap", with the sentence about Tau Ceti brought into line with whichever the head does.

## C02 — Untouched text: README §§1.4 and 2.1–2.3 and `Suggested.lean` — the pinned Tau Ceti realises the Brauer symbol on symbols, the symbol algebra, its splitting and its matrix corner

At the pin Tau Ceti has the following, none named on an `*In Tau Ceti:*` line of these sections:

- `TauCeti.SymbolAlgebra` (the same three relations on `FreeAlgebra R (Fin 2)`, with `yx = ζxy`), `TauCeti.SymbolAlgebra.isCentral`, `TauCeti.SymbolAlgebra.isSimpleRing`, `TauCeti.SymbolAlgebra.finrank_eq`, `TauCeti.SymbolAlgebra.baseChangeAlgEquivMatrix` and `TauCeti.symbolAlgebra_matrix_corner`, for §§2.1–2.3;
- in `NumberTheory/ClassFieldTheory/Brauer/Kummer/Symbol.lean`, `TauCeti.ClassFieldTheory.brauerSymbol` on `SymbolGroup K` with `brauerSymbol_symbol`, its quotient `brauerSymbolMod` with the uniqueness statement `eq_brauerSymbolMod`, and `brauerSymbolClass` with `brauerGroupEquivBr_brauerSymbolClass`, which are the symbol value, the m-torsion, the uniqueness and the exported algebraic class of §1.4's API.

`Suggested.lean` restates three of the Layer 2 results with `sorry` on its own presentation of the same algebra (`symbolAlgebra_isCentralSimple`, `symbolAlgebra_split`, `symbolAlgebra_matrix_corner`), and its module docstring says the algebra/Brauer dictionary is not statable for lack of a K₂ carrier, while the library now states and proves it on its symbol group.

For a separate pull request: name the declarations under each item; the three theorems would then leave `Suggested.lean`, and the docstring's sentence would say what the dictionary still lacks. This pull request's §2.4 already names the library theorem it rests on, so nothing in the change depends on this.

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.4 (sample): [A_ζ(a,b)] = β_ζ{a,b}, by transport of `brauerGroupEquivBr_brauerClass` | ℚ₇, m=3, ζ≡2, (3,7); swap of arguments; m=1 | α³=3: Frob(α)/α=3²≡2=ζ, so σ=Frob, inv=v(7)/3=1/3; library: β(a,b)=−β(b,a), so (7,3) gives −1/3; n=1: both 0 | holds | none |
| §2.4: relation and hypotheses of the library theorem against §2.1 | relation order; n; reducible radical | library `Rel.y_mul_x`: yx=ζ·xy, as §2.1; `[NeZero n]`, ζ primitive, a,b∈Kˣ covers m≥2 invertible; proof passes through degree-d corner, d∣n | holds | none |
| §2.4: F₇((t)) Check under the new route | m=3, ζ=2, (2,t) | α³=2: Frob(α)/α=2²=4=ζ², σ=Frob²; inv = v(t)·2⁻¹/3 = 2/3 | holds | none |
| §2.4 Needs now §§1.1–1.5 | section graph | §1.5 needs §§1.2–1.4; §2.4 needs 1.5; no section of Layer 1 needs 2.4; section check 0 findings | acyclic | none |
| Overview: SBV proves h an isomorphism | ℝ, m=2; 𝔽_q; ℚ, m=3 | ℝ: K₂/2=ℤ/2 on {−1,−1}, H²(ℝ,ℤ/2)=ℤ/2; 𝔽_q: 0, 0; ℚ: SBV §3.2 needs no root of unity | holds | none |
| §5.0b (sample): SBV §3.2 for the applications | ℝ, ℓ=2; separably closed | Tate 3.5(b): injective h_ℓ ⇒ kernel = ℓ-divisible part; ℝ: ℤ/2 ≅ ℤ/2; closed field: 0, 0 | holds | none |
| §5.0c (sample): SBV §3.2 added | ℚ, ℓ=2; 𝔽₃(t), ℓ=2 | SBV §1.6 is number fields only; §3.2 covers 𝔽₃(t) since 2≠3; §3.2 is the one cited | holds | none |
| §5.1: SBV §3.2 added | ℚ₇, ℓ=3; 𝔽₂((t)), ℓ=3; ℂ | ℚ₇: both sides order gcd(3,6)=3; 𝔽₂((t)): gcd(3,1)=1, both 0; ℂ: 0, 0 | holds | none |
| §5.2: number field by SBV §1.6 (Tate 5.1), global by SBV §3.2 | ℚ, ℓ=2; 𝔽₃(t); ℓ^r=4 | SBV §1.6: number field, prime p, injective; Tate 5.1: bijective for global F, ℓ prime; r≥2 only through §3.2 (every m invertible) | holds | none |
| Scope paragraph | list read after the repair | KTFLF §§3.0a, 3.1–3.3, 7.3, 1.1, 1.8 precede the SBV sentence; SBV §3.2 = Merkurjev–Suslin, §1.6 = injectivity mod p, number field | holds | none |
| Tau Ceti contract sentence | file, binder, target | `Brauer/Kummer/SymbolAlgebra.lean`; `{n} [NeZero n] (hζ : IsPrimitiveRoot ζ n) (a b : Kˣ)`; value `kummerBrauerClass ζ hζ a b` = `h2MuToBr` of `(kummerCupPairing ζ hζ).cup 1 1 (κ a) (κ b)` | holds | none |
| SBV contract: §1.2 symbol, §3.2 bijective, §1.6 injective | m=1; no root in F | SBV §1.2: every k, every m invertible, no root of unity, {a,b}↦κ(a)∪κ(b); m=1: zero groups; §3.2: m>0 invertible | holds | none |
| `symbolAlgebra_matrix_corner` (C02) | m=4, a=c², c nonsquare | d=2, s=2; dimensions 16 = 2²·4; library theorem has the same generator images | holds | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | QuadraticFormInvariants §7B | yes, main | yes: comparison of the Brauer group with H², quaternion case | |
| 5.0b | KTheoryFiniteLocalFields §3.0a | yes, this head | yes: the map; field diagonal of cl is the Galois symbol | |
| 5.0b | SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 | yes, this pull request | yes: bijective, every field, m invertible | D01 |
| 5.0c | K2SymbolsBrauer §10.32c | yes | yes: function-field finiteness, characteristic prime | |
| 5.0c | K2SymbolsBrauer §11.2 | yes | yes: Dedekind localisation, boundary = tame symbol | |
| 5.0c | K2SymbolsBrauer §§12.2–12.3 | yes | yes: tame-kernel sequences | |
| 5.0c | ArithmeticKTheory §§6.1, 6.3 | yes, this head | yes: even groups, real dyadic table | |
| 5.0c | KTheoryFiniteLocalFields §3.0a | yes | yes | |
| 5.0c | SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 | yes | yes, function fields included | D01 |
| 5.1 | KTheoryFiniteLocalFields §3.0a | yes | yes | |
| 5.1 | SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 | yes | yes: every ℓ^r, ℝ, ℂ | D01 |
| 5.1 | K2SymbolsBrauer §§5.13–5.15 | yes | yes: divisibility in tensor quotients, real positive-entry subgroup | |
| 5.2 | KTheoryFiniteLocalFields §3.0a | yes | yes | |
| 5.2 | SeveriBrauerVarietiesAndMerkurjevSuslin §§1.6, 3.2 | yes | yes: number field, prime, injective; bijective in general | D01 |
| From SeveriBrauerVarietiesAndMerkurjevSuslin | SeveriBrauerVarietiesAndMerkurjevSuslin §§1.2, 1.6, 3.2 | yes | yes | |

- Source locators checked: 5. Weibel III.6.9.2, p.241 (weibel line 13893) and Remark 6.10.4, p.243 (weibel line 14004), pages from the printed footers; Milne III.4, Steps 1–2, pp.111–112 (milne lines 5019–5067); Tate, Theorem 3.5 and corollary, p.265 (tate lines 354–360); Tate, Theorem 5.1 (tate line 493).
- Library declarations opened at the pin: 8. `TauCeti.ClassFieldTheory.brauerGroupEquivBr_brauerClass` (NumberTheory/ClassFieldTheory/Brauer/Kummer/SymbolAlgebra.lean), `kummerBrauerClass` and `kummerBrauerClass_antisymm` (Brauer/Kummer/Basic.lean), `h2MuToBr` (Brauer/Torsion.lean), `brauerGroupEquivBr` (Brauer/CentralSimple/Basic.lean), `TauCeti.SymbolAlgebra.Rel` (Algebra/SymbolAlgebra/Basic.lean), `TauCeti.SymbolAlgebra.brauerClass` (CentralSimple.lean), `TauCeti.symbolAlgebra_matrix_corner` (Radical.lean), `brauerSymbol` (Brauer/Kummer/Symbol.lean).
- Cross-roadmap citations resolved: 15, the table above.
- Record: the README at the merge base and at this head has the same 5 layers and the same section ids; one heading added (the new contract); no Lean declaration added, removed or restated. §2.4 keeps its statement and its five Checks; only its route shrank to the library theorem it names.
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 181 edges, 0 problem(s)`; it does not see the new roadmap of this pull request, so it does not show D01. Section check: `sections: 0 finding(s) against f50dae0cdcdd`.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else; the file is unchanged by this pull request.
- Overlaps: no other open pull request changes this roadmap, and none drops an id cited here.
- Downstream-use check: not made (review of a change).

Overlap check: read KTheoryFiniteLocalFields, K2SymbolsBrauer, ArithmeticKTheory (main and this head) and SeveriBrauerVarietiesAndMerkurjevSuslin (this pull request). Shared: the degree-two norm-residue map, owner KTheoryFiniteLocalFields §3.0a, identified with SeveriBrauerVarietiesAndMerkurjevSuslin §1.2; its bijectivity, owner SeveriBrauerVarietiesAndMerkurjevSuslin §3.2; β_ζ{a,b}=[A_ζ(a,b)], proved in Tau Ceti, recorded here as §2.4 and still planned again in SeveriBrauerVarietiesAndMerkurjevSuslin §1.5 (that folder's review); the symbol algebra, §§2.1–2.3 here, realised in Tau Ceti.

Source independence: changed passages only: 11 changed passages compared with 3 sources (weibel III.6.9–6.10.4, milne III.4, tate Theorems 3.5 and 5.1), none shared beyond theorem names; largest share weibel, 21 of 57 source mentions; contents not compared (no layer added, removed or reordered).

Research link: Layer 5 states Tate's theorems on K₂ of global fields (Tate 1976, Inventiones 36), which rest on the Merkurjev–Suslin theorem (1982) that SeveriBrauerVarietiesAndMerkurjevSuslin plans; Layers 2–4 are the cyclic-algebra and norm-residue dictionary of Weibel III.6.9–6.10. This rests on the README's statement of purpose and on tate §§3–5.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets rest on Tate, Inventiones Mathematicae 36 (1976), venue read from the scan's running heads, pp.257–274, and its GDZ record; and on Weibel, The K-book, AMS Graduate Studies in Mathematics 145 (2013).

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
