-- tabela de perfis de acesso
DROP TABLE IF EXISTS profiles CASCADE;
CREATE TABLE profiles (
    profile_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    profile_name VARCHAR(100) NOT NULL UNIQUE
);
INSERT INTO profiles (profile_name) VALUES ('Admin'), ('Editor'), ('Readonly');

-- tabela de usuarios
DROP TABLE IF EXISTS users CASCADE;
CREATE TABLE users (
    user_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    user_email VARCHAR(150) NOT NULL UNIQUE,
    user_pswd VARCHAR(255) NOT NULL,
    user_profile_id INTEGER NOT NULL REFERENCES profiles(profile_id) ON UPDATE RESTRICT ON DELETE RESTRICT,
    user_status BOOLEAN NOT NULL DEFAULT TRUE,
    user_created TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    user_last_updated TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (user_name, user_email, user_pswd, user_profile_id, user_status) VALUES
('System', 'admin@admin.com', 'A665A45920422F9D417E4867EFDC4FB8A04A1F3FFF1FA07E998E86F7F7A27AE3', 1, TRUE);

DROP TABLE IF EXISTS log CASCADE;
CREATE TABLE log (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    log_user_id INTEGER NOT NULL REFERENCES users(user_id) ON UPDATE RESTRICT ON DELETE RESTRICT,
    log_content VARCHAR NOT NULL,
    log_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE profiles IS 'Tabela de perfis de acesso do sistema';
COMMENT ON COLUMN profiles.profile_name IS 'Nome do perfil de acesso';

COMMENT ON TABLE users IS 'Tabela de usuarios do sistema';
COMMENT ON COLUMN users.user_profile_id IS 'Perfil de acesso';
COMMENT ON COLUMN users.user_status IS 'FALSE = Inativo  TRUE = Ativo';
COMMENT ON COLUMN users.user_created IS 'Data da criacao';
COMMENT ON COLUMN users.user_last_updated IS 'Data da ultima alteracao';

-- -------------------------------------------------------------------------------------------------------------------

-- tabela de especies de arvores
DROP TABLE IF EXISTS tree_species CASCADE;
CREATE TABLE tree_species (
    species_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    species_name VARCHAR(100) NOT NULL UNIQUE,
    species_description VARCHAR NOT NULL
);
INSERT INTO tree_species (species_name, species_description)
VALUES
('Acerola','Arvore ou arbusto tropical que produz frutos vermelhos extremamente ricos em vitamina C. Muito cultivada em quintais e pomares domesticos, e resistente e de facil manejo.'),
('Amoreira', 'Arvore de porte medio, cultivada para seus frutos doces e suculentos. Suas folhas tambem sao usadas na criacao do bicho-da-seda. Adapta-se bem a diferentes climas.'),
('Aroeira-pimenteira', 'Especie identificada como Aroeira-pimenteira'),
('Aroeira-salsa', 'Especie identificada como Aroeira-salsa'),
('Chapeu-de-sol', 'Arvore ornamental conhecida por sua copa ampla e arredondada'),
('Escova de garrafa', 'A Escova de Garrafa e uma arvore de pequeno porte, nativa da America do Sul, conhecida por suas flores vermelhas vibrantes que se assemelham a escovas usadas para limpar garrafas. Utilizada em paisagismo urbano devido à sua resistencia'),
('Falsa Murta', 'Especie arbustiva usada em cercas vivas e ornamentacao'),
('Ficus', 'Arvore de grande porte, muito utilizada em areas urbanas'),
('Ipe Amarelo', 'Especie ornamental de flores amarelas'),
('Ipe Anao de Jardim', 'Especie ornamental de pequeno porte'),
('Ipes','Arvores nativas do Brasil, famosas por suas flores vibrantes em amarelo, roxo, rosa e branco. Símbolo nacional, muito usadas em paisagismo urbano.'),
('Leucena', 'Especie arborea Leucena'),
('Ligustro', 'Especie usada em arborizacao e cercas vivas'),
('Limoeiro','Arvore frutífera de pequeno porte que produz limoes amarelos ricos em vitamina C. Muito cultivada em hortas e jardins, exige sol e regas regulares.'),
('Magnolia','Arvore ornamental conhecida por suas grandes flores perfumadas.'),
('Mamoeiro','Arvore tropical que produz frutos comestíveis conhecidos como mamoes.'),
('Monguba','Arvore nativa da Amazonia, conhecida por seus frutos comestíveis.'),
('Nao identificada', 'Especie nao identificada'),
('Oiti', 'Especie identificada como Oiti'),
('Pata de vaca', 'Arvore ornamental com flores caracteristicas em formato de pata'),
('Pingo-de-ouro','Arvore ornamental com flores amarelas vibrantes.'),
('Pingo de ouro','Arvore ornamental com flores amarelas vibrantes.'),
('Pinha','Arvore tropical que produz frutos conhecidos como pinhas ou frutos do abacaxi.'),
('Quaresmeira', 'Arvore ornamental de flores roxas, tipica da Mata Atlantica'),
('Reseda', 'Arvore ornamental de pequeno porte, tambem chamada de Lagerstroemia'),
('Sibipiruna', 'Arvore nativa do Brasil, muito usada em arborizacao urbana'),
('Flamboyant', 'Arvore ornamental de flores vermelhas vibrantes, muito utilizada em paisagismo urbano.'),
('Jacaranda', 'Arvore ornamental de flores roxas, muito utilizada em paisagismo urbano.'),
('Jabuticabeira', 'Arvore frutífera nativa do Brasil, conhecida por seus frutos pequenos e doces que crescem diretamente no tronco. Muito cultivada em quintais e jardins.'),
('Jatoba', 'Arvore nativa do Brasil, conhecida por sua madeira resistente e frutos comestíveis.'),
('Manga', 'Arvore frutífera tropical que produz mangas, frutas doces e suculentas. Muito cultivada em quintais e pomares, exige clima quente e regas regulares.'),
('Pau-brasil', 'Arvore nativa do Brasil, simbolo nacional, conhecida por sua madeira vermelha e flores amarelas. Muito utilizada em paisagismo urbano.'),
('Pau Brasil', 'Arvore nativa do Brasil, simbolo nacional, conhecida por sua madeira vermelha e flores amarelas. Muito utilizada em paisagismo urbano.'),
('Mangueira', 'Arvore frutífera tropical que produz mangas, frutas doces e suculentas. Muito cultivada em quintais e pomares, exige clima quente e regas regulares.'),
('Cajueiro', 'Arvore frutífera tropical que produz cajus, frutas doces e suculentas. Muito cultivada em quintais e pomares, exige clima quente e regas regulares.'),
('Canelinha', 'Arvore nativa do Brasil, conhecida por sua madeira resistente e frutos comestíveis. Muito utilizada em paisagismo urbano.'),
('Cipreste', 'Arvore ornamental de grande porte, conhecida por sua forma cônica e folhagem densa. Muito utilizada em paisagismo urbano.'),
('Ipe Roxo', 'Arvore ornamental de flores roxas, muito utilizada em paisagismo urbano.'),
('Mulateiro', 'Arvore nativa do Brasil, conhecida por sua madeira resistente e frutos comestíveis. Muito utilizada em paisagismo urbano.'),
('Melaleuca', 'Arvore ornamental de flores brancas e folhagem densa, nativa da Australia. Muito utilizada em paisagismo urbano devido à sua resistencia e adaptabilidade.'),
('Manaca da Serra', 'Arvore ornamental de flores roxas, nativa da Mata Atlantica. Muito utilizada em paisagismo urbano.'),
('Cassia', 'Arvore ornamental de flores amarelas, muito utilizada em paisagismo urbano.'),
('Gravioleira', 'Arvore tropical que produz frutos conhecidos como gravioas, frutas doces e suculentas. Muito cultivada em quintais e pomares, exige clima quente e regas regulares.'),
('Jaqueira', 'Arvore tropical que produz frutos conhecidos como gravioas, frutas doces e suculentas. Muito cultivada em quintais e pomares, exige clima quente e regas regulares.');

-- tabela de estado de conservacao
DROP TABLE IF EXISTS conservation_status CASCADE;
CREATE TABLE conservation_status (
    conservation_status_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    conservation_status_desc VARCHAR(100) NOT NULL UNIQUE
);
INSERT INTO conservation_status (conservation_status_desc) VALUES ('Bom'), ('Otimo'), ('Morto'), ('Morta'), ('Pessimo'), ('Regular');

-- tabela de lesao
DROP TABLE IF EXISTS injury CASCADE;
CREATE TABLE injury (
    injury_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    injury_desc VARCHAR(100) NOT NULL UNIQUE
);
INSERT INTO injury (injury_desc) VALUES ('Lesao Ausente'), ('Lesao Leve'), ('Lesao Media'), ('Lesao Grave'), ('Vandalismo');

-- tabela de conflito
DROP TABLE IF EXISTS conflict CASCADE;
CREATE TABLE conflict (
    conflict_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    conflict_desc VARCHAR(100) NOT NULL UNIQUE
);
INSERT INTO conflict (conflict_desc) VALUES ('Sem Conflito'), ('Sem conflito'), ('Embaixo de Fiacao'), ('Esquina'), ('Oculta Placas'), ('Poste');

-- tabela de recomendacao de manejo
DROP TABLE IF EXISTS recomended_management CASCADE;
CREATE TABLE recomended_management (
    recomended_management_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    recomended_management_desc VARCHAR(200) NOT NULL UNIQUE
);
INSERT INTO recomended_management (recomended_management_desc) VALUES ('Reparo de danos'), ('Poda de Adequacao'), ('Substituicao'), ('Ampliar Canteiro'), ('Oculta Placas'), ('Poda de Limpeza');

-- tabela de estrutura urbana
DROP TABLE IF EXISTS urban_structure CASCADE;
CREATE TABLE urban_structure (
    urban_structure_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    urban_structure_desc VARCHAR(200) NOT NULL UNIQUE
);
INSERT INTO urban_structure (urban_structure_desc) VALUES ('Sem ataque'), ('Calcada'), ('Canteiro'), ('Leito Carrocavel'), ('Construcao');

-- tabela de altura
DROP TABLE IF EXISTS height CASCADE;
CREATE TABLE height (
    height_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    height_desc VARCHAR(200) NOT NULL UNIQUE
);
INSERT INTO height (height_desc) VALUES ('Muro (2.5 m)'), ('Casa (4.5 m)'), ('Sobrado (7.0 m)'), ('Poste (12.0 m)');

-- tabela de pragas e doencas
DROP TABLE IF EXISTS pests CASCADE;
CREATE TABLE pests (
    pests_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    pests_desc VARCHAR(200) NOT NULL UNIQUE
);
INSERT INTO pests (pests_desc) VALUES ('Sem Ataque'), ('Caule'), ('Copa'), ('Raiz'), ('Folhas'), ('Frutos'), ('Ramos'), ('Flores'), ('Folha');

-- tabela de arvores
DROP TABLE IF EXISTS trees CASCADE;
CREATE TABLE trees (
    tree_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tree_latitude DECIMAL NOT NULL,
    tree_longitude DECIMAL NOT NULL,
    tree_species_id INTEGER NOT NULL REFERENCES tree_species(species_id) ON UPDATE RESTRICT ON DELETE RESTRICT,
    tree_dap_cm DECIMAL NOT NULL,
    tree_height_id INTEGER NOT NULL REFERENCES height(height_id) ON UPDATE RESTRICT ON DELETE RESTRICT,
    tree_conservation_status_id INTEGER NOT NULL REFERENCES conservation_status(conservation_status_id) ON UPDATE RESTRICT ON DELETE RESTRICT,
    tree_pests_id INTEGER NOT NULL REFERENCES pests(pests_id) ON UPDATE RESTRICT ON DELETE RESTRICT,
    tree_root_exposure BOOLEAN NOT NULL,
    tree_conflict_id INTEGER NOT NULL REFERENCES conflict(conflict_id) ON UPDATE RESTRICT ON DELETE RESTRICT,
    tree_pedestrian_free_area VARCHAR(50) NOT NULL,
    tree_urban_structure_id INTEGER NOT NULL REFERENCES urban_structure(urban_structure_id) ON UPDATE RESTRICT ON DELETE RESTRICT,
    tree_injury_id INTEGER NOT NULL REFERENCES injury(injury_id) ON UPDATE RESTRICT ON DELETE RESTRICT,
    CONSTRAINT iuq_trees UNIQUE (tree_latitude, tree_longitude, tree_species_id)
);

-- tabela MxN entre trees e recomended_management
DROP TABLE IF EXISTS tree_recomended_management CASCADE;
CREATE TABLE tree_recomended_management (
    tree_recomended_management_tree_id INTEGER NOT NULL REFERENCES trees(tree_id) ON UPDATE CASCADE ON DELETE CASCADE,
    tree_recomended_management_id INTEGER NOT NULL REFERENCES recomended_management(recomended_management_id) ON UPDATE CASCADE ON DELETE CASCADE,
    PRIMARY KEY (tree_recomended_management_tree_id, tree_recomended_management_id)
);

COMMENT ON TABLE tree_recomended_management IS 'MxN relationship between trees and recomended_management';
