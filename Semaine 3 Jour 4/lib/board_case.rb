
# Définition de la classe BoardCase.
class BoardCase
  # Crée automatiquement les getters et setters pour position et value.
  attr_accessor :position, :value

  # Méthode appelée quand on crée une nouvelle case.
  def initialize(position)
    # Stocke la position de la case (ex : A1, B2, C3).
    @position = position

    # Initialise la case comme vide avec un espace.
    @value = " "
  end

  # Méthode qui vérifie si la case est vide.
  def empty?
    # Retourne true si la valeur est un espace, sinon false.
    @value == " "
  end
end