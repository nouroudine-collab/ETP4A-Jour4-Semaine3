
# Définition de la classe Game.
class Game
  # Crée automatiquement les getters et setters pour plusieurs attributs.
  attr_accessor :players, :board, :current_player_index, :status, :game_number

  # Méthode appelée quand on crée une nouvelle partie.
  def initialize(game_number = 1)
    # Stocke le numéro de la partie.
    @game_number = game_number

    # Demande le prénom du joueur 1.
    player1_name = Show.ask_player_name(1)

    # Demande le prénom du joueur 2.
    player2_name = Show.ask_player_name(2)

    # Crée les deux joueurs avec leurs symboles.
    @players = [
      Player.new(player1_name, "X"),
      Player.new(player2_name, "O")
    ]

    # Crée un nouveau plateau vide.
    @board = Board.new

    # Définit que le joueur courant est le joueur d'indice 0.
    @current_player_index = 0

    # Définit l'état initial de la partie.
    @status = :ongoing
  end

  # Retourne le joueur dont c'est le tour.
  def current_player
    # Renvoie le joueur à l'indice courant.
    @players[@current_player_index]
  end

  # Change de joueur.
  def switch_player
    # Passe de 0 à 1 ou de 1 à 0.
    @current_player_index = 1 - @current_player_index
  end

  # Lance la boucle principale de la partie.
  def play
    # Continue tant que la partie n'est pas terminée.
    until @board.game_over?
      # Efface l'écran.
      Show.clear_screen

      # Affiche le titre.
      Show.display_title(@game_number)

      # Affiche le plateau actuel.
      Show.display_board(@board)

      # Initialise la variable position.
      position = nil

      # Boucle jusqu'à obtenir un coup valide.
      loop do
        # Demande au joueur courant où il veut jouer.
        position = Show.ask_move(current_player)

        # Sort de la boucle si le coup a bien été joué.
        break if @board.play_turn(position, current_player.symbol)

        # Affiche un message d'erreur si le coup est invalide.
        Show.invalid_move_message
      end

      # Quitte la boucle principale si la partie est terminée.
      break if @board.game_over?

      # Passe au joueur suivant.
      switch_player
    end

    # Efface l'écran pour l'affichage final.
    Show.clear_screen

    # Réaffiche le titre.
    Show.display_title(@game_number)

    # Réaffiche le plateau final.
    Show.display_board(@board)

    # Affiche le résultat final.
    announce_result
  end

  # Annonce le résultat de la partie.
  def announce_result
    # Récupère le symbole du gagnant, ou nil s'il n'y en a pas.
    winner_symbol = @board.winner_symbol

    # Vérifie s'il y a un gagnant.
    if winner_symbol
      # Cherche le joueur correspondant au symbole gagnant.
      winner = @players.find { |player| player.symbol == winner_symbol }

      # Met à jour le statut de la partie.
      @status = :won

      # Affiche le message de victoire.
      Show.winner_message(winner)
    else
      # Met à jour le statut de la partie en match nul.
      @status = :draw

      # Affiche le message de match nul.
      Show.draw_message
    end
  end
end