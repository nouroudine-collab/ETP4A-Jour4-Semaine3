
# Définition de la classe Board.
class Board
  # Crée automatiquement les getters et setters pour cases et turn_count.
  attr_accessor :cases, :turn_count

  # Constante contenant toutes les combinaisons gagnantes possibles.
  WINNING_COMBINATIONS = [
    # Première ligne horizontale.
    %w[A1 A2 A3],

    # Deuxième ligne horizontale.
    %w[B1 B2 B3],

    # Troisième ligne horizontale.
    %w[C1 C2 C3],

    # Première colonne verticale.
    %w[A1 B1 C1],

    # Deuxième colonne verticale.
    %w[A2 B2 C2],

    # Troisième colonne verticale.
    %w[A3 B3 C3],

    # Diagonale principale.
    %w[A1 B2 C3],

    # Diagonale secondaire.
    %w[A3 B2 C1]
  ].freeze

  # Méthode appelée quand on crée un nouveau plateau.
  def initialize
    # Crée un hash vide pour stocker les 9 cases.
    @cases = {}

    # Parcourt la liste des positions du plateau.
    %w[A1 A2 A3 B1 B2 B3 C1 C2 C3].each do |position|
      # Crée une BoardCase pour chaque position et la stocke dans le hash.
      @cases[position] = BoardCase.new(position)
    end

    # Initialise le compteur de coups à 0.
    @turn_count = 0
  end

  # Vérifie si une position existe bien sur le plateau.
  def valid_position?(position)
    # Retourne true si la clé existe dans le hash des cases.
    @cases.key?(position)
  end

  # Vérifie si la case donnée est vide.
  def case_empty?(position)
    # Appelle la méthode empty? sur la case correspondante.
    @cases[position].empty?
  end

  # Permet de jouer un coup sur le plateau.
  def play_turn(position, symbol)
    # Retourne false si la position n'existe pas.
    return false unless valid_position?(position)

    # Retourne false si la case n'est pas vide.
    return false unless case_empty?(position)

    # Place le symbole du joueur dans la case choisie.
    @cases[position].value = symbol

    # Incrémente le nombre total de coups joués.
    @turn_count += 1

    # Retourne true pour signaler que le coup a été joué avec succès.
    true
  end

  # Cherche s'il existe un gagnant sur le plateau.
  def winner_symbol
    # Parcourt toutes les combinaisons gagnantes.
    WINNING_COMBINATIONS.each do |combination|
      # Récupère les valeurs des trois cases de la combinaison.
      values = combination.map { |position| @cases[position].value }

      # Retourne le symbole si les trois valeurs sont identiques et non vides.
      return values[0] if values.uniq.length == 1 && values[0] != " "
    end

    # Retourne nil s'il n'y a pas encore de gagnant.
    nil
  end

  # Vérifie si le plateau est plein.
  def full?
    # Retourne true si 9 coups ont été joués.
    @turn_count >= 9
  end

  # Vérifie si la partie est terminée.
  def game_over?
    # Retourne true s'il y a un gagnant ou si le plateau est plein.
    !winner_symbol.nil? || full?
  end
end