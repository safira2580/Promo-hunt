-- PromoHunt PostgreSQL schema + data
-- Catálogo (72 juegos, 71 con descuento activo) tomado de producción el 11/12/2026.
-- Usuarios, reseñas, alertas, ventas y wishlist son datos de ejemplo, no de producción.
-- Compatible with docker-compose (DB already selected)


CREATE TABLE IF NOT EXISTS categoria (
  id_categoria SERIAL PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  descripcion TEXT,
  fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS genero (
  id_genero SERIAL PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  descripcion TEXT,
  fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS desarrollador (
  id_desarrollador SERIAL PRIMARY KEY,
  nombre VARCHAR(150) NOT NULL,
  pais VARCHAR(100),
  ciudad VARCHAR(100),
  fundacion DATE,
  sitio_web VARCHAR(255),
  logo VARCHAR(255),
  descripcion TEXT
);

CREATE TABLE IF NOT EXISTS noticia (
  id_noticia SERIAL PRIMARY KEY,
  titulo VARCHAR(200) NOT NULL,
  contenido TEXT,
  imagen VARCHAR(255),
  fecha_publicacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS plataforma (
  id_plataforma SERIAL PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  url_tienda VARCHAR(255),
  logo VARCHAR(255),
  descripcion TEXT,
  pais_origen VARCHAR(100),
  fecha_lanzamiento DATE
);

CREATE TABLE IF NOT EXISTS usuario (
  id_usuario SERIAL PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  correo VARCHAR(100) NOT NULL UNIQUE,
  contrasena VARCHAR(255) NOT NULL,
  foto_perfil VARCHAR(255),
  fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  rol VARCHAR(30) NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  is_verified BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE IF NOT EXISTS juego (
  id_juego SERIAL PRIMARY KEY,
  nombre VARCHAR(150) NOT NULL,
  descripcion TEXT,
  fecha_lanzamiento DATE,
  imagen VARCHAR(255),
  portada VARCHAR(255),
  trailer VARCHAR(255),
  edad_minima INTEGER,
  idiomas_disponibles TEXT,
  requisitos_minimos TEXT,
  requisitos_recomendados TEXT,
  modo_juego VARCHAR(100),
  estado VARCHAR(50) DEFAULT 'Disponible',
  id_categoria INTEGER REFERENCES categoria(id_categoria),
  id_genero INTEGER REFERENCES genero(id_genero),
  id_desarrollador INTEGER REFERENCES desarrollador(id_desarrollador),
  id_noticia INTEGER REFERENCES noticia(id_noticia)
);

CREATE TABLE IF NOT EXISTS descuento (
  id_descuento SERIAL PRIMARY KEY,
  id_juego INTEGER NOT NULL REFERENCES juego(id_juego),
  id_plataforma INTEGER NOT NULL REFERENCES plataforma(id_plataforma),
  precio_original DECIMAL(10,2) NOT NULL,
  precio_descuento DECIMAL(10,2) NOT NULL,
  porcentaje_descuento DECIMAL(5,2),
  ahorro DECIMAL(10,2),
  fecha_inicio TIMESTAMP,
  fecha_fin TIMESTAMP,
  estado VARCHAR(50) DEFAULT 'Activo',
  url_juego VARCHAR(500)
);

CREATE TABLE IF NOT EXISTS alerta (
  id_alerta SERIAL PRIMARY KEY,
  id_usuario INTEGER NOT NULL REFERENCES usuario(id_usuario),
  id_juego INTEGER NOT NULL REFERENCES juego(id_juego),
  precio_objetivo DECIMAL(10,2),
  activa BOOLEAN DEFAULT TRUE,
  fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS crossplay (
  id_crossplay SERIAL PRIMARY KEY,
  id_usuario INTEGER NOT NULL REFERENCES usuario(id_usuario),
  steam VARCHAR(50) DEFAULT 'NO',
  epic_games VARCHAR(50) DEFAULT 'NO',
  riot_games VARCHAR(50) DEFAULT 'NO',
  xbox_store VARCHAR(50) DEFAULT 'NO',
  playstation_store VARCHAR(50) DEFAULT 'NO'
);

CREATE TABLE IF NOT EXISTS historial_precios (
  id_historial SERIAL PRIMARY KEY,
  id_juego INTEGER NOT NULL REFERENCES juego(id_juego),
  id_plataforma INTEGER NOT NULL REFERENCES plataforma(id_plataforma),
  precio DECIMAL(10,2) NOT NULL,
  fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS resena (
  id_resena SERIAL PRIMARY KEY,
  id_usuario INTEGER NOT NULL REFERENCES usuario(id_usuario),
  id_juego INTEGER NOT NULL REFERENCES juego(id_juego),
  titulo VARCHAR(150),
  comentario TEXT,
  calificacion INTEGER,
  fecha_publicacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS calificacion_tienda (
  id_calificacion SERIAL PRIMARY KEY,
  id_juego INTEGER NOT NULL REFERENCES juego(id_juego) ON DELETE CASCADE,
  id_plataforma INTEGER NOT NULL REFERENCES plataforma(id_plataforma) ON DELETE CASCADE,
  puntuacion NUMERIC(2,1) CHECK (puntuacion BETWEEN 0 AND 5),
  total_votos INTEGER NOT NULL DEFAULT 0,
  votos_positivos INTEGER,
  votos_negativos INTEGER,
  UNIQUE (id_juego, id_plataforma)
);

CREATE TABLE IF NOT EXISTS venta (
  id_venta SERIAL PRIMARY KEY,
  id_juego INTEGER NOT NULL REFERENCES juego(id_juego),
  copias_vendidas INTEGER DEFAULT 0,
  ingresos DECIMAL(12,2) DEFAULT 0,
  ultima_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS wishlist (
  id_wishlist SERIAL PRIMARY KEY,
  id_usuario INTEGER NOT NULL REFERENCES usuario(id_usuario),
  id_juego INTEGER NOT NULL REFERENCES juego(id_juego),
  fecha_agregado TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- DATOS

INSERT INTO categoria (id_categoria, nombre, descripcion, fecha_creacion) VALUES
(1, 'Accion y Aventura', 'Juegos con exploracion y combate', '2026-06-16 07:57:50'),
(2, 'Multijugador', 'Juegos online con varios jugadores', '2026-06-16 07:57:50'),
(3, 'Mundo Abierto', 'Exploracion libre', '2026-06-16 07:57:50'),
(4, 'Supervivencia', 'Recursos y supervivencia', '2026-06-16 07:57:50'),
(5, 'Terror', 'Experiencias de miedo', '2026-06-16 07:57:50'),
(6, 'Carreras', 'Competencias de velocidad', '2026-06-16 07:57:50'),
(7, 'Estrategia', 'Planificacion y tacticas', '2026-06-16 07:57:50'),
(8, 'Deportes', 'Simulacion deportiva', '2026-06-16 07:57:50');

INSERT INTO genero (id_genero, nombre, descripcion, fecha_creacion) VALUES
(1, 'Shooter', 'Disparos en primera o tercera persona', '2026-06-16 07:58:08'),
(2, 'RPG', 'Juego de rol', '2026-06-16 07:58:08'),
(3, 'Battle Royale', 'Supervivencia competitiva', '2026-06-16 07:58:08'),
(4, 'Sandbox', 'Libertad de construccion', '2026-06-16 07:58:08'),
(5, 'MOBA', 'Arena de batalla multijugador', '2026-06-16 07:58:08'),
(6, 'Simulacion', 'Simulacion realista', '2026-06-16 07:58:08'),
(7, 'Aventura', 'Exploracion y narrativa', '2026-06-16 07:58:08'),
(8, 'Plataformas', 'Saltos y desafios', '2026-06-16 07:58:08');

INSERT INTO desarrollador (id_desarrollador, nombre, pais, ciudad, fundacion, sitio_web, logo, descripcion) VALUES
(1, 'Rockstar Games', 'Estados Unidos', 'New York', '1998-12-01', 'https://www.rockstargames.com', 'rockstar.png', 'Creadores de GTA'),
(2, 'Mojang', 'Suecia', 'Estocolmo', '2009-05-01', 'https://www.minecraft.net', 'mojang.png', 'Creadores de Minecraft'),
(3, 'Valve', 'Estados Unidos', 'Bellevue', '1996-08-24', 'https://store.steampowered.com', 'valve.png', 'Propietarios de Steam'),
(4, 'Epic Games', 'Estados Unidos', 'Cary', '1991-01-01', 'https://www.epicgames.com', 'epic.png', 'Creadores de Fortnite'),
(5, 'Riot Games', 'Estados Unidos', 'Los Angeles', '2006-01-01', 'https://www.riotgames.com', 'riot.png', 'League of Legends'),
(6, 'Ubisoft', 'Francia', 'Montreuil', '1986-03-01', 'https://www.ubisoft.com', 'ubisoft.png', 'Assassins Creed'),
(7, 'EA Sports', 'Estados Unidos', 'California', '1982-05-28', 'https://www.ea.com', 'ea.png', 'FC 25'),
(8, 'Playground Games', 'Reino Unido', 'Leamington Spa', '2010-01-01', 'https://www.playground-games.com', 'playground.png', 'Forza Horizon'),
(9, 'Santa Monica Studio', 'Estados Unidos', NULL, NULL, NULL, 'santa_monica_studio.png', 'Estudio desarrollador'),
(10, 'Team Cherry', 'Australia', NULL, NULL, NULL, 'team_cherry.png', 'Estudio desarrollador'),
(11, 'Capcom', 'Japon', NULL, NULL, NULL, 'capcom.png', 'Estudio desarrollador'),
(12, 'Rocksteady Studios', 'Reino Unido', NULL, NULL, NULL, 'rocksteady_studios.png', 'Estudio desarrollador'),
(13, 'FromSoftware', 'Japon', NULL, NULL, NULL, 'fromsoftware.png', 'Estudio desarrollador'),
(14, 'Guerrilla Games', 'Paises Bajos', NULL, NULL, NULL, 'guerrilla_games.png', 'Estudio desarrollador'),
(15, 'Crystal Dynamics', 'Estados Unidos', NULL, NULL, NULL, 'crystal_dynamics.png', 'Estudio desarrollador'),
(16, 'Sucker Punch Productions', 'Estados Unidos', NULL, NULL, NULL, 'sucker_punch_productions.png', 'Estudio desarrollador'),
(17, 'Innersloth', 'Estados Unidos', NULL, NULL, NULL, 'innersloth.png', 'Estudio desarrollador'),
(18, 'Arrowhead Game Studios', 'Suecia', NULL, NULL, NULL, 'arrowhead_game_studios.png', 'Estudio desarrollador'),
(19, 'Turtle Rock Studios', 'Estados Unidos', NULL, NULL, NULL, 'turtle_rock_studios.png', 'Estudio desarrollador'),
(20, 'Ghost Ship Games', 'Dinamarca', NULL, NULL, NULL, 'ghost_ship_games.png', 'Estudio desarrollador'),
(21, 'Hazelight Studios', 'Suecia', NULL, NULL, NULL, 'hazelight_studios.png', 'Estudio desarrollador'),
(22, 'Ghost Town Games', 'Reino Unido', NULL, NULL, NULL, 'ghost_town_games.png', 'Estudio desarrollador'),
(23, 'CD Projekt RED', 'Polonia', NULL, NULL, NULL, 'cd_projekt_red.png', 'Estudio desarrollador'),
(24, 'Bethesda Game Studios', 'Estados Unidos', NULL, NULL, NULL, 'bethesda_game_studios.png', 'Estudio desarrollador'),
(25, 'Facepunch Studios', 'Reino Unido', NULL, NULL, NULL, 'facepunch_studios.png', 'Estudio desarrollador'),
(26, 'Endnight Games', 'Canada', NULL, NULL, NULL, 'endnight_games.png', 'Estudio desarrollador'),
(27, 'Studio Wildcard', 'Estados Unidos', NULL, NULL, NULL, 'studio_wildcard.png', 'Estudio desarrollador'),
(28, 'Unknown Worlds Entertainment', 'Estados Unidos', NULL, NULL, NULL, 'unknown_worlds_entertainment.png', 'Estudio desarrollador'),
(29, 'Iron Gate Studio', 'Suecia', NULL, NULL, NULL, 'iron_gate_studio.png', 'Estudio desarrollador'),
(30, 'Klei Entertainment', 'Canada', NULL, NULL, NULL, 'klei_entertainment.png', 'Estudio desarrollador'),
(31, 'Bloober Team', 'Polonia', NULL, NULL, NULL, 'bloober_team.png', 'Estudio desarrollador'),
(32, 'Motive Studio', 'Canada', NULL, NULL, NULL, 'motive_studio.png', 'Estudio desarrollador'),
(33, 'Red Barrels', 'Canada', NULL, NULL, NULL, 'red_barrels.png', 'Estudio desarrollador'),
(34, 'Creative Assembly', 'Reino Unido', NULL, NULL, NULL, 'creative_assembly.png', 'Estudio desarrollador'),
(35, 'Scott Cawthon', 'Estados Unidos', NULL, NULL, NULL, 'scott_cawthon.png', 'Estudio desarrollador'),
(36, 'Kinetic Games', 'Reino Unido', NULL, NULL, NULL, 'kinetic_games.png', 'Estudio desarrollador'),
(37, 'Frictional Games', 'Suecia', NULL, NULL, NULL, 'frictional_games.png', 'Estudio desarrollador'),
(38, 'Ghost Games', 'Suecia', NULL, NULL, NULL, 'ghost_games.png', 'Estudio desarrollador'),
(39, 'Kunos Simulazioni', 'Italia', NULL, NULL, NULL, 'kunos_simulazioni.png', 'Estudio desarrollador'),
(40, 'Codemasters', 'Reino Unido', NULL, NULL, NULL, 'codemasters.png', 'Estudio desarrollador'),
(41, 'Criterion Games', 'Reino Unido', NULL, NULL, NULL, 'criterion_games.png', 'Estudio desarrollador'),
(42, 'Bugbear Entertainment', 'Finlandia', NULL, NULL, NULL, 'bugbear_entertainment.png', 'Estudio desarrollador'),
(43, 'Firaxis Games', 'Estados Unidos', NULL, NULL, NULL, 'firaxis_games.png', 'Estudio desarrollador'),
(44, 'Relic Entertainment', 'Canada', NULL, NULL, NULL, 'relic_entertainment.png', 'Estudio desarrollador'),
(45, 'Paradox Development Studio', 'Suecia', NULL, NULL, NULL, 'paradox_development_studio.png', 'Estudio desarrollador'),
(46, 'Colossal Order', 'Finlandia', NULL, NULL, NULL, 'colossal_order.png', 'Estudio desarrollador'),
(47, '11 bit studios', 'Polonia', NULL, NULL, NULL, '11_bit_studios.png', 'Estudio desarrollador'),
(48, 'Visual Concepts', 'Estados Unidos', NULL, NULL, NULL, 'visual_concepts.png', 'Estudio desarrollador'),
(49, 'Sports Interactive', 'Reino Unido', NULL, NULL, NULL, 'sports_interactive.png', 'Estudio desarrollador'),
(50, 'Hangar 13', 'Estados Unidos', NULL, NULL, NULL, 'hangar_13.png', 'Estudio desarrollador'),
(51, 'HB Studios', 'Canada', NULL, NULL, NULL, 'hb_studios.png', 'Estudio desarrollador'),
(52, 'Vicarious Visions', 'Estados Unidos', NULL, NULL, NULL, 'vicarious_visions.png', 'Estudio desarrollador');

INSERT INTO noticia (id_noticia, titulo, contenido, imagen, fecha_publicacion) VALUES
(1, 'GTA VI rompe records', 'Nuevo trailer supera millones de vistas', 'gta6.jpg', '2026-06-16 07:58:22'),
(2, 'Steam Summer Sale', 'Grandes descuentos disponibles', 'steam.jpg', '2026-06-16 07:58:22'),
(3, 'Epic regala juegos', 'Nuevos titulos gratuitos', 'epic.jpg', '2026-06-16 07:58:22'),
(4, 'Minecraft recibe actualizacion', 'Nuevos biomas y criaturas', 'minecraft.jpg', '2026-06-16 07:58:22'),
(5, 'Warzone nueva temporada', 'Nuevo mapa disponible', 'warzone.jpg', '2026-06-16 07:58:22'),
(6, 'FC 26 anunciado', 'EA Sports presenta novedades', 'fc26.jpg', '2026-06-16 07:58:22'),
(7, 'Forza Horizon evento', 'Carreras especiales del mes', 'forza.jpg', '2026-06-16 07:58:22'),
(8, 'League of Legends Worlds', 'Comienza el mundial', 'lol.jpg', '2026-06-16 07:58:22');

INSERT INTO plataforma (id_plataforma, nombre, url_tienda, logo, descripcion, pais_origen, fecha_lanzamiento) VALUES
(1, 'Steam', 'https://store.steampowered.com', 'steam.png', 'Tienda de Valve', 'Estados Unidos', '2003-09-12'),
(2, 'Epic Games', 'https://www.epicgames.com', 'epic.png', 'Tienda de Epic', 'Estados Unidos', '2018-12-06'),
(3, 'Prime Gaming', 'https://gaming.amazon.com', 'prime.png', 'Beneficios Amazon', 'Estados Unidos', '2020-08-10'),
(4, 'GOG', 'https://www.gog.com', 'gog.png', 'Sin DRM', 'Polonia', '2008-09-26'),
(5, 'Battle.net', 'https://battle.net', 'battle.png', 'Blizzard', 'Estados Unidos', '1996-12-31'),
(6, 'Ubisoft Connect', 'https://ubisoftconnect.com', 'ubi.png', 'Ubisoft', 'Francia', '2009-01-01'),
(7, 'EA App', 'https://ea.com', 'eaapp.png', 'Electronic Arts', 'Estados Unidos', '2011-06-03'),
(8, 'Microsoft Store', 'https://www.microsoft.com/store', 'microsoft.png', 'Tienda Microsoft', 'Estados Unidos', '2012-10-26');

INSERT INTO usuario (id_usuario, nombre, correo, contrasena, foto_perfil, fecha_registro, rol) VALUES
(1, 'Juan Perez', 'juan@gmail.com', '$2b$12$sWjTF1.YcrFwm9tuGESFoOPKf.4WpBI8iiwQoGTIFoxnd17rlLvw.', 'juan.jpg', '2026-06-16 07:58:52', 'admin'),
(2, 'Maria Lopez', 'maria@gmail.com', '$2b$12$sWjTF1.YcrFwm9tuGESFoOPKf.4WpBI8iiwQoGTIFoxnd17rlLvw.', 'maria.jpg', '2026-06-16 07:58:52', 'user'),
(3, 'Carlos Ruiz', 'carlos@gmail.com', '$2b$12$sWjTF1.YcrFwm9tuGESFoOPKf.4WpBI8iiwQoGTIFoxnd17rlLvw.', 'carlos.jpg', '2026-06-16 07:58:52', 'user'),
(4, 'Anas Torres', 'ana@gmail.com', '$2b$12$S/gS3eqMHTtsEfUjFlCLdOi9AemUUdUoOGno5uKxJZCclsUd/ZOki', 'ana.jpg', '2026-06-16 07:58:52', 'user'),
(5, 'Luis Gomez', 'luis@gmail.com', '$2b$12$sWjTF1.YcrFwm9tuGESFoOPKf.4WpBI8iiwQoGTIFoxnd17rlLvw.', 'luis.jpg', '2026-06-16 07:58:52', 'user'),
(6, 'Sofia Diaz', 'sofia@gmail.com', '$2b$12$sWjTF1.YcrFwm9tuGESFoOPKf.4WpBI8iiwQoGTIFoxnd17rlLvw.', 'sofia.jpg', '2026-06-16 07:58:52', 'user'),
(7, 'Pedro Silva', 'pedro@gmail.com', '$2b$12$sWjTF1.YcrFwm9tuGESFoOPKf.4WpBI8iiwQoGTIFoxnd17rlLvw.', 'pedro.jpg', '2026-06-16 07:58:52', 'user'),
(8, 'Laura Castro', 'laura@gmail.com', '$2b$12$sWjTF1.YcrFwm9tuGESFoOPKf.4WpBI8iiwQoGTIFoxnd17rlLvw.', 'laura.jpg', '2026-06-16 07:58:52', 'user'),
(9, 'Sebastian Aguilar', 'juanysaurio@gmail.com', '$2b$12$1wjDp4C49tK/8/PeAo9Z3.I6xxsPylOw/3SWkrBishvSlKSwIuXrC', NULL, '2026-06-16 11:42:25', 'user'),
(10, 'earatstyrh', 'sadsad@asdasda', '$2b$12$S/gS3eqMHTtsEfUjFlCLdOi9AemUUdUoOGno5uKxJZCclsUd/ZOki', NULL, '2026-06-16 11:42:42', 'user'),
(11, 'oscar', 'puto@gmail.com', '$2b$12$GSEo01M.7nRPr8dgIlz7Qu.BM.j43QVr6GkCwT6cAM5nY5CyopnfC', NULL, '2026-06-16 12:20:36', 'user'),
(12, 'casallas', 'puto2@gmail.com', '$2b$12$n19Hu/Yg1tIke7V0U6uNNewJswJJNlp9DeHxLInUE1kVqk.rNdkuq', NULL, '2026-06-16 12:23:16', 'user'),
(13, 'hyjhjhfljkf kgfikl gkl', 'hgfkhgf@xn--hlhylh-0wa', '$2b$12$BMafYKyGVuuXAHuJinf2AeHcO1cBaakC6vknleKhMn4xWS.PlPFm6', NULL, '2026-07-27 20:17:39', 'user'),
(14, 'sebs', 'juanysaurio2@gmail.com', '$2b$12$BMafYKyGVuuXAHuJinf2AeHcO1cBaakC6vknleKhMn4xWS.PlPFm6', NULL, '2026-09-07 01:22:33', 'user');

INSERT INTO juego (id_juego, nombre, descripcion, fecha_lanzamiento, imagen, portada, trailer, edad_minima, idiomas_disponibles, requisitos_minimos, requisitos_recomendados, modo_juego, estado, id_categoria, id_genero, id_desarrollador, id_noticia) VALUES
(1, 'GTA V', 'Mundo abierto criminal', '2026-09-01', 'gta5.jpg', 'gta5_portada.jpg', 'gta5.mp4', 19, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 3, 2, 1, 1),
(2, 'F1 25', 'Carreras y simulacion', '2011-11-18', 'minecraft.jpg', 'minecraft_portada.jpg', 'minecraft.mp4', 7, 'ES,EN', '4GB RAM', '8GB RAM', 'Online', 'Disponible', 2, 6, 7, 3),
(3, 'Spiderman 2', 'accion y aventura', '2023-09-27', 'spider2.jpg', 'spider2_portada.jpg', 'spider2.mp4', 16, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 2, 1, 3, 2),
(4, 'resident evil requiem', 'Suspenso', '2017-07-21', 'requiem.jpg', 'requiem_portada.jpg', 'requiem.mp4', 12, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 1, 7, 6, 3),
(5, 'Dying Light The Beast', 'mundo abierto ', '2009-10-27', 'lol.jpg', 'lol_portada.jpg', 'lol.mp4', 12, 'ES,EN', '4GB RAM', '16GB RAM', 'Online', 'Disponible', 3, 7, 6, 2),
(6, 'Assassins Creed Mirage', 'Aventura historica', '2023-10-05', 'acm.jpg', 'acm_portada.jpg', 'acm.mp4', 18, 'ES,EN', '8GB RAM', '16GB RAM', 'Historia', 'Disponible', 1, 7, 6, 2),
(7, 'EA FC 26', 'Futbol', '2024-09-20', 'fc25.jpg', 'fc25_portada.jpg', 'fc25.mp4', 3, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 8, 6, 7, 6),
(8, 'Forza Horizon 6', 'Carreras mundo abierto', '2021-11-09', 'forza.jpg', 'forza_portada.jpg', 'forza.mp4', 3, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 6, 6, 8, 7),
(9, 'God of War', 'Kratos y Atreus viajan por los reinos nordicos', '2018-04-20', 'god_of_war.jpg', 'god_of_war_portada.jpg', 'god_of_war.mp4', 18, 'ES,EN', '8GB RAM', '16GB RAM', 'Historia', 'Disponible', 1, 7, 9, NULL),
(10, 'Hollow Knight', 'Aventura de plataformas en un reino subterraneo de insectos', '2017-02-24', 'hollow_knight.jpg', 'hollow_knight_portada.jpg', 'hollow_knight.mp4', 7, 'ES,EN', '4GB RAM', '8GB RAM', 'Historia', 'Disponible', 1, 8, 10, NULL),
(11, 'Devil May Cry 5', 'Combate estilizado contra demonios', '2019-03-08', 'devil_may_cry_5.jpg', 'devil_may_cry_5_portada.jpg', 'devil_may_cry_5.mp4', 18, 'ES,EN', '8GB RAM', '16GB RAM', 'Historia', 'Disponible', 1, 7, 11, NULL),
(12, 'Batman Arkham Knight', 'Batman defiende Gotham en la ultima aventura Arkham', '2015-06-23', 'batman_arkham_knight.jpg', 'batman_arkham_knight_portada.jpg', 'batman_arkham_knight.mp4', 16, 'ES,EN', '8GB RAM', '16GB RAM', 'Historia', 'Disponible', 1, 7, 12, NULL),
(13, 'Sekiro Shadows Die Twice', 'Accion de samurais en el Japon feudal', '2019-03-22', 'sekiro_shadows_die_twice.jpg', 'sekiro_shadows_die_twice_portada.jpg', 'sekiro_shadows_die_twice.mp4', 18, 'ES,EN', '8GB RAM', '16GB RAM', 'Historia', 'Disponible', 1, 7, 13, NULL),
(14, 'Horizon Zero Dawn', 'Aloy caza maquinas en un mundo postapocaliptico', '2017-02-28', 'horizon_zero_dawn.jpg', 'horizon_zero_dawn_portada.jpg', 'horizon_zero_dawn.mp4', 16, 'ES,EN', '8GB RAM', '16GB RAM', 'Historia', 'Disponible', 1, 2, 14, NULL),
(15, 'Tomb Raider', 'El origen de Lara Croft como superviviente', '2013-03-05', 'tomb_raider.jpg', 'tomb_raider_portada.jpg', 'tomb_raider.mp4', 18, 'ES,EN', '4GB RAM', '8GB RAM', 'Historia', 'Disponible', 1, 7, 15, NULL),
(16, 'Ghost of Tsushima', 'Un samurai defiende su isla de la invasion mongola', '2020-07-17', 'ghost_of_tsushima.jpg', 'ghost_of_tsushima_portada.jpg', 'ghost_of_tsushima.mp4', 18, 'ES,EN', '16GB RAM', '16GB RAM', 'Historia', 'Disponible', 1, 7, 16, NULL),
(17, 'Left 4 Dead 2', 'Cooperativo contra hordas de infectados', '2009-11-17', 'left_4_dead_2.jpg', 'left_4_dead_2_portada.jpg', 'left_4_dead_2.mp4', 18, 'ES,EN', '2GB RAM', '4GB RAM', 'Cooperativo', 'Disponible', 2, 1, 3, NULL),
(18, 'Among Us', 'Deduccion social entre tripulantes e impostores', '2018-06-15', 'among_us.jpg', 'among_us_portada.jpg', 'among_us.mp4', 7, 'ES,EN', '2GB RAM', '4GB RAM', 'Online', 'Disponible', 2, 7, 17, NULL),
(19, 'Rainbow Six Siege', 'Shooter tactico por equipos con destruccion de escenarios', '2015-12-01', 'rainbow_six_siege.jpg', 'rainbow_six_siege_portada.jpg', 'rainbow_six_siege.mp4', 18, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 2, 1, 6, NULL),
(20, 'Helldivers 2', 'Shooter cooperativo para defender la galaxia', '2024-02-08', 'helldivers_2.jpg', 'helldivers_2_portada.jpg', 'helldivers_2.mp4', 16, 'ES,EN', '8GB RAM', '16GB RAM', 'Cooperativo', 'Disponible', 2, 1, 18, NULL),
(21, 'Back 4 Blood', 'Cooperativo de zombis con mazos de cartas', '2021-10-12', 'back_4_blood.jpg', 'back_4_blood_portada.jpg', 'back_4_blood.mp4', 18, 'ES,EN', '8GB RAM', '16GB RAM', 'Cooperativo', 'Disponible', 2, 1, 19, NULL),
(22, 'Deep Rock Galactic', 'Mineria espacial cooperativa con enanos', '2020-05-13', 'deep_rock_galactic.jpg', 'deep_rock_galactic_portada.jpg', 'deep_rock_galactic.mp4', 12, 'ES,EN', '8GB RAM', '16GB RAM', 'Cooperativo', 'Disponible', 2, 1, 20, NULL),
(23, 'It Takes Two', 'Aventura cooperativa para dos jugadores', '2021-03-26', 'it_takes_two.jpg', 'it_takes_two_portada.jpg', 'it_takes_two.mp4', 12, 'ES,EN', '8GB RAM', '16GB RAM', 'Cooperativo', 'Disponible', 2, 8, 21, NULL),
(24, 'Overcooked 2', 'Caos en la cocina para jugar en equipo', '2018-08-07', 'overcooked_2.jpg', 'overcooked_2_portada.jpg', 'overcooked_2.mp4', 3, 'ES,EN', '4GB RAM', '8GB RAM', 'Cooperativo', 'Disponible', 2, 6, 22, NULL),
(25, 'Red Dead Redemption 2', 'Oeste americano en mundo abierto', '2018-10-26', 'red_dead_redemption_2.jpg', 'red_dead_redemption_2_portada.jpg', 'red_dead_redemption_2.mp4', 18, 'ES,EN', '8GB RAM', '16GB RAM', 'Historia', 'Disponible', 3, 7, 1, NULL),
(26, 'The Witcher 3 Wild Hunt', 'Geralt busca a Ciri en un enorme mundo de fantasia', '2015-05-19', 'the_witcher_3_wild_hunt.jpg', 'the_witcher_3_wild_hunt_portada.jpg', 'the_witcher_3_wild_hunt.mp4', 18, 'ES,EN', '6GB RAM', '8GB RAM', 'Historia', 'Disponible', 3, 2, 23, NULL),
(27, 'Cyberpunk 2077', 'RPG futurista en Night City', '2020-12-10', 'cyberpunk_2077.jpg', 'cyberpunk_2077_portada.jpg', 'cyberpunk_2077.mp4', 18, 'ES,EN', '12GB RAM', '16GB RAM', 'Historia', 'Disponible', 3, 2, 23, NULL),
(28, 'Elden Ring', 'Exploracion y combate en las Tierras Intermedias', '2022-02-25', 'elden_ring.jpg', 'elden_ring_portada.jpg', 'elden_ring.mp4', 18, 'ES,EN', '12GB RAM', '16GB RAM', 'Historia', 'Disponible', 3, 2, 13, NULL),
(29, 'The Elder Scrolls V Skyrim', 'RPG de mundo abierto en tierras nordicas', '2011-11-11', 'the_elder_scrolls_v_skyrim.jpg', 'the_elder_scrolls_v_skyrim_portada.jpg', 'the_elder_scrolls_v_skyrim.mp4', 18, 'ES,EN', '4GB RAM', '8GB RAM', 'Historia', 'Disponible', 3, 2, 24, NULL),
(30, 'Far Cry 6', 'Revolucion en la isla caribena de Yara', '2021-10-07', 'far_cry_6.jpg', 'far_cry_6_portada.jpg', 'far_cry_6.mp4', 18, 'ES,EN', '8GB RAM', '16GB RAM', 'Historia', 'Disponible', 3, 1, 6, NULL),
(31, 'Fallout 4', 'Supervivencia postapocaliptica en Boston', '2015-11-10', 'fallout_4.jpg', 'fallout_4_portada.jpg', 'fallout_4.mp4', 18, 'ES,EN', '8GB RAM', '8GB RAM', 'Historia', 'Disponible', 3, 2, 24, NULL),
(32, 'Starfield', 'Exploracion espacial de Bethesda', '2023-09-06', 'starfield.jpg', 'starfield_portada.jpg', 'starfield.mp4', 18, 'ES,EN', '16GB RAM', '16GB RAM', 'Historia', 'Disponible', 3, 2, 24, NULL),
(33, 'Minecraft', 'Construye y sobrevive en mundos infinitos', '2011-11-18', 'minecraft.jpg', 'minecraft_portada.jpg', 'minecraft.mp4', 7, 'ES,EN', '4GB RAM', '8GB RAM', 'Online', 'Disponible', 4, 4, 2, NULL),
(34, 'Rust', 'Supervivencia multijugador sin piedad', '2018-02-08', 'rust.jpg', 'rust_portada.jpg', 'rust.mp4', 18, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 4, 4, 25, NULL),
(35, 'The Forest', 'Sobrevive en una isla habitada por canibales', '2018-04-30', 'the_forest.jpg', 'the_forest_portada.jpg', 'the_forest.mp4', 18, 'ES,EN', '4GB RAM', '8GB RAM', 'Cooperativo', 'Disponible', 4, 7, 26, NULL),
(36, 'Sons of the Forest', 'Secuela de supervivencia y terror en isla remota', '2024-02-23', 'sons_of_the_forest.jpg', 'sons_of_the_forest_portada.jpg', 'sons_of_the_forest.mp4', 18, 'ES,EN', '8GB RAM', '16GB RAM', 'Cooperativo', 'Disponible', 4, 7, 26, NULL),
(37, 'ARK Survival Evolved', 'Sobrevive y domestica dinosaurios', '2017-08-29', 'ark_survival_evolved.jpg', 'ark_survival_evolved_portada.jpg', 'ark_survival_evolved.mp4', 16, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 4, 4, 27, NULL),
(38, 'Subnautica', 'Supervivencia en un oceano alienigena', '2018-01-23', 'subnautica.jpg', 'subnautica_portada.jpg', 'subnautica.mp4', 10, 'ES,EN', '4GB RAM', '8GB RAM', 'Historia', 'Disponible', 4, 7, 28, NULL),
(39, 'Valheim', 'Supervivencia vikinga cooperativa', '2021-02-02', 'valheim.jpg', 'valheim_portada.jpg', 'valheim.mp4', 12, 'ES,EN', '8GB RAM', '16GB RAM', 'Cooperativo', 'Disponible', 4, 4, 29, NULL),
(40, 'Dont Starve Together', 'Supervivencia cooperativa en un mundo extrano', '2016-04-21', 'dont_starve_together.jpg', 'dont_starve_together_portada.jpg', 'dont_starve_together.mp4', 12, 'ES,EN', '2GB RAM', '4GB RAM', 'Cooperativo', 'Disponible', 4, 7, 30, NULL),
(41, 'Resident Evil 4 Remake', 'Leon rescata a la hija del presidente en Europa', '2023-03-24', 'resident_evil_4_remake.jpg', 'resident_evil_4_remake_portada.jpg', 'resident_evil_4_remake.mp4', 18, 'ES,EN', '8GB RAM', '16GB RAM', 'Historia', 'Disponible', 5, 7, 11, NULL),
(42, 'Silent Hill 2', 'Remake del clasico de terror psicologico', '2024-10-08', 'silent_hill_2.jpg', 'silent_hill_2_portada.jpg', 'silent_hill_2.mp4', 18, 'ES,EN', '16GB RAM', '16GB RAM', 'Historia', 'Disponible', 5, 7, 31, NULL),
(43, 'Dead Space', 'Terror de ciencia ficcion a bordo del USG Ishimura', '2023-01-27', 'dead_space.jpg', 'dead_space_portada.jpg', 'dead_space.mp4', 18, 'ES,EN', '16GB RAM', '16GB RAM', 'Historia', 'Disponible', 5, 7, 32, NULL),
(44, 'Outlast', 'Terror en primera persona dentro de un manicomio', '2013-09-04', 'outlast.jpg', 'outlast_portada.jpg', 'outlast.mp4', 18, 'ES,EN', '4GB RAM', '8GB RAM', 'Historia', 'Disponible', 5, 7, 33, NULL),
(45, 'Alien Isolation', 'Sobrevive al xenomorfo en una estacion espacial', '2014-10-07', 'alien_isolation.jpg', 'alien_isolation_portada.jpg', 'alien_isolation.mp4', 18, 'ES,EN', '4GB RAM', '8GB RAM', 'Historia', 'Disponible', 5, 7, 34, NULL),
(46, 'Phasmophobia', 'Caza fantasmas cooperativa en realidad virtual o pantalla', '2020-09-18', 'phasmophobia.jpg', 'phasmophobia_portada.jpg', 'phasmophobia.mp4', 16, 'ES,EN', '8GB RAM', '16GB RAM', 'Cooperativo', 'Disponible', 5, 7, 36, NULL),
(47, 'Amnesia The Bunker', 'Terror y supervivencia en un bunker de la Primera Guerra Mundial', '2023-06-06', 'amnesia_the_bunker.jpg', 'amnesia_the_bunker_portada.jpg', 'amnesia_the_bunker.mp4', 18, 'ES,EN', '8GB RAM', '16GB RAM', 'Historia', 'Disponible', 5, 7, 37, NULL),
(48, 'Five Nights at Freddys', 'Sobrevive la noche vigilando animatronicos', '2014-08-08', 'five_nights_at_freddys.jpg', 'five_nights_at_freddys_portada.jpg', 'five_nights_at_freddys.mp4', 12, 'ES,EN', '2GB RAM', '4GB RAM', 'Historia', 'Disponible', 5, 7, 35, NULL),
(49, 'Forza Horizon 5', 'Carreras en el mundo abierto de Mexico', '2021-11-09', 'forza_horizon_5.jpg', 'forza_horizon_5_portada.jpg', 'forza_horizon_5.mp4', 3, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 6, 6, 8, NULL),
(50, 'Need for Speed Heat', 'Carreras callejeras de dia y de noche', '2019-11-08', 'need_for_speed_heat.jpg', 'need_for_speed_heat_portada.jpg', 'need_for_speed_heat.mp4', 12, 'ES,EN', '8GB RAM', '8GB RAM', 'Online', 'Disponible', 6, 6, 38, NULL),
(51, 'Assetto Corsa', 'Simulador de conduccion realista', '2014-12-19', 'assetto_corsa.jpg', 'assetto_corsa_portada.jpg', 'assetto_corsa.mp4', 3, 'ES,EN', '4GB RAM', '8GB RAM', 'Online', 'Disponible', 6, 6, 39, NULL),
(52, 'DiRT Rally 2.0', 'Simulador de rally en tierra y nieve', '2019-02-26', 'dirt_rally_2_0.jpg', 'dirt_rally_2_0_portada.jpg', 'dirt_rally_2_0.mp4', 3, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 6, 6, 40, NULL),
(53, 'The Crew Motorfest', 'Festival del motor en las islas de Hawai', '2023-09-14', 'the_crew_motorfest.jpg', 'the_crew_motorfest_portada.jpg', 'the_crew_motorfest.mp4', 3, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 6, 6, 6, NULL),
(54, 'Burnout Paradise Remastered', 'Carreras arcade y choques espectaculares', '2018-03-16', 'burnout_paradise_remastered.jpg', 'burnout_paradise_remastered_portada.jpg', 'burnout_paradise_remastered.mp4', 12, 'ES,EN', '4GB RAM', '8GB RAM', 'Online', 'Disponible', 6, 6, 41, NULL),
(55, 'Wreckfest', 'Carreras de destruccion y derribos', '2018-06-14', 'wreckfest.jpg', 'wreckfest_portada.jpg', 'wreckfest.mp4', 12, 'ES,EN', '4GB RAM', '8GB RAM', 'Online', 'Disponible', 6, 6, 42, NULL),
(56, 'Need for Speed Unbound', 'Carreras callejeras con estilo de dibujos animados', '2022-12-02', 'need_for_speed_unbound.jpg', 'need_for_speed_unbound_portada.jpg', 'need_for_speed_unbound.mp4', 12, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 6, 6, 41, NULL),
(57, 'Civilization VI', 'Construye un imperio a traves de la historia', '2016-10-21', 'civilization_vi.jpg', 'civilization_vi_portada.jpg', 'civilization_vi.mp4', 12, 'ES,EN', '4GB RAM', '8GB RAM', 'Online', 'Disponible', 7, 6, 43, NULL),
(58, 'Age of Empires IV', 'Estrategia en tiempo real de la edad media', '2021-10-28', 'age_of_empires_iv.jpg', 'age_of_empires_iv_portada.jpg', 'age_of_empires_iv.mp4', 12, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 7, 6, 44, NULL),
(59, 'Total War Warhammer III', 'Batallas epicas en el universo Warhammer', '2022-02-17', 'total_war_warhammer_iii.jpg', 'total_war_warhammer_iii_portada.jpg', 'total_war_warhammer_iii.mp4', 16, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 7, 6, 34, NULL),
(60, 'XCOM 2', 'Estrategia por turnos contra una invasion alienigena', '2016-02-05', 'xcom_2.jpg', 'xcom_2_portada.jpg', 'xcom_2.mp4', 16, 'ES,EN', '4GB RAM', '8GB RAM', 'Online', 'Disponible', 7, 6, 43, NULL),
(61, 'Stellaris', 'Gran estrategia espacial', '2016-05-09', 'stellaris.jpg', 'stellaris_portada.jpg', 'stellaris.mp4', 12, 'ES,EN', '4GB RAM', '8GB RAM', 'Online', 'Disponible', 7, 6, 45, NULL),
(62, 'Cities Skylines', 'Construye y administra tu ciudad', '2015-03-10', 'cities_skylines.jpg', 'cities_skylines_portada.jpg', 'cities_skylines.mp4', 3, 'ES,EN', '4GB RAM', '8GB RAM', 'Historia', 'Disponible', 7, 6, 46, NULL),
(63, 'Frostpunk', 'Supervivencia y estrategia en un mundo helado', '2018-04-24', 'frostpunk.jpg', 'frostpunk_portada.jpg', 'frostpunk.mp4', 16, 'ES,EN', '8GB RAM', '8GB RAM', 'Historia', 'Disponible', 7, 6, 47, NULL),
(64, 'Crusader Kings III', 'Gran estrategia de dinastias medievales', '2020-09-01', 'crusader_kings_iii.jpg', 'crusader_kings_iii_portada.jpg', 'crusader_kings_iii.mp4', 16, 'ES,EN', '4GB RAM', '8GB RAM', 'Online', 'Disponible', 7, 6, 45, NULL),
(65, 'NBA 2K25', 'Simulacion de baloncesto de la NBA', '2024-09-06', 'nba_2k25.jpg', 'nba_2k25_portada.jpg', 'nba_2k25.mp4', 3, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 8, 6, 48, NULL),
(66, 'Football Manager 2024', 'Dirige un club de futbol desde el banquillo', '2023-11-06', 'football_manager_2024.jpg', 'football_manager_2024_portada.jpg', 'football_manager_2024.mp4', 3, 'ES,EN', '4GB RAM', '8GB RAM', 'Historia', 'Disponible', 8, 6, 49, NULL),
(67, 'EA Sports WRC', 'Simulacion del campeonato mundial de rally', '2023-11-03', 'ea_sports_wrc.jpg', 'ea_sports_wrc_portada.jpg', 'ea_sports_wrc.mp4', 3, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 8, 6, 40, NULL),
(68, 'Riders Republic', 'Deportes extremos en parques nacionales', '2021-10-28', 'riders_republic.jpg', 'riders_republic_portada.jpg', 'riders_republic.mp4', 12, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 8, 6, 6, NULL),
(69, 'Tony Hawk Pro Skater 1 + 2', 'Remake de los clasicos del skate', '2020-09-04', 'tony_hawk_pro_skater_1_2.jpg', 'tony_hawk_pro_skater_1_2_portada.jpg', 'tony_hawk_pro_skater_1_2.mp4', 12, 'ES,EN', '8GB RAM', '8GB RAM', 'Online', 'Disponible', 8, 8, 52, NULL),
(70, 'WWE 2K24', 'Simulacion de lucha libre profesional', '2024-03-08', 'wwe_2k24.jpg', 'wwe_2k24_portada.jpg', 'wwe_2k24.mp4', 16, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 8, 6, 48, NULL),
(71, 'PGA Tour 2K23', 'Simulacion de golf profesional', '2022-10-14', 'pga_tour_2k23.jpg', 'pga_tour_2k23_portada.jpg', 'pga_tour_2k23.mp4', 3, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 8, 6, 51, NULL),
(72, 'Top Spin 2K25', 'Regreso del tenis de simulacion', '2024-04-26', 'top_spin_2k25.jpg', 'top_spin_2k25_portada.jpg', 'top_spin_2k25.mp4', 3, 'ES,EN', '8GB RAM', '16GB RAM', 'Online', 'Disponible', 8, 6, 50, NULL);

INSERT INTO descuento (id_descuento, id_juego, id_plataforma, precio_original, precio_descuento, porcentaje_descuento, ahorro, fecha_inicio, fecha_fin, estado, url_juego) VALUES
(1, 1, 1, 100.00, 36.00, 64.00, 64.00, '2026-11-14 00:00:00', '2026-11-15 00:00:00', 'Activo', 'https://store.steampowered.com/app/3240220/'),
(2, 2, 1, 29.95, 15.22, 49.18, 14.73, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/3059520/'),
(3, 3, 1, 15.00, 10.00, 33.00, 5.00, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/2651280/'),
(4, 4, 2, 170000.00, 80000.00, 52.94, 90000.00, NULL, NULL, 'Activo', NULL),
(5, 5, 1, 10.00, 5.00, 50.00, 5.00, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/3008130/'),
(6, 6, 6, 50.00, 30.00, 40.00, 20.00, NULL, NULL, 'Activo', NULL),
(7, 7, 7, 70.00, 50.00, 29.00, 20.00, NULL, NULL, 'Activo', NULL),
(8, 8, 8, 60.00, 40.00, 33.33, 20.00, NULL, NULL, 'Inactivo', NULL),
(9, 9, 1, 49.99, 25.00, 50.00, 24.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/1593500/'),
(10, 10, 1, 14.99, 7.50, 50.00, 7.49, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/367520/'),
(11, 11, 1, 29.99, 9.00, 70.00, 20.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/601150/'),
(12, 12, 1, 19.99, 5.00, 75.00, 14.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/208650/'),
(13, 13, 1, 59.99, 35.99, 40.00, 24.00, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/814380/'),
(14, 14, 1, 49.99, 20.00, 60.00, 29.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/2561580/'),
(15, 15, 1, 19.99, 4.00, 80.00, 15.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/203160/'),
(16, 16, 1, 59.99, 44.99, 25.00, 15.00, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/2215430/'),
(17, 17, 1, 9.99, 2.00, 80.00, 7.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/550/'),
(18, 18, 1, 4.99, 2.99, 40.00, 2.00, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/945360/'),
(19, 19, 6, 19.99, 8.00, 60.00, 11.99, NULL, NULL, 'Activo', NULL),
(20, 20, 1, 39.99, 31.99, 20.00, 8.00, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/553850/'),
(21, 21, 1, 39.99, 12.00, 70.00, 27.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/924970/'),
(22, 22, 1, 29.99, 14.99, 50.00, 15.00, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/548430/'),
(23, 23, 7, 39.99, 20.00, 50.00, 19.99, NULL, NULL, 'Activo', NULL),
(24, 24, 1, 24.99, 10.00, 60.00, 14.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/728880/'),
(25, 25, 1, 59.99, 30.00, 50.00, 29.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/1174180/'),
(26, 26, 4, 39.99, 10.00, 75.00, 29.99, NULL, NULL, 'Activo', NULL),
(27, 27, 4, 59.99, 30.00, 50.00, 29.99, NULL, NULL, 'Activo', NULL),
(28, 28, 1, 59.99, 41.99, 30.00, 18.00, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/1245620/'),
(29, 29, 1, 39.99, 10.00, 75.00, 29.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/489830/'),
(30, 30, 6, 59.99, 18.00, 70.00, 41.99, NULL, NULL, 'Activo', NULL),
(31, 31, 1, 29.99, 9.00, 70.00, 20.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/377160/'),
(32, 32, 1, 69.99, 45.49, 35.00, 24.50, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/1716740/'),
(33, 33, 8, 29.99, 23.99, 20.00, 6.00, NULL, NULL, 'Activo', NULL),
(34, 34, 1, 39.99, 20.00, 50.00, 19.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/252490/'),
(35, 35, 1, 19.99, 9.99, 50.00, 10.00, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/242760/'),
(36, 36, 1, 29.99, 20.99, 30.00, 9.00, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/1326470/'),
(37, 37, 1, 49.99, 10.00, 80.00, 39.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/346110/'),
(38, 38, 1, 29.99, 12.00, 60.00, 17.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/264710/'),
(39, 39, 1, 19.99, 14.99, 25.00, 5.00, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/892970/'),
(40, 40, 1, 14.99, 4.50, 70.00, 10.49, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/322330/'),
(41, 41, 1, 59.99, 35.99, 40.00, 24.00, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/2050650/'),
(42, 42, 1, 69.99, 48.99, 30.00, 21.00, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/2124490/'),
(43, 43, 7, 59.99, 21.00, 65.00, 38.99, NULL, NULL, 'Activo', NULL),
(44, 44, 1, 19.99, 4.00, 80.00, 15.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/238320/'),
(45, 45, 1, 39.99, 10.00, 75.00, 29.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/214490/'),
(46, 46, 1, 13.99, 9.79, 30.00, 4.20, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/739630/'),
(47, 47, 1, 24.99, 12.49, 50.00, 12.50, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/1944430/'),
(48, 48, 1, 7.99, 3.20, 60.00, 4.79, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/319510/'),
(49, 49, 8, 59.99, 30.00, 50.00, 29.99, NULL, NULL, 'Activo', NULL),
(50, 50, 7, 39.99, 8.00, 80.00, 31.99, NULL, NULL, 'Activo', NULL),
(51, 51, 1, 19.99, 5.00, 75.00, 14.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/244210/'),
(52, 52, 1, 39.99, 6.00, 85.00, 33.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/690790/'),
(53, 53, 6, 69.99, 28.00, 60.00, 41.99, NULL, NULL, 'Activo', NULL),
(54, 54, 7, 24.99, 7.50, 70.00, 17.49, NULL, NULL, 'Activo', NULL),
(55, 55, 1, 29.99, 12.00, 60.00, 17.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/228380/'),
(56, 56, 7, 69.99, 17.50, 75.00, 52.49, NULL, NULL, 'Activo', NULL),
(57, 57, 1, 59.99, 9.00, 85.00, 50.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/289070/'),
(58, 58, 8, 39.99, 20.00, 50.00, 19.99, NULL, NULL, 'Activo', NULL),
(59, 59, 1, 59.99, 24.00, 60.00, 35.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/1142710/'),
(60, 60, 1, 59.99, 12.00, 80.00, 47.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/268500/'),
(61, 61, 1, 39.99, 10.00, 75.00, 29.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/281990/'),
(62, 62, 1, 29.99, 7.50, 75.00, 22.49, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/255710/'),
(63, 63, 1, 29.99, 7.50, 75.00, 22.49, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/323190/'),
(64, 64, 1, 49.99, 25.00, 50.00, 24.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/1158310/'),
(65, 65, 1, 69.99, 28.00, 60.00, 41.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/2878980/'),
(66, 66, 1, 59.99, 18.00, 70.00, 41.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/2252570/'),
(67, 67, 7, 69.99, 17.50, 75.00, 52.49, NULL, NULL, 'Activo', NULL),
(68, 68, 6, 59.99, 15.00, 75.00, 44.99, NULL, NULL, 'Activo', NULL),
(69, 69, 1, 39.99, 20.00, 50.00, 19.99, NULL, NULL, 'Activo', NULL),
(70, 70, 1, 59.99, 24.00, 60.00, 35.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/2315690/'),
(71, 71, 1, 59.99, 12.00, 80.00, 47.99, NULL, NULL, 'Activo', NULL),
(72, 72, 1, 59.99, 30.00, 50.00, 29.99, NULL, NULL, 'Activo', 'https://store.steampowered.com/app/1785650/');

INSERT INTO calificacion_tienda (id_calificacion, id_juego, id_plataforma, puntuacion, total_votos, votos_positivos, votos_negativos) VALUES
(1, 1, 1, NULL, 81716, 66190, 15526),
(2, 2, 1, NULL, 10887, 9472, 1415),
(3, 3, 1, NULL, 19385, 16090, 3295),
(4, 5, 1, NULL, 27459, 23889, 3570),
(5, 9, 1, NULL, 61325, 58872, 2453),
(6, 10, 1, NULL, 186481, 180887, 5594),
(7, 11, 1, NULL, 40995, 38945, 2050),
(8, 12, 1, NULL, 52308, 48123, 4185),
(9, 13, 1, NULL, 89228, 82982, 6246),
(10, 14, 1, NULL, 3601, 3097, 504),
(11, 15, 1, NULL, 54076, 50831, 3245),
(12, 16, 1, NULL, 39926, 37530, 2396),
(13, 17, 1, NULL, 235125, 228071, 7054),
(14, 18, 1, NULL, 383369, 352699, 30670),
(15, 20, 1, NULL, 646019, 503895, 142124),
(16, 21, 1, NULL, 25489, 18352, 7137),
(17, 22, 1, NULL, 171695, 166544, 5151),
(18, 24, 1, NULL, 14718, 13688, 1030),
(19, 25, 1, NULL, 320077, 294471, 25606),
(20, 28, 1, NULL, 437638, 411380, 26258),
(21, 29, 1, NULL, 133421, 125416, 8005),
(22, 31, 1, NULL, 184807, 149694, 35113),
(23, 32, 1, NULL, 86184, 49125, 37059),
(24, 34, 1, NULL, 534950, 460057, 74893),
(25, 35, 1, NULL, 178591, 169661, 8930),
(26, 36, 1, NULL, 119646, 105288, 14358),
(27, 37, 1, NULL, 256991, 205593, 51398),
(28, 38, 1, NULL, 190335, 182722, 7613),
(29, 39, 1, NULL, 268179, 252088, 16091),
(30, 40, 1, NULL, 82549, 78422, 4127),
(31, 41, 1, NULL, 74466, 71487, 2979),
(32, 42, 1, NULL, 24230, 22776, 1454),
(33, 44, 1, NULL, 30024, 28823, 1201),
(34, 45, 1, NULL, 27249, 25069, 2180),
(35, 46, 1, NULL, 360973, 339315, 21658),
(36, 47, 1, NULL, 6570, 6176, 394),
(37, 48, 1, NULL, 33850, 31480, 2370),
(38, 51, 1, NULL, 61236, 56949, 4287),
(39, 52, 1, NULL, 19019, 16927, 2092),
(40, 55, 1, NULL, 19003, 16533, 2470),
(41, 57, 1, NULL, 108163, 91939, 16224),
(42, 59, 1, NULL, 58168, 41881, 16287),
(43, 60, 1, NULL, 45496, 38672, 6824),
(44, 61, 1, NULL, 76962, 66187, 10775),
(45, 62, 1, NULL, 100982, 92903, 8079),
(46, 63, 1, NULL, 39376, 36226, 3150),
(47, 64, 1, NULL, 50557, 45501, 5056),
(48, 65, 1, NULL, 16775, 10400, 6375),
(49, 66, 1, NULL, 11695, 10759, 936),
(50, 70, 1, NULL, 3988, 2911, 1077),
(51, 72, 1, NULL, 861, 482, 379);

INSERT INTO alerta (id_alerta, id_usuario, id_juego, precio_objetivo, activa, fecha_creacion) VALUES
(1, 1, 1, 15.00, TRUE, '2026-06-16 08:00:15'),
(2, 2, 2, 10.00, TRUE, '2026-06-16 08:00:15'),
(3, 3, 3, 8.00, TRUE, '2026-06-16 08:00:15'),
(4, 4, 4, 5.00, TRUE, '2026-06-16 08:00:15'),
(5, 5, 5, 4.00, TRUE, '2026-06-16 08:00:15'),
(6, 6, 6, 25.00, TRUE, '2026-06-16 08:00:15'),
(7, 7, 7, 40.00, TRUE, '2026-06-16 08:00:15'),
(8, 8, 8, 35.00, TRUE, '2026-06-16 08:00:15');

INSERT INTO crossplay (id_crossplay, id_usuario, steam, epic_games, riot_games, xbox_store, playstation_store) VALUES
(1, 2, 'SI', 'SI', 'SI', 'SI', 'SI'),
(2, 3, 'SI', 'SI', 'SI', 'SI', 'SI'),
(3, 4, 'SI', 'SI', 'SI', 'SI', 'SI'),
(4, 5, 'SI', 'SI', 'SI', 'SI', 'SI'),
(5, 6, 'SI', 'SI', 'SI', 'SI', 'SI'),
(6, 7, 'SI', 'SI', 'SI', 'SI', 'NO'),
(7, 8, 'SI', 'SI', 'SI', 'NO', 'NO'),
(8, 9, 'SI', 'SI', 'SI', 'NO', 'NO'),
(9, 10, 'SI', 'SI', 'SI', 'NO', 'NO'),
(10, 11, 'SI', 'SI', 'SI', 'NO', 'NO'),
(11, 12, 'SI', 'SI', 'SI', 'NO', 'NO');

INSERT INTO historial_precios (id_historial, id_juego, id_plataforma, precio, fecha_registro) VALUES
(1, 1, 1, 60.00, '2026-06-16 07:59:47'),
(2, 2, 1, 30.00, '2026-06-16 07:59:47'),
(3, 3, 1, 15.00, '2026-06-16 07:59:47'),
(4, 4, 2, 20.00, '2026-06-16 07:59:47'),
(5, 5, 1, 10.00, '2026-06-16 07:59:47'),
(6, 6, 6, 50.00, '2026-06-16 07:59:47'),
(7, 7, 7, 70.00, '2026-06-16 07:59:47'),
(8, 8, 8, 60.00, '2026-06-16 07:59:47'),
(9, 9, 1, 49.99, '2026-06-16 07:59:47'),
(10, 9, 1, 25.00, '2026-11-14 08:00:00'),
(11, 10, 1, 14.99, '2026-06-16 07:59:47'),
(12, 10, 1, 7.50, '2026-11-14 08:00:00'),
(13, 11, 1, 29.99, '2026-06-16 07:59:47'),
(14, 11, 1, 9.00, '2026-11-14 08:00:00'),
(15, 12, 1, 19.99, '2026-06-16 07:59:47'),
(16, 12, 1, 5.00, '2026-11-14 08:00:00'),
(17, 13, 1, 59.99, '2026-06-16 07:59:47'),
(18, 13, 1, 35.99, '2026-11-14 08:00:00'),
(19, 14, 1, 49.99, '2026-06-16 07:59:47'),
(20, 14, 1, 20.00, '2026-11-14 08:00:00'),
(21, 15, 1, 19.99, '2026-06-16 07:59:47'),
(22, 15, 1, 4.00, '2026-11-14 08:00:00'),
(23, 16, 1, 59.99, '2026-06-16 07:59:47'),
(24, 16, 1, 44.99, '2026-11-14 08:00:00'),
(25, 17, 1, 9.99, '2026-06-16 07:59:47'),
(26, 17, 1, 2.00, '2026-11-14 08:00:00'),
(27, 18, 1, 4.99, '2026-06-16 07:59:47'),
(28, 18, 1, 2.99, '2026-11-14 08:00:00'),
(29, 19, 6, 19.99, '2026-06-16 07:59:47'),
(30, 19, 6, 8.00, '2026-11-14 08:00:00'),
(31, 20, 1, 39.99, '2026-06-16 07:59:47'),
(32, 20, 1, 31.99, '2026-11-14 08:00:00'),
(33, 21, 1, 39.99, '2026-06-16 07:59:47'),
(34, 21, 1, 12.00, '2026-11-14 08:00:00'),
(35, 22, 1, 29.99, '2026-06-16 07:59:47'),
(36, 22, 1, 14.99, '2026-11-14 08:00:00'),
(37, 23, 7, 39.99, '2026-06-16 07:59:47'),
(38, 23, 7, 20.00, '2026-11-14 08:00:00'),
(39, 24, 1, 24.99, '2026-06-16 07:59:47'),
(40, 24, 1, 10.00, '2026-11-14 08:00:00'),
(41, 25, 1, 59.99, '2026-06-16 07:59:47'),
(42, 25, 1, 30.00, '2026-11-14 08:00:00'),
(43, 26, 4, 39.99, '2026-06-16 07:59:47'),
(44, 26, 4, 10.00, '2026-11-14 08:00:00'),
(45, 27, 4, 59.99, '2026-06-16 07:59:47'),
(46, 27, 4, 30.00, '2026-11-14 08:00:00'),
(47, 28, 1, 59.99, '2026-06-16 07:59:47'),
(48, 28, 1, 41.99, '2026-11-14 08:00:00'),
(49, 29, 1, 39.99, '2026-06-16 07:59:47'),
(50, 29, 1, 10.00, '2026-11-14 08:00:00'),
(51, 30, 6, 59.99, '2026-06-16 07:59:47'),
(52, 30, 6, 18.00, '2026-11-14 08:00:00'),
(53, 31, 1, 29.99, '2026-06-16 07:59:47'),
(54, 31, 1, 9.00, '2026-11-14 08:00:00'),
(55, 32, 1, 69.99, '2026-06-16 07:59:47'),
(56, 32, 1, 45.49, '2026-11-14 08:00:00'),
(57, 33, 8, 29.99, '2026-06-16 07:59:47'),
(58, 33, 8, 23.99, '2026-11-14 08:00:00'),
(59, 34, 1, 39.99, '2026-06-16 07:59:47'),
(60, 34, 1, 20.00, '2026-11-14 08:00:00'),
(61, 35, 1, 19.99, '2026-06-16 07:59:47'),
(62, 35, 1, 9.99, '2026-11-14 08:00:00'),
(63, 36, 1, 29.99, '2026-06-16 07:59:47'),
(64, 36, 1, 20.99, '2026-11-14 08:00:00'),
(65, 37, 1, 49.99, '2026-06-16 07:59:47'),
(66, 37, 1, 10.00, '2026-11-14 08:00:00'),
(67, 38, 1, 29.99, '2026-06-16 07:59:47'),
(68, 38, 1, 12.00, '2026-11-14 08:00:00'),
(69, 39, 1, 19.99, '2026-06-16 07:59:47'),
(70, 39, 1, 14.99, '2026-11-14 08:00:00'),
(71, 40, 1, 14.99, '2026-06-16 07:59:47'),
(72, 40, 1, 4.50, '2026-11-14 08:00:00'),
(73, 41, 1, 59.99, '2026-06-16 07:59:47'),
(74, 41, 1, 35.99, '2026-11-14 08:00:00'),
(75, 42, 1, 69.99, '2026-06-16 07:59:47'),
(76, 42, 1, 48.99, '2026-11-14 08:00:00'),
(77, 43, 7, 59.99, '2026-06-16 07:59:47'),
(78, 43, 7, 21.00, '2026-11-14 08:00:00'),
(79, 44, 1, 19.99, '2026-06-16 07:59:47'),
(80, 44, 1, 4.00, '2026-11-14 08:00:00'),
(81, 45, 1, 39.99, '2026-06-16 07:59:47'),
(82, 45, 1, 10.00, '2026-11-14 08:00:00'),
(83, 46, 1, 13.99, '2026-06-16 07:59:47'),
(84, 46, 1, 9.79, '2026-11-14 08:00:00'),
(85, 47, 1, 24.99, '2026-06-16 07:59:47'),
(86, 47, 1, 12.49, '2026-11-14 08:00:00'),
(87, 48, 1, 7.99, '2026-06-16 07:59:47'),
(88, 48, 1, 3.20, '2026-11-14 08:00:00'),
(89, 49, 8, 59.99, '2026-06-16 07:59:47'),
(90, 49, 8, 30.00, '2026-11-14 08:00:00'),
(91, 50, 7, 39.99, '2026-06-16 07:59:47'),
(92, 50, 7, 8.00, '2026-11-14 08:00:00'),
(93, 51, 1, 19.99, '2026-06-16 07:59:47'),
(94, 51, 1, 5.00, '2026-11-14 08:00:00'),
(95, 52, 1, 39.99, '2026-06-16 07:59:47'),
(96, 52, 1, 6.00, '2026-11-14 08:00:00'),
(97, 53, 6, 69.99, '2026-06-16 07:59:47'),
(98, 53, 6, 28.00, '2026-11-14 08:00:00'),
(99, 54, 7, 24.99, '2026-06-16 07:59:47'),
(100, 54, 7, 7.50, '2026-11-14 08:00:00'),
(101, 55, 1, 29.99, '2026-06-16 07:59:47'),
(102, 55, 1, 12.00, '2026-11-14 08:00:00'),
(103, 56, 7, 69.99, '2026-06-16 07:59:47'),
(104, 56, 7, 17.50, '2026-11-14 08:00:00'),
(105, 57, 1, 59.99, '2026-06-16 07:59:47'),
(106, 57, 1, 9.00, '2026-11-14 08:00:00'),
(107, 58, 8, 39.99, '2026-06-16 07:59:47'),
(108, 58, 8, 20.00, '2026-11-14 08:00:00'),
(109, 59, 1, 59.99, '2026-06-16 07:59:47'),
(110, 59, 1, 24.00, '2026-11-14 08:00:00'),
(111, 60, 1, 59.99, '2026-06-16 07:59:47'),
(112, 60, 1, 12.00, '2026-11-14 08:00:00'),
(113, 61, 1, 39.99, '2026-06-16 07:59:47'),
(114, 61, 1, 10.00, '2026-11-14 08:00:00'),
(115, 62, 1, 29.99, '2026-06-16 07:59:47'),
(116, 62, 1, 7.50, '2026-11-14 08:00:00'),
(117, 63, 1, 29.99, '2026-06-16 07:59:47'),
(118, 63, 1, 7.50, '2026-11-14 08:00:00'),
(119, 64, 1, 49.99, '2026-06-16 07:59:47'),
(120, 64, 1, 25.00, '2026-11-14 08:00:00'),
(121, 65, 1, 69.99, '2026-06-16 07:59:47'),
(122, 65, 1, 28.00, '2026-11-14 08:00:00'),
(123, 66, 1, 59.99, '2026-06-16 07:59:47'),
(124, 66, 1, 18.00, '2026-11-14 08:00:00'),
(125, 67, 7, 69.99, '2026-06-16 07:59:47'),
(126, 67, 7, 17.50, '2026-11-14 08:00:00'),
(127, 68, 6, 59.99, '2026-06-16 07:59:47'),
(128, 68, 6, 15.00, '2026-11-14 08:00:00'),
(129, 69, 1, 39.99, '2026-06-16 07:59:47'),
(130, 69, 1, 20.00, '2026-11-14 08:00:00'),
(131, 70, 1, 59.99, '2026-06-16 07:59:47'),
(132, 70, 1, 24.00, '2026-11-14 08:00:00'),
(133, 71, 1, 59.99, '2026-06-16 07:59:47'),
(134, 71, 1, 12.00, '2026-11-14 08:00:00'),
(135, 72, 1, 59.99, '2026-06-16 07:59:47'),
(136, 72, 1, 30.00, '2026-11-14 08:00:00');

INSERT INTO resena (id_resena, id_usuario, id_juego, titulo, comentario, calificacion, fecha_publicacion) VALUES
(1, 1, 1, 'Excelente', 'Uno de los mejores juegos', 5, '2026-06-16 08:00:25'),
(2, 2, 2, 'Muy bueno', 'Creativo y divertido', 5, '2026-06-16 08:00:25'),
(3, 3, 3, 'Competitivo', 'Gran shooter', 4, '2026-06-16 08:00:25'),
(4, 4, 4, 'Entretenido', 'Buen battle royale', 4, '2026-06-16 08:00:25'),
(5, 5, 5, 'Clasico', 'Muy adictivo', 5, '2026-06-16 08:00:25'),
(6, 6, 6, 'Historia buena', 'Buen regreso de Ubisoft', 4, '2026-06-16 08:00:25'),
(7, 7, 7, 'Buen futbol', 'Mejor que versiones anteriores', 4, '2026-06-16 08:00:25'),
(8, 8, 8, 'Increible', 'Las carreras son espectaculares', 5, '2026-06-16 08:00:25');

INSERT INTO venta (id_venta, id_juego, copias_vendidas, ingresos, ultima_actualizacion) VALUES
(1, 1, 195000000, 3900000000.00, '2026-06-16 08:30:03'),
(2, 2, 300000000, 4500000000.00, '2026-06-16 08:30:03'),
(3, 3, 55000000, 550000000.00, '2026-06-16 08:30:03'),
(4, 4, 120000000, 1200000000.00, '2026-06-16 08:30:03'),
(5, 5, 180000000, 900000000.00, '2026-06-16 08:30:03'),
(6, 6, 15000000, 450000000.00, '2026-06-16 08:30:03'),
(7, 7, 35000000, 1750000000.00, '2026-06-16 08:30:03'),
(8, 8, 42000000, 1680000000.00, '2026-06-16 08:30:03');

INSERT INTO wishlist (id_wishlist, id_usuario, id_juego, fecha_agregado) VALUES
(1, 1, 1, '2026-06-16 08:00:01'),
(2, 2, 2, '2026-06-16 08:00:01'),
(3, 3, 3, '2026-06-16 08:00:01'),
(4, 4, 4, '2026-06-16 08:00:01'),
(5, 5, 5, '2026-06-16 08:00:01'),
(6, 6, 6, '2026-06-16 08:00:01'),
(7, 7, 7, '2026-06-16 08:00:01'),
(8, 8, 8, '2026-06-16 08:00:01');

SELECT setval(pg_get_serial_sequence('categoria', 'id_categoria'), COALESCE((SELECT MAX(id_categoria) FROM categoria), 1));
SELECT setval(pg_get_serial_sequence('genero', 'id_genero'), COALESCE((SELECT MAX(id_genero) FROM genero), 1));
SELECT setval(pg_get_serial_sequence('desarrollador', 'id_desarrollador'), COALESCE((SELECT MAX(id_desarrollador) FROM desarrollador), 1));
SELECT setval(pg_get_serial_sequence('noticia', 'id_noticia'), COALESCE((SELECT MAX(id_noticia) FROM noticia), 1));
SELECT setval(pg_get_serial_sequence('plataforma', 'id_plataforma'), COALESCE((SELECT MAX(id_plataforma) FROM plataforma), 1));
SELECT setval(pg_get_serial_sequence('usuario', 'id_usuario'), COALESCE((SELECT MAX(id_usuario) FROM usuario), 1));
SELECT setval(pg_get_serial_sequence('juego', 'id_juego'), COALESCE((SELECT MAX(id_juego) FROM juego), 1));
SELECT setval(pg_get_serial_sequence('descuento', 'id_descuento'), COALESCE((SELECT MAX(id_descuento) FROM descuento), 1));
SELECT setval(pg_get_serial_sequence('alerta', 'id_alerta'), COALESCE((SELECT MAX(id_alerta) FROM alerta), 1));
SELECT setval(pg_get_serial_sequence('crossplay', 'id_crossplay'), COALESCE((SELECT MAX(id_crossplay) FROM crossplay), 1));
SELECT setval(pg_get_serial_sequence('calificacion_tienda', 'id_calificacion'), COALESCE((SELECT MAX(id_calificacion) FROM calificacion_tienda), 1));
SELECT setval(pg_get_serial_sequence('historial_precios', 'id_historial'), COALESCE((SELECT MAX(id_historial) FROM historial_precios), 1));
SELECT setval(pg_get_serial_sequence('resena', 'id_resena'), COALESCE((SELECT MAX(id_resena) FROM resena), 1));
SELECT setval(pg_get_serial_sequence('venta', 'id_venta'), COALESCE((SELECT MAX(id_venta) FROM venta), 1));
SELECT setval(pg_get_serial_sequence('wishlist', 'id_wishlist'), COALESCE((SELECT MAX(id_wishlist) FROM wishlist), 1));

-- ============================================================
-- Índices para las consultas de lectura más frecuentes
-- (listado de ofertas activas, filtro por categoría, detalle)
-- ============================================================
CREATE UNIQUE INDEX IF NOT EXISTS ix_usuario_correo ON usuario (correo);
CREATE INDEX IF NOT EXISTS ix_juego_categoria ON juego (id_categoria);
CREATE INDEX IF NOT EXISTS ix_descuento_juego ON descuento (id_juego);
CREATE INDEX IF NOT EXISTS ix_descuento_plataforma ON descuento (id_plataforma);
CREATE INDEX IF NOT EXISTS ix_descuento_activo_pct ON descuento (porcentaje_descuento DESC) WHERE estado = 'Activo';
