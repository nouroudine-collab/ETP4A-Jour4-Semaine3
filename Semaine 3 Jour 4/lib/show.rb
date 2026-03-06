
# Définition de la classe Show.
class Show
  # Méthode de classe pour effacer le terminal.
  def self.clear_screen
    # Essaie la commande Unix/macOS, sinon Windows.
    system("clear") || system("cls")
  end

  # Méthode de classe pour afficher le titre du jeu.
  def self.display_title(game_number)
    # Affiche une ligne de séparation.
    puts "=" * 35

    # Affiche le nom du jeu.
    puts "         MORPION POO"

    # Affiche le numéro de la partie.
    puts "         Partie ##{game_number}"

    # Affiche une ligne de séparation.
    puts "=" * 35

    # Saute une ligne pour aérer l'affichage.
    puts
  end

  # Méthode de classe pour afficher le plateau.
  def self.display_board(board)
    # Affiche les numéros de colonnes.
    puts "      1   2   3"

    # Affiche une ligne horizontale.
    puts "    -------------"

    # Affiche la ligne A.
    puts "A   | #{board.cases["A1"].value} | #{board.cases["A2"].value} | #{board.cases["A3"].value} |"

    # Affiche une ligne horizontale.
    puts "    -------------"

    # Affiche la ligne B.
    puts "B   | #{board.cases["B1"].value} | #{board.cases["B2"].value} | #{board.cases["B3"].value} |"

    # Affiche une ligne horizontale.
    puts "    -------------"

    # Affiche la ligne C.
    puts "C   | #{board.cases["C1"].value} | #{board.cases["C2"].value} | #{board.cases["C3"].value} |"

    # Affiche une ligne horizontale.
    puts "    -------------"

    # Saute une ligne.
    puts
  end

  # Demande le prénom d'un joueur.
  def self.ask_player_name(player_number)
    # Affiche une question sans retour à la ligne.
    print "Joueur #{player_number}, entre ton prénom : "

    # Lit la saisie utilisateur et supprime le retour à la ligne.
    gets.chomp
  end

  # Demande à un joueur quelle case il veut jouer.
  def self.ask_move(player)
    # Affiche une consigne avec le nom et le symbole du joueur.
    print "#{player.name} (#{player.symbol}), choisis une case (ex: A1) : "

    # Lit la saisie, enlève les espaces inutiles et met en majuscules.
    gets.chomp.strip.upcase
  end

  # Affiche un message si le coup est invalide.
  def self.invalid_move_message
    # Informe l'utilisateur que le coup n'est pas accepté.
    puts "Coup invalide. Choisis une case existante et vide."
  end

  # Affiche le message de victoire.
  def self.winner_message(player)
    # Saute une ligne.
    puts

    # Affiche le nom du gagnant.
    puts "Bravo #{player.name} ! Tu as gagné la partie."

    # Saute une ligne.
    puts
  end

  # Affiche le message de match nul.
  def self.draw_message
    # Saute une ligne.
    puts

    # Affiche le message de nul.
    puts "Match nul ! Le plateau est rempli."

    # Saute une ligne.
    puts
  end

  # Demande aux joueurs s'ils veulent rejouer.
  def self.ask_replay
    # Affiche la question.
    print "Voulez-vous rejouer ? (o/n) : "

    # Lit la réponse et la met en minuscules.
    gets.chomp.strip.downcase
  end
end