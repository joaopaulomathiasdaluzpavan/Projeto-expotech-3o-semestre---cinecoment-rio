-- Criação do banco de dados com suporte a caracteres especiais
CREATE DATABASE IF NOT EXISTS sistema_filmes 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

USE sistema_filmes;

-- Tabela de Usuários
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL UNIQUE,
    senha VARCHAR(64) NOT NULL, -- Aumentado para 64 caracteres para suportar o hash SHA-256
    perfil ENUM('ADMIN', 'USUARIO') NOT NULL
);

-- Tabela de Filmes
CREATE TABLE filmes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    diretor VARCHAR(100) NOT NULL,
    ano INT NOT NULL,
    genero VARCHAR(50) NOT NULL,
    enredo TEXT,          -- Adicionado para suportar o campo "enredo" do frontend
    imagem LONGTEXT,      -- Adicionado para suportar imagens em Base64 enviadas pelo frontend
    CONSTRAINT chk_ano CHECK (ano > 1800 AND ano <= 2100)
);

-- Tabela de Avaliações
CREATE TABLE avaliacoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    filme_id INT NOT NULL,
    usuario_id INT NOT NULL,
    nota INT NOT NULL,
    comentario TEXT,
    FOREIGN KEY (filme_id) REFERENCES filmes(id) ON DELETE CASCADE,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    CONSTRAINT chk_nota CHECK (nota BETWEEN 1 AND 5)
);

-- Inserts Iniciais de Usuários (Já com a senha em Hash SHA-256)
INSERT INTO usuarios (nome, senha, perfil) VALUES
('admin', SHA2('123', 256), 'ADMIN'),
('joao', SHA2('abc123', 256), 'USUARIO'),
('maria', SHA2('senha123', 256), 'USUARIO'),
('pedro', SHA2('teste123', 256), 'USUARIO'),
('ana', SHA2('abc456', 256), 'USUARIO');

-- Inserts Iniciais de Filmes
INSERT INTO filmes (titulo, diretor, ano, genero, enredo) VALUES
('Interestelar', 'Christopher Nolan', 2014, 'Ficção Científica', 'Um grupo de astronautas viaja através de um buraco de minhoca em busca de um novo lar para a humanidade.'),
('Parasita', 'Bong Joon-ho', 2019, 'Drama', 'A família de Ki-taek está desempregada, mas o filho mais velho começa a dar aulas para a filha de uma família rica, interligando suas vidas.'),
('Clube da Luta', 'David Fincher', 1999, 'Drama', 'Um trabalhador de escritório deprimido e um vendedor de sabonete formam um clube da luta underground.');