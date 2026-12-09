# Review of AnabelianGeometryAndNonabelianChabauty (pull request #4811 at 27d4498)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `7d85c93`. The change is the new §2.14 (the unipotent étale category of a connected normal variety over an algebraically closed field, with its `H¹` isomorphism, `H²` injection, lifting criterion and finite towers) and one consumer line; its four clauses, its route and its five Checks were recomputed on `𝔸¹` in characteristic p, `𝔾_m`, an elliptic curve, `ℙ²` and a finite-order character, and its supplier citations were resolved on `main`: no finding. Two small corrections (the *Needs:* line omits the owner of the comparison of group and Lie algebra cohomology that the clause on `H²(u_x)` uses; the section has no source locator) and three format notes (one in untouched text) remain, none blocking; nothing is left for the human reviewers to decide.

## C01 — The *Needs:* line of §2.14 omits the owner of the comparison between the cohomology of `U_x` and that of its Lie algebra, which the clause on `H²(u_x)` uses

An implementer of the last sentence of (b), "`H^1(u_x)=H^1_et(X,ℚ_ℓ)` and `H^2(u_x)` embeds in `H^2_et(X,ℚ_ℓ)`", needs `Hⁱ(U_x,ℚ_ℓ) ≅ Hⁱ(u_x)` for a pro-unipotent group in characteristic zero. None of the sections the line names states it (§1.3, §§2.1–2.3, InverseGaloisAndArithmeticFundamentalGroups §IG.0.3, EtaleCohomologyFoundations §§F.0.2, F.3, F.4.5), and Lie algebra cohomology is defined nowhere in this README. CohomologyOfGroupSchemesAndCurrentAlgebras, on `main`, owns it: its §3.3 proves `Hⁿ(U,M) ≅ Hⁿ(Lie U,M)` for a smooth unipotent U of finite type in characteristic zero, and its §1.3 passes rational cohomology through filtered colimits of Hopf algebras, hence to the pro-unipotent `U_x`. That roadmap does not cite this one, so the edge creates no cycle. In the same line, the route of (c) uses a scheme-theoretic section of a surjection of unipotent groups, which is part (b) of the Layer 2 preamble "Unipotent groups and their homogeneous quotients in characteristic zero"; the line does not list the preamble.

The smallest repair adds "CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3, 3.3" and the preamble's anchor to the *Needs:* line (a matching line could go in the supplier contracts). It also makes the description's sentence "Units without a source line derive their statement from the sections named in their `*Needs:*` line" true of §2.14.

## C02 — §2.14 states a comparison theorem without a locator

A reader cannot check (b) against the literature: §2.14 cites no source, and it is the only numbered section of Layer 2 without one. The first step of its route, that `H²` of the `ℚ_ℓ`-pro-unipotent completion injects into continuous `H²` of `π₁^ét(X,x)` for every unipotent coefficient module, is not a statement of any section the *Needs:* line names. The route's argument for it is correct (an extension of unipotent representations of `π₁` is unipotent, so the unipotent category is closed under extensions and its Yoneda `Ext²` injects). The smallest repair adds the locator of a published statement of the `H¹` isomorphism and `H²` injection for unipotent completions, or one sentence saying that the route given is the proof.

## N01 — Layer 2's Dependencies paragraph does not list §2.14's new inputs

The paragraph that collects the inputs of Layer 2 (line 5392) lacks §1.3 and EtaleCohomologyFoundations §§F.3 and F.4.5, which §2.14 needs.

## N02 — "Tau Ceti continuous group cohomology" in §2.14's *Needs:* line names no declaration

§1.3 already names the carrier, `continuousCohomology`; the same name here would let a reader find it.

## N03 — Untouched text: code spans in §4.6 and the supplier contracts take in prose words

In `TauCetiRoadmap/AnabelianGeometryAndNonabelianChabauty/README.md`, the spans "`subgroup H¹_g(G_F,V)`" and "`H¹_g at`" (§4.6) and "`subgroup H¹_g`" (supplier contracts) include the words "subgroup" and "at"; the same occurs in the Layer 2 preamble ("`subgroup H⊆U`", "`subgroup Z≅𝔾_a`"). Moving the words outside the backticks fixes them. For a separate pull request.

## Previous review

The previous review read the same text of this folder (the folder has not changed since) and had no finding. Its remarks are not repaired and are carried here unchanged in substance: its C01 is C01, its C02 is C02, its N01 and N02 are N01 and N02, and its N03 (untouched text) is N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.14(a): `C_et` neutral Tannakian, `U_x` the `ℚ_ℓ`-pro-unipotent completion of `π₁` | point; `𝔾_m`; order-2 character; n=0 length | Point: `U_x=1`. `𝔾_m`: `End(1)=H⁰=ℚ_ℓ`, `U_x=𝔾_a`. Character: scalar χ(g)−1 nilpotent forces χ=1. Image of `π₁` Zariski dense, so factorization unique | Holds | none |
| §2.14(b): `Hⁱ(U_x,V)→Hⁱ_et(X,L)` bijective i≤1, injective i=2 | `ℙ²`; elliptic curve E; `𝔾_m`; `𝔸¹` char p | `ℙ²`: 0→dim 1, injective, not onto. E: `H¹` 2=2, `H²` 1→1. `𝔾_m`: 1=1, 0=0. `𝔸¹`: 0=0 | Holds; surjectivity in degree 2 rightly not claimed | none |
| §2.14(b) route, step 1 (completion vs `π₁`) | Yoneda `Ext²` of an extension-closed full subcategory | Trivialising object is an extension of N by E₁, both unipotent, hence unipotent: `Ext²` injects; `Ext¹` equal | Holds | C02 (no locator) |
| §2.14(b) route, step 2 (finite levels, `lim¹`, ⊗ℚ) | Leray for ρ; `T/ℓ^m` | `E₂^{0,1}=H⁰(R¹ρ_*)=0` so `E₂^{2,0}↪H²`; `H¹(T/ℓ^m)` finite (F.3 `finite_H_constantSheaf`), `lim¹=0`; limit of injections injective; compact group gives `H_cont(T)⊗ℚ=H_cont(V)` | Supported by §1.3 and F.3 | none |
| §2.14(b) clause `H¹(u_x)=H¹_et`, `H²(u_x)↪H²_et` | E: u abelian of dim 2 | `H¹(u)=u∨` dim 2; `H²(u)=Λ²u∨` dim 1; needs `Hⁱ(U)≅Hⁱ(u)`, owned by CohomologyOfGroupSchemesAndCurrentAlgebras §3.3, not cited | True; provider missing | C01 |
| §2.14(c): lift ⇔ class 0 in `H²(U_x,V)` ⇔ 0 in `H²_et`; lifts an `H¹`-torsor | n=0, E=V; E elliptic, n=1, Heisenberg → `𝔾_a²`; `𝔾_m` | n=0: class 0, lifts `Hom(U_x,V)=H¹`, conjugation trivial. Elliptic: class = cup generator ≠0, no lift (`U_x` abelian). `𝔾_m`: `H²=0`, lifts exist | Holds both directions | none |
| §2.14(d): `U⟨n⟩=U/Γ_(n+1)`, `U⟨1⟩` vector group on `H¹∨`, `A_n` finite | `𝔸¹` char p; `𝔾_m`; E; n=0 | dim `U⟨1⟩`: 0, 1, 2; `U⟨0⟩=1`; `𝔾_m`: `A_n=ℚ_ℓ[T]/T^(n+1)`, dim n+1. Indexing equals §2.3's (`Γ_1U=U`) | Holds | none |
| Check 1: `𝔸¹`, char p | ℓ≠p | `H¹(𝔸¹,ℤ/ℓ)=0` so `H¹(ℚ_ℓ)=0`, `U_x=1`; `H¹(𝔸¹,ℤ/p)=k[t]/(F−1)k[t]≠0` | True | none |
| Check 2: `𝔾_m` | — | `H¹` dim 1 (Kummer); `H²=0` (affine, dim 1, F.3 affine vanishing); `U_x=𝔾_a` | True | none |
| Check 3: elliptic curve | ℓ≠char k, incl. supersingular | `π₁` abelian; dim `H¹`=2; `Λ²H¹→H²` perfect cup pairing, 1→1 | True | none |
| Check 4: `ℙ²` | — | `π₁=1`; `H²(u)=0`; `H²_et` dim 1 | True | none |
| Check 5: rank one, finite monodromy | χ of order 2 | Unipotent rank one is trivial; χ≠1 | True | none |
| Consumer line (Downstream consumers) vs EllAdicHomotopyTypesAndWeights §§8.4–8.5 and its contract at this head | hypotheses consumed | Both: connected, normal, separated, finite type, k algebraically closed, ℓ invertible; consumes category, `H¹`/`Ext¹`, `H²` obstruction, towers | Match | none |
| §1.3 (cited by the change): ε⁰, ε¹ bijective, `R¹ρ_*L=0` | `ℙ¹`, `M=ℤ/ℓ` | ε²: 0→`ℤ/ℓ` injective, not onto; Stacks Lemma 59.64.4 gives representability of torsors by finite étale covers | Supports §2.14's ε² step | none |

Headline theorems and `Suggested.lean` are unchanged since the merge base (0 declarations removed, added or restated).

- Source locators checked against the text: 2, both cited by §1.3 on which §2.14 rests: Stacks Lemma 59.64.4, tag 03RV (`stacks` line 232536) and Lemma 59.65.1, tag 0DV5 (`stacks` line 232586); both say what §1.3 takes from them. §2.14 itself has none (C02). None of the seeded sample's targets lies in the changed passages; of them, §1.3 is the one the change relies on.
- Library declarations opened at the pins: none new is named by the change; `continuousCohomology` is the name §1.3 uses (N02).
- Cross-roadmap citations resolved on `main`: InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 (local systems on normal bases); EtaleCohomologyFoundations §F.0.2, §F.3 (finiteness of `Hⁱ(X,M)` for finite type over separably closed k; affine vanishing) and §F.4.5 (rational realization; normal X gives global lattices and `π₁`-representations); CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3, 3.3 (C01; it does not cite this roadmap); the consumer's four places citing §2.14 at this head.
- Dependency check: `depcheck: 48 roadmaps, 203 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed (the only note, a bare `import Mathlib`, is not raised). Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` at 61:8.
- Record: no layer, heading, item or Lean declaration removed, retitled or renumbered; one heading added, §2.14, under an unused id at the end of Layer 2.
- Overlaps: no id this README cites is dropped by an open pull request and this pull request drops none. A trial merge with the locally available head of #3027 conflicts in this README only in Layer 2's Dependencies paragraph, which this pull request does not change.
- Pull request text: for this folder, the table row "§2.14", "one line per supplier naming the new consumer", "No existing statement of a supplier is changed, moved or renumbered" and "Every cited roadmap is on `main`" hold; the sentence on units without a source line fails for the Lie algebra clause (C01).

Downstream use: EllAdicHomotopyTypesAndWeights §8.4 (unipotent étale group of a normal variety against the 1-minimal model), 5 clauses: pointed unipotent Tannakian category → §2.14(a) with §§2.1–2.2; universal property of the completion → §2.14(a); `H¹` isomorphism and `H²` injection → §2.14(b), the Lie form through CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3, 3.3 (C01); finite-depth obstruction and lifting → §2.14(c); finite towers → §2.14(d) with §2.3.

Overlap check: read InverseGaloisAndArithmeticFundamentalGroups, EtaleCohomologyFoundations, CohomologyOfGroupSchemesAndCurrentAlgebras and EllAdicHomotopyTypesAndWeights for §2.14's objects (the closest-roadmap lists name InverseGaloisAndArithmeticFundamentalGroups, PadicDifferentialEquationsAndRigidCohomology and EffectiveDiophantineMethods; the list by results is empty; the last two were not reread, the change touching none of their objects). Owners: the ℓ-adic unipotent completion of `π₁` of a normal variety, here only (the consumer hands it here); local systems and `π₁`, InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 (cited); rational realization and finiteness, EtaleCohomologyFoundations §§F.3, F.4.5 (cited); the Lie algebra comparison, CohomologyOfGroupSchemesAndCurrentAlgebras §3.3 (to be cited, C01).

Source independence: changed passages only: 4 passages (the statement, route and Checks of §2.14, and the consumer line) compared with 2 sources (`stacks` Lemmas 59.64.4 and 59.65.1; `kim2005` on the `ℚ_p`-unipotent completion, lines 32 and 755), none shared; largest share `kim2005`, 136 of 518 linked locators; arrangement not compared, the diff adding, removing or reordering no layer.

Research link: Layers 2 and 4–6 build the unipotent path torsors, Selmer varieties and quadratic Chabauty equations of Kim (2005, 2009) and Balakrishnan–Dogra (2018, 2021); Layer 3 the Isom theorems of Tamagawa (1997) and Mochizuki (1996, 1999). §2.14 feeds EllAdicHomotopyTypesAndWeights' comparison with 1-minimal models. Rests on the README's purpose and references and the consumer's §8.4.

## Not verifiable

- §2.14 cites no source, so there was no locator of its own to check against a text (C02).
- Whether the current heads of the other open pull requests that edit this README conflict with this pull request's own lines: only an older local head of #3027 could be trial-merged.

## Source issues

- none

## For the human reviewers

- none
