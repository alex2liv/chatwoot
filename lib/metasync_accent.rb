# frozen_string_literal: true

# Metasync: busca sem acento e sem diferenciar maiusculas ("claudio" acha "Cláudio" e vice-versa).
# Sem extensao do Postgres: usa translate() + lower().
module MetasyncAccent
  FROM = 'áàâãäåéèêëíìîïóòôõöúùûüçñÁÀÂÃÄÅÉÈÊËÍÌÎÏÓÒÔÕÖÚÙÛÜÇÑ'
  TO   = 'aaaaaaeeeeiiiiooooouuuucnaaaaaaeeeeiiiiooooouuuucn'

  # SQL: coluna sem acento LIKE :search (o termo ja vem normalizado por .normalize)
  def self.col(column)
    "translate(lower(#{column}), '#{FROM}', '#{TO}')"
  end

  def self.normalize(term)
    term.to_s.downcase.tr(FROM, TO)
  end
end
