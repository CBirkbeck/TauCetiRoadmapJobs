# Review of ShimuraData (pull request #4856 at 0eb9d1b)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 39 changed lines since `cc01c42`. The two supplier units added at the end of Layer 4 (§4.12 on Deligne's Hodge-type liftings, §4.13 on invariant forms of fundamental Hodge embeddings) were recomputed on explicit data and read against Kisin–Pappas–Zhou §7.2, Kisin–Pappas Lemma 4.6.22 and Deligne's Proposition 2.3.10. The four added list lines were checked, and every supplier citation of the new units was resolved. Two findings block. First, the route of §4.13 says the polarizations are open among all invariant bilinear forms, which is false for the very groups §4.12 produces, and it credits HodgeStructures L1 with openness and nonemptiness, which that layer does not state. Second, §4.12 takes the rational representation `W` as given and never says one exists, so the lifting it is meant to construct, which ShimuraVarietiesPartII §§2.2–2.4 take, is never asserted. There are three small corrections and two format notes, none blocking (one correction and both notes concern untouched text, for a separate pull request), and one licence question for the human reviewers.

## R01 (P2) — The route of §4.13 says the polarizations are open among all invariant bilinear forms, but they are alternating, and the supplier it cites for this states neither openness nor nonemptiness

An implementer following the route would look for `Ψ` in an open set that is not open, and would look in HodgeStructures L1 for a fact it does not state. The route (line 1083) says: "at each σ the polarizations of the component h_σ of a point h∈X form a nonempty open subset of them (HodgeStructures L1)". Here "them" is the space of all `H^κ`-invariant bilinear forms on `V⊗_{F,σ}ℝ`. Polarizations of a weight `−1` structure are alternating, so they lie in the proper subspace of alternating invariant forms whenever a non-alternating invariant form exists. That happens in the output of §4.12 for `(PGL₂,ℍ^±)` with `n=1`. There `G^κ=SL₂·K¹` acts on `V=std⊗K`, and the invariant forms are `det⊗Tr_{K/ℚ}(a·x·ȳ)` with `a∈K`, a 2-dimensional space. Those forms are alternating exactly when `a∈ℚ`, a line, and every polarization lies on that line. HodgeStructures L1 (on `main`) defines `IsPolarization` for integral Hodge structures with integral forms and proves semisimplicity. It says nothing about real structures, about openness, or about the existence of an invariant polarization. The source makes the same slip (see Source issues).

The smallest repair is to put "alternating" in both places and justify nonemptiness from what the section already cites. For example: "the `H^κ`-invariant alternating `F`-bilinear forms on `V`, tensored with `ℝ` at `σ`, are the invariant alternating forms on `V⊗_{F,σ}ℝ`; those `Φ` with `Φ(x,h_σ(i)y)` positive definite form an open subset, nonempty because the restriction of `ψ` is one, since `G^κ=ker c` preserves `ψ` (§4.10(b)) and `h(i)∈G^κ(ℝ)`." Symmetry of `Φ(x,h_σ(i)y)` is then automatic: `h_σ(i)` preserves `Φ` and squares to `−1`.

## R02 (P2) — §4.12 never states that the representation `W` exists, so the Hodge-type lifting it constructs, which its consumer uses, is never asserted to exist

The section opens with "Construct Deligne's Hodge-type lifting through prescribed fundamental representations". It then takes `W` as a hypothesis, at line 1065: "Let W be a ℚ-representation of Res_{F/ℚ}H^sc with W_ℂ≅⊕_{s∈S}W(s)^n for some n≥1". It also stipulates that `K_S` is a product of totally real or CM fields with `Hom(K_S,ℂ)=S`. Neither existence is a formal consequence of anything cited. ReductiveGroups Layer 10 (§10B) gives the complex representations `W(s)` but no rational form of their sum. The descent needs Deligne's argument: the isomorphism class is Galois-stable, and a Brauer obstruction is killed by passing to a multiple (Deligne, proof of Proposition 2.3.10, pp.272–273). The README's own source states this existence (KPZ §7.2.2: "for suitable n" such a `W` exists). As written, (a)–(e) are conditional on an input nobody supplies. ShimuraVarietiesPartII §2.2 (line 387) nevertheless says "take the cover of ShimuraData §4.12 with K=F·k…", and its §§2.3–2.4 build their covers the same way. Choosing `K` and `T` there does not supply `W`.

The smallest repair is one sentence in §4.12 before "Prove:". For example: "For some `n≥1` such a `W` exists, and `S` is, as a `Gal(ℚ̄/ℚ)`-set, `Hom(K_S,ℂ)` for a product `K_S` of totally real or CM fields whose action through the decomposition is defined over `ℚ` (KPZ §7.2.2; Deligne, proof of Proposition 2.3.10)." Equivalently, add it as a clause (o) to prove.

## C01 — §4.12 carries Kisin–Pappas–Zhou's `p`-adic choices of `K` and `T`, but none of (a)–(e) uses them

The statement fixes a prime `p` and embeddings into `ℚ̄_p`. It requires that every prime of `F` above `p` split in `K` and that `T` be stable under the elements of `Gal(ℚ̄_p/ℚ_p)` that preserve `I_c` (line 1065). These conditions serve the local reflex-field and tameness arguments of KPZ and of ShimuraVarietiesPartII §2.2, which checks them itself. Deligne's Proposition 2.3.10(i) and (ii), p.272, give the reflex field of (e) and the derived group of (c) for every totally imaginary quadratic `K/F` and every `T` lying one over each place of `I_c`. Stating (a)–(e) in that generality would match this roadmap's level. One sentence could keep the consumer's use: when the primes above `p` split in `K`, a `T` with the `p`-adic stability exists (KP, proof of Lemma 4.6.22, p.206).

## C02 — Two inputs from Deligne are named in §4.12 without a locator

The set `S` in the remaining types is defined through "those Deligne's table marks" (line 1065). These are the underlined vertices of Deligne's Table 1.3.9, p.261, and Table 2.3.8, pp.271–272, lists the resulting sets type by type. Part (c), at line 1069, speaks of "the quotient map `G^der→G₂^der`". That presupposes Deligne's characterization that the derived group of an abelian-type datum is a quotient of `Res_{F/ℚ}H^♯` (Deligne 2.3.8 and 2.3.10; KPZ §7.2.1), which ShimuraVarieties §P.1's definition of abelian type does not contain. Naming both locators, as KPZ §§7.2.1–7.2.2 do, would let a reader state the section without opening the source.

## C03 — Untouched text: README §3.19, *Needs:* line (line 709), still names no route or supplier for `boundedNormHodgeClasses`

The previous review raised this point. It is partly repaired: the line now names ComplexComparisonPartII §C−1.1. The theorem of Cattani–Deligne–Kaplan is still "not derived in this section", and its inputs are not listed. Those inputs are the nilpotent-orbit results of ShimuraVarieties §§3.5b.1–3.5b.2, GAGA (ComplexComparisonPartII §C1.9) and a normal-crossings compactification. This is for a separate pull request.

## N01 — Untouched text: "How to read the build" (line 21) places neither §3.19 nor §§4.12–4.13

A clause such as "§3.19 follows §3.4; §4.12 follows §§4.7 and 4.10, and §4.13 follows §4.12" would keep the guide complete. This is for a separate pull request, since this one may not change that line.

## N02 — Untouched text: in Scope and ownership (line 1569), "uniqueness (§4.12)" means ShimuraVarieties §4.12, and this README now has a §4.12 of its own

Writing "ShimuraVarieties §4.12" there would prevent the misreading. This is for a separate pull request.

## Questions for the author

- Is the linear disjointness of `K` from `K_S` used in any of (a)–(e)? Deligne's Proposition 2.3.10 does not impose it, and I could not find where KPZ §7.2.3 uses it outside its `p`-adic statements. If no clause needs it, it belongs with the conditions of C01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §4.12 (a)–(b), `(PGL₂,ℍ^±)` | `F=ℚ`, `K` imaginary quadratic, `n=1` | `G″=⟨G_m,SL₂,K^×⟩`, centre `K^×`, compact part `K¹`; `G′=SL₂·K^×=G`; `h=h_{GL₂}⊗1` of types `(−1,0),(0,−1)` | holds |
| §4.12 (c)–(e) and its Check | same | `G^der=SL₂→PGL₂`, kernel `μ₂`; `G^κ=SL₂·K¹`; `H′=G′`; `T=∅`, `E=ℚ·ℚ=ℚ` | holds; Check true |
| §4.12 (e), `I_c≠∅` | `F` real quadratic, `H=PD^×`, `D` ramified at `σ₂` only | `S` two vertices, `K_S=F`, `T={τ}` over `σ₂`; `E^ad=F`, `E(K^×,h_T)=τ(K)`, so `E=τ(K)` | agrees with Deligne 2.3.10(i) |
| §4.12, existence of `T` | primes over `p` split in `K` | take embeddings over `I_c` inducing one chosen `𝔓|𝔭`; `γ∈Gal(ℚ̄_p/ℚ_p)` keeps the induced prime | holds (KP p.206) |
| §4.12, `S` in type `A₁` | `A₁` | first = last vertex, `|S|=[F:ℚ]`, `K_S=F` totally real | README right; KPZ's "CM" fails (Source issues) |
| §4.12 `H^♯`, type `D^ℍ` | KPZ §7.2.1, Deligne 2.3.8 | quotient of `H^sc` acting faithfully in the standard representation, the double cover of `SO` | agrees |
| §4.12 definition "fundamental" | §4.13 Check datum `G*`, `V=F²` | `G^κ=Res SL₂` acts `F`-linearly; `H′=⟨SL₂,F^×⟩=GL₂` | agrees with KPZ Def. 7.2.7 |
| R02: existence of `W` | `PGL₂`; general | `W=std^n` exists; in general Deligne p.273 kills a Brauer obstruction by a multiple; README asserts nothing | finding |
| C01: unused `p`-adic conditions | Deligne Prop. 2.3.10 | (i) `E=E^ad·E(K^×,h_T)` for any CM `K/F`, `T` over `I_c`; no prime enters | small correction |
| §4.13 statement and Check | `G*`, `F` real quadratic, `Ψ=det` | `Tr(aΨ)(x,h(i)y)=σ₁(a)D₁⊕σ₂(a)D₂`, `D_j=x₁y₁+x₂y₂`; mixed signs give an indefinite form | holds |
| R01: §4.13 route | `V=std⊗K` from `PGL₂`, `n=1` | invariant forms `det⊗Tr(a·x·ȳ)`, dim 2; alternating iff `a∈ℚ`, dim 1 | "open" false; finding |
| §4.13 nonemptiness | `ψ` restricted to `V_σ` | `G^κ=ker c` preserves `ψ`; `ψ(x,h(i)y)>0` on `V_ℝ` restricts to each `V_σ` | nonempty without HodgeStructures |
| §4.13 vs KPZ Lemma 7.2.8 | arXiv v3 p.82 | (1), (2) match; added "again a Hodge embedding": `G=G^κ·w(G_m)` scales `Tr∘Ψ` by `t^{−2}` | agrees |
| Line 1099 (Layer 4 Dependencies) | *Needs:* of §§4.12–4.13 | Layer 10 in §4.12; HodgeStructures L1 in §4.13 | true |
| Line 1563 (downstream consumers) | ShimuraVarietiesPartII at this head | §2.2 needs §4.12; §§2.3, 2.4 need §§4.12, 4.13 | true |
| Line 1632 (ReductiveGroups contract) | ReductiveGroups §10B on `main` | simples `L(λ)` classified by dominant `λ` for split connected reductive groups | true |
| Line 1663 (reference KP) | Numdam text | Publ. Math. IHÉS 128, pp.121–218; Lemma 4.6.22 pp.205–206 | true |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.12 | §4.10 (local) | yes | yes | `Z_{H,0}`, `H^κ` |
| §4.12 | §4.7 (local) | yes | yes | reflex field of a product, for (e) |
| §4.12 | ShimuraVarieties §§P.1–P.5 | yes, `main` | yes | Hodge and abelian type, adjoint data, reflex fields (P.3) |
| §4.12 | ReductiveGroupsPartII §RG2.0a | yes, `main` | yes | Weil restriction of groups, restriction of structure |
| §4.12 | ReductiveGroups, Layer 6 | yes, `main` | yes | centres, derived groups, central isogenies, simply connected and adjoint forms |
| §4.12 | ReductiveGroups, Layer 10 | yes, `main` | yes for `W(s)`; no rational form `W` | R02 |
| §4.13 | §4.12 (local) | yes | yes | fundamental embedding, `H′` |
| §4.13 | §4.10 (local) | yes | yes | `G^κ=ker c` |
| §4.13 | ShimuraVarieties §§P.1–P.5 | yes, `main` | yes | Hodge embedding into a Siegel datum |
| §4.13 | HodgeStructures, L1 | yes, completed roadmap on `main` | notion only; no openness, no nonemptiness | R01 |
| §4.13 | ReductiveGroupsPartII §RG2.0a | yes, `main` | yes | Weil restriction, `F`-structure |

Downstream use: ShimuraVarietiesPartII §2.2 (a Hodge-type cover with prescribed `K`, `T`), 5 clauses: abelian-type datum → ShimuraVarieties §P.1; `H^♯`, `S` → §4.12 (with C02); rational `W` → none (R02); `K`, `T` → ShimuraVarietiesPartII §2.2 itself; reflex field → §4.12(e).

- Previous review (of an earlier pull request to this folder): no findings. Its small correction (the *Needs:* line of §3.19) is partly repaired at the merge base, which now lists ComplexComparisonPartII §C−1.1; its format note (the guide and §3.19) is not repaired. Both lie in untouched text and are repeated as C03 and N01.
- Record: comparing the README at `cc01c42` with this head, no layer, item or id is removed or retitled. Two units are added at the end of Layer 4 under ids the base did not use. Three old lines grow only by a sentence at their end inside the supplier's lists (Layer 4 Dependencies, downstream consumers, ReductiveGroups contract), and one reference entry is added. `Suggested.lean` is unchanged.
- Source locators checked against the text: 9 (KPZ §§7.2.1–7.2.3, §7.2.6, Definition 7.2.7, Lemma 7.2.8 in arXiv v3, pp.79–82; KP Lemma 4.6.22 and its proof, pp.205–206; Deligne Table 1.3.9, p.261, Table 2.3.8, pp.271–272, Proposition 2.3.10 and its proof, pp.272–273). None of the 15 seeded targets lies in the change or in text it affects. The README flags no locator as unverified.
- Cross-roadmap citations resolved: 11 supplier citations (table above), 1 consumer roadmap at this head (ShimuraVarietiesPartII §§2.2–2.4 and its contract for §§4.12–4.13), PerfectoidShimuraVarieties §6.4.
- Dependency check: `depcheck: 30 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks on this head: all pass. Elaboration of `TauCetiRoadmap/ShimuraData/Suggested.lean` gives the single warning `declaration uses sorry` at 50:8. The file is unchanged, and §§4.12–4.13 are not statable at the pins (no Shimura datum or Hodge embedding carrier in Mathlib or Tau Ceti), for the reason its docstring gives for Layer 4.
- Outside the folder the pull request changes only the other roadmap folders named as its own.
- Overlap check: read ShimuraVarieties, PerfectoidShimuraVarieties and ReductiveGroupsPartIII (the closest lists); nothing shared. PerfectoidShimuraVarieties §6.4 uses the Hodge-type witness of the abelian-type definition and constructs no lifting. A search of `main` and the open roadmap pull requests for Deligne's 2.3.10 construction, KPZ Definition 7.2.7 and Lemma 7.2.8 finds them only in this roadmap and its consumer. The overlap tool lists no dropped or revision-only id of this roadmap.
- Source independence: changed passages only; 8 passages compared with 3 sources (KPZ §§7.2.1–7.2.3, Definition 7.2.7, Lemma 7.2.8 and its proof; KP proof of Lemma 4.6.22; Deligne Proposition 2.3.10 and Table 1.3.9). No passage is shared beyond runs forced by the definitions; the longest, 7 words, names the standard representation of the orthogonal group. Largest share Milne, *Introduction to Shimura varieties*, 27 of 97 linked source locators; contents not compared, since the diff adds, removes or reorders no layer.
- Research link: §4.12 states Deligne's Hodge-type liftings of abelian-type data (Deligne 1979, Proposition 2.3.10) in the form Kisin–Pappas–Zhou (2026, §7.2) use, and §4.13 their Lemma 7.2.8; ShimuraVarietiesPartII uses both for integral models of abelian-type Shimura varieties with parahoric level. Rests on the README and the sources read.

## Not verifiable

- KPZ published pagination (pp.76–79 of Forum Math. Pi): the README links a Cambridge Core PDF; this review read arXiv 2409.03689v3, where the same items carry the same numbers on pp.79–82.
- Deligne's text is an image-only scan read through OCR; the tables' underlining is not legible, so the vertex sets were taken from the prose of 1.3.8, 2.3.7–2.3.8 and KPZ §7.2.3.

## Source issues

- **Misprint** in KPZ at proof of Lemma 7.2.8, p.82 (arXiv v3): the source says the space of invariant forms tensored over ℚ with F is the product over real places; it should be tensored over ℚ with ℝ; affects nothing.
- **Error** in KPZ at proof of Lemma 7.2.8, p.82 (arXiv v3): the source says the polarization forms are open in all invariant bilinear forms; they are alternating, so open only among invariant alternating forms, where Ψ must be chosen; affects the proof.
- **Error** in KPZ at §7.2.3, p.80 (arXiv v3): the source says that in type A_n the field K_S is a CM extension of F; for n=1 the first and last vertices coincide and K_S=F is totally real; affects nothing.

## For the human reviewers

- Licence: the Kisin–Pappas–Zhou reference (`TauCetiRoadmap/ShimuraData/README.md`, References, and the source lines of §§4.10, 4.12, 4.13) links a Cambridge Core PDF, a host the sources service did not classify earlier. This review read arXiv 2409.03689v3 instead.
