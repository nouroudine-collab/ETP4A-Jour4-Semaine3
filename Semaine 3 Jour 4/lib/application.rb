
# Définition de la classe Application.
class Application
  # Méthode appelée quand on crée l'application.
  def initialize
    # Initialise le compteur de parties à 1.
    @game_number = 1
  end

  # Lance l'application.
  def perform
    # Démarre une boucle de parties.
    loop do
      # Efface l'écran.
      Show.clear_screen

      # Affiche le titre avec le numéro de partie.
      Show.display_title(@game_number)

      # Crée une nouvelle partie.
      game = Game.new(@game_number)

      # Lance la partie.
      game.play

      # Demande si les joueurs veulent rejouer.
      answer = Show.ask_replay

      # Quitte la boucle si la réponse n'est pas "o".
      break unless answer == "o"

      # Passe à la partie suivante.
      @game_number += 1
    end

    # Affiche un message de fin.
    puts

    # Remercie les joueurs.
    puts "Merci d'avoir joué. À bientôt !"
  end
end