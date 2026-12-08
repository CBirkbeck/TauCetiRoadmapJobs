# Review of GenericQuantumGroupTensorCategories (pull request #4750 at fddb1de)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. The carrier that Layer 2 embeds `O_q` into, the finite dual of the infinite-dimensional algebra `U_q`, is supplied by nobody (the pinned library's finite dual exists only for finite projective bialgebras); the standing hypotheses (algebraically closed, characteristic zero, semisimple datum) are narrower than what the cited suppliers prove and the theorems need; no statement carries a source locator, and the one source read supports the headline only as an exercise for `SL₂`; and the folder has no `Suggested.lean`. The conventions and worked examples were recomputed and are correct. There are five small corrections and two format notes; two points are left for the human reviewers.

## R01 (P1) — The finite dual of `U_q` into which 2.1 embeds `O_q` is supplied by no library and no roadmap

An implementer of 2.1 ("Construct its embedding into the finite dual … State all finite-dual compatibility maps", lines 125–135) and of the supplier contract "O_q is an actual subspace/subalgebra of the finite dual" (lines 214–217) has no object to embed into. `U_q` is infinite-dimensional, so the object meant is the restricted dual: the functionals vanishing on a two-sided ideal of finite codimension, with its Hopf structure.

At the pin, the only finite dual is `TauCeti.ConvolutionDual` (`TauCeti/Algebra/HopfAlgebra/FiniteDual/Basic.lean`): its coalgebra, bialgebra and Hopf instances all assume `[Module.Finite k H] [Module.Projective k H]`. Mathlib has none. The summary says NonsymmetricTannakaReconstruction "supplies ordinary coends, finite duals"; its §1.3 is the pro-finite dual algebra `End(ω) ≅ Coend(ω)^∨` of a coalgebra, not the restricted dual of an algebra, and HopfBraidingAndDoubles 0.2 consumes "the Hopf structure on the finite linear dual" of a finite-dimensional `H`. A search of the open roadmaps and of main for the restricted dual of an infinite-dimensional Hopf algebra found no owner.

Smallest change: either add to 2.1 a target that defines the restricted dual `U°` of a Hopf algebra over a field and its Hopf structure, owned here, and cite it in the contract; or say that `O_q` is a subalgebra of the convolution algebra on the full linear dual `U*` (which needs no finiteness), with coproduct, counit and antipode constructed on `O_q` directly as 2.1 already describes, and remove "finite dual" from the things Mathlib, Tau Ceti and NonsymmetricTannakaReconstruction are said to supply.

## R02 (P2) — The standing hypotheses are narrower than what the suppliers prove and the theorems need

The Conventions fix "k is algebraically closed of characteristic zero" (line 34) and a semisimple datum, and the scope says "Only characteristic-zero semisimple generic q is in this roadmap" (lines 173–174). A roadmap states the general result; here the general result costs nothing extra, so the restriction leaves the library without `O_q` over `ℚ`, in characteristic `p`, and for `GL_n`.

Every supplier is already general. QuantumEnvelopingAlgebras states its Layers 1–2 "over an arbitrary field `k` with `q ∈ k`, `q ≠ 0`" and no `qᵢ` a root of unity (its Conventions). KacMoodyPartII 1.2–1.3 prove simplicity of `V(λ)`, `V(λ)_λ = k u_λ` and complete reducibility "over every `(k, q)` of the Conventions, in every characteristic". QuantumGroupsAtRootsOfUnity Layers 1–2 are over any field containing the chosen root `s`, for every root datum of finite type (tori and `GL_n` included), and its 3.2 gives a semisimple category with simple classes `X⁺` for `q` not a root of unity. In 2.1, "Prove End_U(V(λ))=k from algebraic closure" is not needed: the highest-weight line is one-dimensional (KacMoodyPartII 1.2), so every `U`-endomorphism of `V(λ)` is a scalar over any field, and the density argument and the decomposition `⊕ V(λ)*⊗V(λ)` go through. Instance: `k = ℚ`, `q = 2`, type `A₁`, `X = Q` (so `D = 1`, `t = q`): every object of Layers 0–2 is defined and every statement holds, yet the README excludes it.

Smallest change: let `k` be any field and `q ∈ k×` not a root of unity, with `t ∈ k×`, `t^D = q`, as a datum (as the supplier's `s` is); let the datum be any root datum of finite type with the supplier's choice of form on `X^W`; replace "from algebraic closure" by the highest-weight argument; keep "not fusion" as it is.

## R03 (P2) — No statement carries a source locator, and the cited sections do not contain the headline theorem

A reader cannot check any of the six sections 0.1–2.2 against a source: none has a theorem, section or page number at a claim, and the References give only chapter ranges (Jantzen Chapters 5–8, Kassel Chapters VII–IX and XIII–XIV, EGNO §8.3 and §8.11).

I read EGNO at the two sections cited. §8.3 defines coquasitriangular Hopf algebras (Definition 8.3.19) and leaves the R-form on `O_q(SL₂)` as Exercise 8.3.23 (p. 201), for `SL₂` only; §8.11 is the ribbon dictionary (Definition 8.11.1, Proposition 8.11.2, p. 221). The object of Layer 2 is in a section the README does not cite: Definition 5.8.5 (p. 105) introduces `O_q(G)` as the coend of the fibre functor, for simply connected `G`, and states `O_q(G) = ⊕ V_λ ⊗ V_λ*` without proof (Exercise 5.8.6). So the headline, the braided equivalence for an arbitrary lattice `Q ⊆ X ⊆ P`, is supported by no locator given.

Smallest change: put a locator at each claim. For 2.1 cite EGNO Definition 5.8.5 for the definition, and for the decomposition, the comodule equivalence and the R-form a primary source that proves them for a general datum, with theorem numbers; for 1.1 and 1.2 the theorem numbers in Jantzen Chapter 7 and Kassel Chapter XIV that are meant; for 0.1 the statement used for the generic specialization.

## R04 (P2) — The folder has no `Suggested.lean`

The roadmap's acceptance test is absent: the folder holds `README.md` and `metadata.toml` only, and the description confirms it ("no Suggested.lean or implementation is included"). Without it nothing records which headline is statable against the pinned libraries and which carrier each of the others lacks.

Smallest change: add `Suggested.lean` with `import Mathlib`, the namespace `TauCetiRoadmap.GenericQuantumGroupTensorCategories` and a module docstring. The pinned Tau Ceti has `TauCeti.FiniteHopfModuleCat`, `TauCeti.FGComoduleCat` and `TauCeti.UqSl2`, but no quantum enveloping algebra of a Cartan datum, so the docstring should say that the comodule equivalence and the coquasitriangular form are not statable and name that missing carrier (and the restricted dual of R01). A file that states nothing, its docstring saying why, is acceptable.

## C01 — 0.2 states again what QuantumGroupsAtRootsOfUnity 3.1 and 1.7 already state

"Identify its simple Δ(λ) with V(λ), including highest vectors, weight spaces and dual V(-w₀λ)" (0.2, lines 72–73) is the supplier's 3.1, which identifies `Δ(λ)` with KacMoodyPartII's `V(λ)` and gives `∇(λ) = Δ(−w₀λ)*`. The compatibility with change of root datum, braided and ribbon when the forms restrict, is its 1.7, and the second worked example (`A₁` with `X = Q` inside the simply connected case) is the `PGL₂ → SL₂` Check of 1.7. Cite 3.1 and 1.7 for these and keep in 0.2 only what is new: the transport along the equivalence of 0.1, the multiplicity spaces, and scalar extension.

## C02 — The comparison map of 0.1 is attributed to a supplier that does not state it

0.1 says "use the specialization comparison U_q→k⊗_A U_A from QuantumEnvelopingAlgebras". That roadmap has no such target: its 3.1 gives `K ⊗_A U_A → U_v` over `ℚ(v)` only, and 3.2 defines `U_R = R ⊗_A U_A`. The surjection from the generic algebra over `(k, q)` appears as a route step in QuantumGroupsAtRootsOfUnity 3.1. State in 0.1 that the map is constructed here (generators to their images, relations checked in `U_k`), cite the supplier's 3.1 for surjectivity, and keep the isomorphism as this roadmap's target.

## C03 — "its first three layers apply beyond roots of unity" names the wrong layers

In the summary (lines 14–15). The supplier's first three layers are 0, 1 and 2; Layer 0 is level-`ℓ` alcove geometry, and the generic semisimplicity consumed here is its Layer 3, the fourth. Write "its Layers 1–3".

## C04 — The supplier contract names `HopfModuleCat`, which the pinned Tau Ceti does not have

"Use HopfAlgebra, finite dual, ModuleCat, FiniteHopfModuleCat, HopfModuleCat, …" (line 214). The pin has `TauCeti.FiniteHopfModuleCat` (`TauCeti/Algebra/Category/FiniteHopfModuleCat/Basic.lean`) and no `HopfModuleCat`. Drop the name or say what category of all modules is meant (HopfologicalAlgebra's all-module monoidal structure, which HopfBraidingAndDoubles 0.1 consumes).

## C05 — The description does not say that the folder is new, nor that HopfBraidingAndDoubles is a supplier

The description lists the open supplier heads as "#3300, #3786, #3922, #4036" and names HopfBraidingAndDoubles only among "Companion proposals", while 1.1, 1.2 and the contracts consume its R-matrix and ribbon dictionary (its Layers 1–2): this pull request cannot merge before that one. The sentence "Corrections include centre braiding inversion, … pointed conjugation cochains, both TY module branches, and coherent product-dependent O4/PW data where applicable" describes other folders; nothing in this one concerns centres, Tambara–Yamagami categories or `O4`. Right text: "Adds the new roadmap folder GenericQuantumGroupTensorCategories (README and metadata). Suppliers still in pull requests: QuantumGroupsAtRootsOfUnity, NonsymmetricTannakaReconstruction and HopfBraidingAndDoubles", with the corrections sentence cut to the inverse twist and ribbon convention.

## N01 — Two dependency lines do not name what they use

2.1 has no *Needs:* line (it uses 0.1, 0.2 and KacMoodyPartII 1.2), and 0.2 ends with "the suppliers' root-datum/scalar comparisons and characters" where sections are meant (QuantumGroupsAtRootsOfUnity 1.2 and 1.7, QuantumEnvelopingAlgebras 2.3).

## N02 — Formulas and library names are not in code spans

Mathematics is written inline without code spans (`Δ(E_i)=E_i⊗1+K_i⊗E_i`, `θ_{V⊗W}=…`), and library names appear without namespace or backticks (`TauCeti.FiniteHopfModuleCat`), so a reader cannot tell a declaration from a description.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 generic algebra ≅ `k⊗_A U_A` | toral part, `q` of infinite order | binomial denominators `q^s−q^{−s}` are units, so `k⊗U_A^0 = k[Y]`; holds in every characteristic | true; map not a supplier target | C02, R02 |
| 0.2 `Δ(λ)≅V(λ)`, dual `V(−w₀λ)` | `A₁`, `λ=nω` | `dim = n+1` both sides; supplier 3.1 states it already | true, duplicated | C01 |
| 1.1 `c=τDΘ`, value on highest vectors | `A₁`, `X=P`, `V(ω)⊗V(ω)` | `F⊗E` kills `v_λ⊗v_μ`; scalar `b(ω,ω)=t^{2·1/2}=q^{1/2}`; `c²` on `V(2ω)`: `q^4/q^3=q=(q^{1/2})²` | consistent with supplier (`s`, `−s⁻³`) | none |
| 1.2 `θ=u⁻¹g`, `θ_{V(λ)}=b(λ,λ+2ρ)` | `A₁`, `λ=ω`; `S²` on `E_i` | `(ω,ω+α)=1/2+1=3/2`; `S²(E_i)=q_i^{−2}E_i=gE_ig⁻¹` for `g=K_{−2ρ}`; `v=ug⁻¹` central so `u⁻¹g=v⁻¹` | true | none |
| 1.2 quantum dimension | `V(ω)` | `tr(K_{∓2ρ}) = q+q⁻¹` both traces | true | none |
| 2.1 `O_q=⊕V(λ)*⊗V(λ)`, `End_U V(λ)=k` | `k=ℚ`, `q=2`, `A₁`, `X=Q` | highest-weight line 1-dimensional, so `End=ℚ`; decomposition holds without algebraic closure | true; hypothesis unneeded | R02 |
| 2.1 embedding into the finite dual | pinned library | `ConvolutionDual` Hopf instance needs `Module.Finite`; `U_q` infinite-dimensional | carrier unowned | R01 |
| 2.2 R-form `r(c_{f,v},c_{g,w})=(f⊗g)(R(v⊗w))` | against NonsymmetricTannakaReconstruction 3.2 | supplier: `(μ⊗λ)(ω(c)(v⊗w))`; with `c=τR` equals `(λ⊗μ)(R(v⊗w))` | directions agree | none |
| Headline: braided equivalence modules ↔ comodules | empty datum; `A₁` | `X=0`: `Vec`, `c=τ`, `θ=1`; `A₁`: `X⁺=ℕω` infinite, not fusion | true; no locator | R03 |
| Conventions: `b` on roots, `K_i` eigenvalue | `A₂`; weight `λ` | `b(α₁,α₂)=t^{−D}=q⁻¹`; `K_{d_ih_i}` acts by `q^{d_i⟨λ,h_i⟩}=q_i^{⟨λ,h_i⟩}` | true | none |
| Worked example: Clebsch–Gordan | `n≥1`, `n=0` | `2(n+1)=(n+2)+n`; `2·1=2` | true | none |
| Worked example: `X=Q` inside `X=P` | `A₁` | `D=1`, `b=q^{(λ,μ)}=s^{2(λ,μ)}` on `Q×Q` for either `s` | true; supplier 1.7 | C01 |

- Source locators checked against the text: 0 at claims (none given); EGNO §5.8, §8.3, §8.10, §8.11 read (EGNO lines 5461–5473, 9921–10003, 10740–10748, 10968–10984).
- Library declarations opened at the pin: `TauCeti.ConvolutionDual` and its instances (`TauCeti/Algebra/HopfAlgebra/FiniteDual/Basic.lean`), `TauCeti.FiniteHopfModuleCat` (`TauCeti/Algebra/Category/FiniteHopfModuleCat/Basic.lean`), `TauCeti.FGComoduleCat`, `TauCeti.ComoduleCat`; `HopfModuleCat` and a restricted dual searched for and absent.
- Cross-roadmap citations resolved: QuantumGroupsAtRootsOfUnity 0.4, 1.1, 1.7, 2.1–2.3, 3.1–3.3 (open head); QuantumEnvelopingAlgebras 1.1–1.5, 2.3, 3.1–3.2 (main); KacMoodyPartII Layer 1 (main); NonsymmetricTannakaReconstruction 0.3, 1.3, 3.1–3.2 (open head); HopfBraidingAndDoubles Layers 0–2 (open head); PivotalSpherical Layer 2 (main). All exist; the two misattributions are R01 and C02.
- Dependency check: `depcheck: 47 roadmaps, 202 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is last in the merge order, after QuantumGroupsAtRootsOfUnity; NonsymmetricTannakaReconstruction and HopfBraidingAndDoubles are new roadmaps in open pull requests and are not yet in the order.
- Elaboration: not run; there is no Lean file (R04). No `#check` comparison was possible.
- Changes outside the folder: none.
- Downstream use: braided equivalence `Rep_q ≃ O_q`-comodules, 7 clauses: datum and `q` → Conventions, QuantumEnvelopingAlgebras 0.1; `Rep_q(G)` → QuantumGroupsAtRootsOfUnity 1.1; braiding → its 2.2 and 1.1 here; `O_q` as a Hopf algebra → 2.1; ambient finite dual → no provider (R01); comodule category and its braiding from an R-form → NonsymmetricTannakaReconstruction 3.1; the equivalence → 2.2. Not in Lean (R04).
- Overlap check: read HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, NonsymmetricTannakaReconstruction, ConcreteFusionCategories, SpidersAndWebs, KacMoodyPartII, QuantumGroups, PivotalSpherical; shared: the rank-one algebra `O(SL_q(2))` reconstructed from tilting modules is owned by NonsymmetricTannakaReconstruction (§§2.6, 7.3), while `O_q` of a general datum is owned here and by nobody else; the identification `Δ(λ) ≅ V(λ)` and change of root datum are owned by QuantumGroupsAtRootsOfUnity (C01).

Source independence: 5 passages compared with 1 source (EGNO §5.8, Definition 8.3.19, Exercises 8.3.13 and 8.3.23, §8.11), none shared; no source has a share of locators, since the README has no claim-level locator (4 bibliography entries); contents compared with EGNO: independent (Layers 0–2 do not follow its Chapters 5 and 8). Jantzen, Lusztig and Kassel could not be read.

Research link: Layer 2 is the quantum function algebra of Etingof–Gelaki–Nikshych–Ostrik 2015, Definition 5.8.5, the coend of the fibre functor on type-1 modules at `q` not a root of unity, with the R-form of their Exercise 8.3.23 extended from `SL₂` to a general datum; rests on the source read.

## Not verifiable

- Jantzen, *Lectures on Quantum Groups*, Chapters 5–8; Lusztig, *Introduction to Quantum Groups*, Chapter 4 and 24.1.6; Kassel, *Quantum Groups*, Chapters VII–IX and XIII–XIV: books with no legal open copy found; the README gives chapter ranges only, so no specific statement depends on them yet.
- Ownership against open pull requests was checked through the search over all open heads and main; the files of HopfBraidingAndDoubles and QuasiHopfAlgebrasAndTwists were read through that tool, not from a checkout.

Automatic checks set aside as false positives: none. (The one automatic failure, the missing Lean file, is real and is R04.)

## Source issues

- **Misprint** in EGNO at Proposition 8.11.2, printed page 221: the source says the balancing of a ribbon Hopf algebra is the action of the ribbon element `v`; it should be the action of `v⁻¹`, given Definition 8.11.1 and the twist equation (8.32); affects nothing.

## For the human reviewers

- **Not tested.** Jantzen, Lusztig and Kassel (three of the four references) could not be read; wording and arrangement were compared with EGNO only. The README has no claim-level locators to count.
- **Scope.** The description says drafting and three review passes were assisted by a model and that this is "not … a claim that the owner read every line"; the subject (quantum function algebras at generic `q`) is in the refereed literature (EGNO §5.8).
