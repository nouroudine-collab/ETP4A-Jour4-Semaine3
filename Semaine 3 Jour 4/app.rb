
# Charge la classe Application depuis le dossier lib.
require_relative "lib/application"

# Charge la classe Game depuis le dossier lib.
require_relative "lib/game"

# Charge la classe Player depuis le dossier lib.
require_relative "lib/player"

# Charge la classe Board depuis le dossier lib.
require_relative "lib/board"

# Charge la classe BoardCase depuis le dossier lib.
require_relative "lib/board_case"

# Charge la classe Show depuis le dossier lib.
require_relative "lib/show"

# Instancie l'application puis lance le programme.
Application.new.perform