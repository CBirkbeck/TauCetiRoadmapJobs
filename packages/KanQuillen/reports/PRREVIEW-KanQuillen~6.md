# Review of KanQuillen (pull request #4663 at 1249604)
Folder: `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`
**Verdict:** needs changes

**Summary.** One change is still needed: Quillen's Theorem A (§3.5.2) is already planned by StableHomotopyKTheory §2.31 on main, and the Scope does not say so or say how the two statements relate. The six findings of the previous review are repaired (five fully; the Tau Ceti contract is now labelled honestly but stays ahead of the pin). No statement was found false at this head. There are three small corrections and two format notes, none blocking, and five points for the human reviewers.

## R01 (P2) — Quillen's Theorem A has an owner on main, StableHomotopyKTheory §2.31, which the Scope does not name

A reader of the Scope concludes that only the model structure is shared with a roadmap on main, and an implementer would prove Theorem A twice without knowing that either form gives the other.

§3.5.2 reads "a functor `u : C ⥤ D` between small categories such that for every object `d` the nerve of the comma category `u ↓ d` is weakly contractible induces a weak homotopy equivalence of nerves". On main, `TauCetiRoadmap/StableHomotopyKTheory/README.md` §2.31 reads "Prove `quillenTheoremA` for small F:C→D: contractibility of every B(F↓d) makes BF a homotopy equivalence", with its dual, and its `Suggested.lean` declares `quillenTheoremA` on `classifyingSpace (CostructuredArrow F d)`. These are the same theorem in two carriers: by §6.1.1 a map of nerves is a weak homotopy equivalence exactly when its realization is one, and a classifying space is contractible exactly when the nerve is weakly contractible. The only mention of StableHomotopyKTheory in this README is that it takes its Kan–Quillen structure from GeneralizedCohomology. (StableHomotopyKTheory §2.26 likewise defines the homotopy colimit of a diagram of spaces by the same simplicial replacement that §3.5.3 uses.)

Smallest change: one bullet under "Scope and ownership", for instance: "StableHomotopyKTheory §2.31 states Theorem A for classifying spaces (`quillenTheoremA`), and §2.26 the simplicial replacement for diagrams of spaces. §3.5.2 and §3.5.3 are the simplicial forms, for `SSet.IsWeakHomotopyEquivalence` and proved without realization; §6.1.1 identifies the two forms of Theorem A." No statement changes.

## C01 — The description still says "with no topological input" and omits the two suppliers added at this head

The description's summary reads "and the homotopy theory of Kan complexes around it, with no topological input", and its last paragraph lists only Parts ModelCategories, ReedyCategories and CylinderModelStructures. The head has Layer 6, which compares with geometric realization and takes `kanQuillen_modelCategory` from GeneralizedCohomology §G2.1, and a Tau Ceti contract half of which is after the pinned revision. Text that would be right: "…with no topological input outside its last layer, which compares it with geometric realization. Its supplier contracts also cite GeneralizedCohomology §G2.1 (on main) and Tau Ceti declarations that are on Tau Ceti `main` but not at the pinned revision."

## C02 — §3.1.5 does not say on which side `π 1 B b` acts, and the cited variant is a left action for the opposite product

§3.1.5 says "the action of `π 1 B b` on `π₀` of the fiber" and cites Kerodon, Variant 3.2.5.5, which constructs a left action for Kerodon's product (Warning 3.2.2.14: `[g][f]` is `f` first). With the product of the Conventions (`[p] · [q]` is `p` first), transport along `p` and then `q` is transport along `[p] · [q]`, so the same construction is a right action. Say "right action" (or "left action of the opposite group"), so that the stabilizer statement is read with the right convention.

## C03 — The hypothesis "in Kan complexes" of §4.4.4 is used by neither the statement's proof route nor its Check

The proof route uses only that a Kan fibration surjective on `π₀` is surjective on vertices, which holds over any base (lift a vertex in the right component, then lift a zigzag of edges, each along `Λ[1, 0]` or `Λ[1, 1]`), and then §1.4.3 for the transposes. So the conclusion holds for every augmented simplicial object of simplicial sets whose matching maps are Kan fibrations surjective on `π₀`. Either drop "in Kan complexes", or say that the hypothesis is kept to match the source's setting.

## N01 — The pinned revision's hash is written into the README and the docstring

"the pinned revision `2fd255d`" (Scope, supplier contracts, module docstring) and "at Tau Ceti `main` after the pinned revision" describe the state of the repository on one day and go out of date at the next pin move. The list of declarations and files suffices; the split into two lists can stay as "at the pin" and "not yet at the pin".

## N02 — Two *Needs:* lines omit a section their route uses

§1.4.3 takes the smallest class of anodyne extensions containing a given set (Part CylinderModelStructures §1.2.3), and §3.2.3 is stated with the π-isomorphisms of §3.2.1; neither line lists it.

## Questions for the author

- Are the cocycle classification of §5.3.3 and the mapping complex of §5.3.7 in May §23, or in §24 (the section on `K(π, n)` and cohomology)? I could not read May: no legal copy was found.

## Previous findings

- R01 (declarations absent at the pin) — partly repaired: the contract now has two lists, "At the pinned revision `2fd255d`" and "At Tau Ceti `main` after the pinned revision `2fd255d`". Every name of the first list is at the pin; every name and file of the second is at Tau Ceti commit `7949594` (6 December 2026). The class is restated in `Suggested.lean` with the same body. The pin move is for the humans (below).
- R02 (second owner of the model structure) — repaired: "GeneralizedCohomology §G2.1 plans `kanQuillen_modelCategory` … This roadmap owns the comparison of the two classes of weak equivalences, and so of the two structures (§6.1.1)"; the family index says the same. Checked against §2.1 (G2.1) on main.
- R03 (two headlines absent) — repaired: `isWeakHomotopyEquivalence_iff_bijective_mapπ` and `isWeakHomotopyEquivalence_of_isWeaklyContractible_pullback` are stated and elaborate; the docstring names four statements that are not statable and what each lacks.
- R04 (§4.3.1 in both directions) — repaired: "if a map out of the initial corner is `n`-connective, so is the parallel map into the terminal corner", with the counterexample as a Check.
- R05 (§5.1.3 strict factorization) — repaired: "there is a map `h : postnikovSection n X ⟶ Z` with `q ≫ h` homotopic to `g`, and `h` is unique up to homotopy", with a proof route that I checked step by step.
- R06 (§5.2.1, §5.3.6 without "Kan complex") — repaired: both begin "for a Kan complex `X`"; the limit statement is for every simplicial set.
- Small corrections C01–C04 and format notes N01–N04 of that review: all applied (the loop `0 → 1 ← 0`; Props 3.3.6.9 and 3.3.6.7 exchanged; `n ≤ −2` separated; "by another construction, a quotient"; item kinds; locators or "proved here"; proposed names listed; §2.2.4 added). C05 is C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Conventions: product on `π n` | Tau Ceti `π.mul_mk_eq_iff`, `MulStruct p q pq (Fin.last n)`; `n = 1` | faces `d_{n−1}, d_n, d_{n+1}` are `q, pq, p`; `n = 1`: edges 01 = `p`, 12 = `q` | "first `p`" holds; opposite of Kerodon 3.2.2.14 |
| Conventions: nerve of `SingleObj G` | `comp_as_mul`: `f ≫ g = g * f` | `[f][g] = [f ≫ g] = [g * f]`; for `Gᵐᵒᵖ`: `[f][g] = [f * g]` | anti-isomorphism; §5.3.1 isomorphism |
| §1.1.2 | Cisinski Lemma 3.1.3; `{1} ⊆ Δ[1]` | source: `{1}`-prisms and horns `0 < k ≤ n`; `{1} = Λ[1, 1]` | matches |
| §1.2 existence (sample) | Cisinski Thm 3.1.8, Def. 3.1.9; Part CylinderModelStructures §2.2.1, §2.2.2 | unique structure, cofibrations monos, fibrant = Kan; anodyne trivial cofibrations; fibrations between fibrant = Kan fibrations | supported |
| §1.4.1–§1.4.3 (sample) | Cisinski Props 3.1.13, 3.1.14, Thm 3.1.16; `X_k = Δ[1]` constant | iff `A₀ ⊔ A₀ ⟶ A₁` mono; diagonal `Δ[1]`, wrong formula gives two points | supported |
| §2.3.1, §2.3.2 (sample) | Cisinski Cor. 3.1.28, Thm 3.1.29; `{0} ⊆ Δ[1]` along `{1} ⊆ Δ[1]` | pullback `∅ ⟶ Δ[0]`, not an equivalence; source proves both identifications | supported; Check true |
| §2.3.3 | Kerodon Prop. 3.3.7.6; `∅ ⟶ S`, `S ≠ ∅` | (3) ⇔ (4); empty fibers not weakly contractible, map not an equivalence | supported |
| Layer 2 Check on `ρ` | map `sd Δ[1] ⟶ Δ[1]`: `{0} ↦ 0`, `{01} ↦ 1`, `{1} ↦ 0` | monotone; both ends 0; not constant; `Δ[1]` has no non-degenerate loop | true |
| §3.1 (sample) | Kerodon Lemmas 3.2.3.8–9, Rem. 3.2.2.17, Ex. 3.2.2.18, Variant 3.2.5.5, Thm 3.2.6.1; Mathlib `Aut` | `Aut`: `x * y = y ≫ x`; `π 1`: `[p][q] = p ≫ q`; action side unstated | supported; anti-isomorphism true; C02 |
| §3.2 Whitehead (sample) | Kerodon Thm 3.2.7.1, Prop. 3.2.7.2; Cisinski Cor. 3.8.14; point into two points | `π₀` not bijective, all `π n` at the basepoint trivial | supported; Lean form agrees |
| §3.3 (sample) | Kerodon Rem. 3.1.1.8, Rem. 3.2.2.16, Prop. 3.2.8.3 | filtered colimits of Kan fibrations; `π n` preserves filtered colimits; stability in the arrow category | supported |
| §3.4 (sample) | Kerodon Prop. 3.4.2.16, Cor. 3.4.2.17; `∂Δ[1] ⊆ Δ[1]`; `S = ∅` | fibers over vertices points, over the edge `∂Δ[1]`; `∅ ⟶ ∅` an equivalence | supported |
| §3.5 (sample) | route of §3.5.1; object into two-object discrete category; StableHomotopyKTheory §2.31 on main | `n`-simplices `⨿ K_{m_n}`: colimits preserved; comma categories point and empty; same theorem on classifying spaces | routes sound; R01 |
| §4.1 (sample) | Kerodon Def. 3.5.1.13, Prop. 3.5.1.22, Cor. 3.5.1.28 against `f ≫ g` | (2): `g∘f` n, `g` n+1 ⇒ `f` n; (3) shifted: `f` n−1, `g∘f` n ⇒ `g` n | matches |
| §4.2 (sample) | Kerodon Prop. 3.5.2.1, Cor. 3.5.2.2; `∂Δ[n] ⊆ Δ[n]`, `n = 0, 1, 2` | `∅ ⟶ Δ[0]` (−1)- not 0-connective; `π₀` not bijective; `ℤ ⟶ 0` not injective | supported; Check true |
| §4.3 (sample) | Kerodon Cor. 3.5.2.7; `Δ[0] ⟵ X ⟶ Δ[0]`, `X` acyclic, `π 1 ≠ 1` | source: `f` ⇒ `f′`; `ΣX` weakly contractible, `X ⟶ Δ[0]` 1- not 2-connective | one direction, as stated |
| §4.4.3 (sample) | HTT Lemma 6.5.3.10; `Y` constant on `Δ[n+1]`, `X = sk_n` | diagonal `∂Δ[n+1] ⊆ Δ[n+1]`: n- not (n+1)-connective; cancellation: `a` n-connective, `a ≫ f′` n-connective ⇒ `f′` | supported; sharp |
| §4.4.4 (sample) | HTT Lemma 6.5.3.11, Rem. 6.5.4.7; Čech nerve; `X = ∅`; base not Kan | matching maps `U ⟶ X` then isomorphisms; `∅ ⟶ ∅`; vertex lifting needs no Kan base | true; C03 |
| §5.1 (sample) | Kerodon Def. 3.5.7.1, Exs 3.5.7.3–4, Props 3.5.7.9, 3.5.7.30; `P_n Δ[1]` | `n = −1` empty or contractible, `n ≤ −2` contractible; `P_n Δ[1] = Δ[1]`; `q` is (n+1)-connective | supported; route of §5.1.3 closes |
| §5.2 (sample) | long exact sequence of `P_{n+1}X ⟶ P_nX`; Milnor sequence for §5.2.2 | fiber: `π_{n+1}` only, connected; `lim¹` of an eventually constant tower is 0 | true; sources not read |
| §5.3.5, §5.3.7 | Kerodon Cor. 3.5.7.19; `n = 1` non-abelian; `H̃^{n−k}(K(A, n); B)` | `n ≥ 1` only; `π₀ = Hom(A, B)`, higher groups 0; kernel of centralizer into `H` trivial | true |
| §6.1 (sample) | Kerodon Cor. 3.6.4.3; Part ModelCategories §2.3.2; `∂Δ[1] ⟶ Δ[0]`, `Δ[1] ⟶ Δ[0]` | (1) ⇔ (2); same cofibrations and fibrant objects ⇒ same weak equivalences; 2 vs 4 classes | supported |
| `Suggested.lean`, nine theorems | one tactic each (`rfl`, `infer_instance`, `simp`, `constructor <;> simp`, `simp_all`) on a copy | nine `sorry` warnings remain; no error | none closes; no padding |

- Downstream use: the Kan–Quillen model structure with its three classes (README "Downstream consumers": §1.2.1, §2.3.2), 5 clauses: `ModelCategory SSet` → Mathlib; cofibrations = monomorphisms → Mathlib; fibrations = Kan fibrations → Mathlib's scoped class; weak equivalences → the class restated in the file (Tau Ceti after the pin); trivial fibrations = `(monomorphisms SSet).rlp` → derived in a probe copy of the file from `exists_modelCategoryKanQuillen` and `rlp_monomorphisms_eq`, no error.
- Downstream use: Whitehead's theorem (§3.2.3), 4 clauses: Kan complexes → Mathlib `SSet.KanComplex`; `π₀` → Mathlib `SSet.mapπ₀`; `π (n + 1)` and its map → Tau Ceti `SSet.KanComplex.π.map` at the pin; weak homotopy equivalence → as above.
- Downstream use: the comparison (§6.1.1), 3 clauses: realization weak equivalences → Tau Ceti scoped instance at the pin (`weakEquivalence_iff` checked in the probe copy); `kanQuillen_modelCategory` → GeneralizedCohomology §G2.1 on main (declared in its `Suggested.lean`); uniqueness → Part ModelCategories §2.3.2.
- Source locators checked against the text: Cisinski 28 (all), Kerodon 44 items (all, each at its number and kind), HTT 4, Higher Algebra 1. Not read: May, Goerss–Jardine, Hirschhorn, Bousfield–Kan, Quillen.
- Library declarations opened at the pin: Tau Ceti `WeakEquivalence.lean`, `WeaklyContractible.lean`, `TrivialFibration.lean`, `KanComplex/HomotopyGroup.lean`, `SimplicialObject/{Bisimplicial,Matching,Hypercover}.lean`, `DoldKan/HomotopyGroups.lean`; Mathlib `KanComplex/MulStruct.lean`, `Endomorphism.lean`, `SingleObj.lean`, `Subdivision.lean`, `Skeleton.lean`, `PushoutProduct.lean`. The 22 names of the second Tau Ceti list were found at Tau Ceti `7949594`.
- Cross-roadmap citations resolved: 14 sections of Part ModelCategories, 4 of Part ReedyCategories, 15 of Part CylinderModelStructures (all present at this head with the cited content); GeneralizedCohomology §2.1 (G2.1) on main.
- Dependency check output: `CYCLE through open pull requests: KanQuillen (#4663) cites CylinderModelStructures; CylinderModelStructures (#4662) cites ModelCategories; EnrichedLocalization (#2269) cites KanQuillen`; `CYCLE through open pull requests: KanQuillen (#4663) cites ModelCategories; EnrichedLocalization (#2269) cites KanQuillen`; `CYCLE through open pull requests: KanQuillen (#4663) cites ReedyCategories; ReedyCategories (#4661) cites ModelCategories; EnrichedLocalization (#2269) cites KanQuillen`; `depcheck: 46 roadmaps, 162 edges, 3 problem(s)`. No UPWARD line.
- Elaboration of `Suggested.lean` at this head: nine `sorry` warnings (lines 73, 82, 88, 94, 101, 108, 115, 124, 134), nothing else. The elaborated types were compared with the README statements: no binder lost, same generality. No `set_option`, no sorried data, no machine path.
- Against its base the pull request changes this folder and 30 lines of the family index only; the six other files reported as outside the folder belong to the earlier branches of the stack.

Overlap check: read CylinderModelStructures, SimplicialCategories and the family's later Parts (open), InfinityCategoryFoundations and LimitsAndKanExtensions (open, #2270), StableHomotopyKTheory, GeneralizedCohomology, EnhancedDerivedSheaves (main); shared: the Kan–Quillen model structure, owned on main by GeneralizedCohomology §G2.1 and compared in §6.1.1; Quillen's Theorem A, owned on main by StableHomotopyKTheory §2.31 (R01); the folder itself, also added by #2269, which the description says this series supersedes. Theorem A of #2270 is the ∞-categorical one, a different statement.

Source independence: 12 passages compared with 3 sources (Cisinski, Kerodon, HTT), none shared; largest share Kerodon, about 50 of about 98 locators; contents compared with Kerodon Chapter 3 and Cisinski §3.1: independent (Layer 1 has no counterpart in Kerodon's chapter, Layer 2 precedes Layer 3 against Kerodon's order, and §3.5 splits over Layers 4 and 5). May, Goerss–Jardine, Hirschhorn, Bousfield–Kan and Quillen could not be read.

Research link: Layers 1–2 are Quillen's model structure on simplicial sets (1967) by the route of Cisinski (2019, §3.1) through Kan's `Ex^∞`; §3.5.2 is Theorem A of Quillen (1973); §4.4 is the case of spaces of Lurie, *Higher Topos Theory* (2009), Lemmas 6.5.3.10–6.5.3.11. Rests on the README's References and the texts read.

## Not verifiable

- May, §8 and §23 (§5.1.2, §5.2.1, §5.3.3, §5.3.4, §5.3.6, §5.3.7): no legal copy found through the sources service.
- Hirschhorn, §18.9 (§3.5.1, §3.5.3): no legal copy found.
- Goerss–Jardine, §VI.2; Bousfield–Kan, XII.5.2; Quillen, Theorem A: resolve only to a paywalled publisher; cited by locator.

Automatic checks set aside as false positives: the three reported cycles through open pull requests, which arise only because the older pull request that this series is to supersede carries its own copies of the KanQuillen and ModelCategories folders (the stack itself is linear); the six files reported as changed outside the folder, which are the earlier Parts of the stacked series and not this pull request's change against its base; one Tau Ceti name of the second contract list (the lemma that homotopy equivalences are weak homotopy equivalences) read as a name this roadmap's Lean file should declare.

## Source issues

- **Error** in Kerodon at Corollary 3.5.7.19 (tag 0556): the source says a Kan complex is homotopy equivalent to K(G, 0) for a set G exactly when it is 0-truncated and 0-connective; it should be a nonempty set G, since K(∅, 0) is empty and not 0-connective; affects a stated result.

## For the human reviewers

- **Scope.** GeneralizedCohomology §2.1 (G2.1) on main and §1.2.1 here each construct the Kan–Quillen model structure, by different routes; §6.1.1 proves them equal. Which roadmap keeps the construction is undecided.
- **Scope.** Pull request #2269 also adds `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`; the description says this series "will eventually supersede #2269". One of the two must be closed or rebased.
- **Not tested.** Twenty-two Tau Ceti declarations of the supplier contracts are not at the pinned revision `2fd255d`; I found them at Tau Ceti `7949594`. Until the pin moves, `Suggested.lean` restates `IsWeakHomotopyEquivalence`.
- **Licence.** Kerodon was read from a cached copy of kerodon.net, a host in no licence class of the sources service; Cisinski's book from the author's page, whose cover sheet forbids redistribution.
- **Not tested.** May, Goerss–Jardine, Hirschhorn, Bousfield–Kan and Quillen (1973) were not read; six targets of Layer 5 and §3.5.1–§3.5.3 rest on them by locator.
