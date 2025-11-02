% === Base de conhecimento: Restaurante "Sabor & Satisfação" ===

% --- Pessoas / chefs / clientes ---
chef(marcos).
chef(lia).

cliente(ana).
cliente(bruno).
cliente(carla).

% --- Pratos ---
prato(hamburguer).
prato(salada).
prato(curry).
prato(brownie).

% --- Ingredientes ---
ingrediente(carne).
ingrediente(alface).
ingrediente(amendoim).
ingrediente(pimenta).
ingrediente(chocolate).

carne(carne).  % usado para regra vegetariana

% --- Relações fato ---
contem(hamburguer, carne).
contem(salada, alface).
contem(brownie, chocolate).
contem(curry, amendoim).
contem(curry, pimenta).

vegetariano(salada).
picante(curry).

% --- Pedidos e alergias (AGRUPADOS) ---
pede(ana, curry).
pede(bruno, salada).
pede(carla, brownie).

alergico(ana, amendoim).
alergico(carla, chocolate).

% --- Chefs e preparo ---
prepara(marcos, curry).
prepara(lia, salada).
prepara(marcos, hamburguer).
prepara(lia, brownie).

% === Regras ===

% regra: se cliente é alérgico a algum ingrediente de um prato que pediu -> em risco
em_risco(C, P) :-
    pede(C, P),
    contem(P, I),
    alergico(C, I).

% regra: pedido seguro se pediu e não existe ingrediente ao qual ele é alérgico
pedido_seguro(C, P) :-
    pede(C, P),
    \+ (contem(P, I), alergico(C, I)).

% regra: se prato é vegetariano então não contém carne
prato_valido_vegetariano(P) :-
    vegetariano(P),
    \+ (contem(P, I), carne(I)).

% relação auxiliar
ingrediente_de_prato(P, I) :- contem(P, I), ingrediente(I).

% chef responsável pelo prato
chef_responsavel(Chef, P) :- prepara(Chef, P).
