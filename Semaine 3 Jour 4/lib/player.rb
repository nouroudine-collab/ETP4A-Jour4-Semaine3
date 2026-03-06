
# Définition de la classe Player.
class Player
  # Crée automatiquement les getters et setters pour name et symbol.
  attr_accessor :name, :symbol

  # Méthode appelée quand on crée un nouveau joueur.
  def initialize(name, symbol)
    # Stocke le prénom du joueur.
    @name = name

    # Stocke le symbole du joueur (X ou O).
    @symbol = symbol
  end
end