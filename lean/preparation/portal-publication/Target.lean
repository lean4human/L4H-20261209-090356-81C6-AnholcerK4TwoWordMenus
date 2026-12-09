import Mathlib.Data.List.MinMax
import Mathlib.Logic.Equiv.Basic

/-- Each agent ranks the six goods from highest to lowest score. -/
def AnholcerK4Menu.Profile := Fin 4 → {order : List (Fin 6) // order.Perm (List.finRange 6)}

private def AnholcerK4Menu.score (p : AnholcerK4Menu.Profile) (i : Fin 4) (g : Fin 6) : Nat :=
  6 - (p i).val.idxOf g

/-- Each turn assigns the called agent her highest-scoring remaining good. -/
def AnholcerK4Menu.draft (p : AnholcerK4Menu.Profile) :
    List (Fin 4) → List (Fin 6) → List (Fin 4 × Fin 6)
  | [], _ => []
  | i :: word, remaining =>
    match remaining.argmax (AnholcerK4Menu.score p i) with
    | none => []
    | some g => (i, g) :: AnholcerK4Menu.draft p word (remaining.erase g)

private def AnholcerK4Menu.bundle (p : AnholcerK4Menu.Profile)
    (w : List (Fin 4)) (i : Fin 4) : List (Fin 6) :=
  (AnholcerK4Menu.draft p w (List.finRange 6)).filterMap fun (j, g) =>
    if i = j then some g else none

private def AnholcerK4Menu.value (p : AnholcerK4Menu.Profile)
    (i : Fin 4) (goods : List (Fin 6)) : Nat :=
  (goods.map (AnholcerK4Menu.score p i)).sum

/-- Both directions of every edge of the complete graph satisfy EFX. -/
def AnholcerK4Menu.EFX (p : AnholcerK4Menu.Profile) (w : List (Fin 4)) : Prop :=
  ∀ i j : Fin 4, i ≠ j → ∀ g ∈ AnholcerK4Menu.bundle p w j,
    AnholcerK4Menu.value p i ((AnholcerK4Menu.bundle p w j).erase g) ≤
      AnholcerK4Menu.value p i (AnholcerK4Menu.bundle p w i)

/-- The positive assertion in the first question of Anholcer et al., Problem 7.4. -/
def wishpool_target_prop : Prop :=
  ∃ left right : List (Fin 4), left.length = 6 ∧ right.length = 6 ∧
    ∀ p : AnholcerK4Menu.Profile, AnholcerK4Menu.EFX p left ∨ AnholcerK4Menu.EFX p right
