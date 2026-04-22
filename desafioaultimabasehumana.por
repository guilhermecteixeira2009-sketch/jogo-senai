programa
{
	inclua biblioteca Util --> u
	
	funcao inicio()
	{
		// Variáveis Base
		inteiro faccao = 0, dificuldade = 0, turno = 1
		inteiro acao, chanceEvento = 0, eventoSorteado
		real energia = 0.0
		
		// --- RECURSO ADICIONAL: INVENTÁRIO ---
		inteiro mochila[3] // 0: Vazio, 1: Kit Médico, 2: Barricada, 3: Ração
		inteiro itensNaMochila = 0
		logico temBarricadaAtiva = falso

		// Variáveis Relatório
		inteiro totalExplorou = 0, totalDescansou = 0, totalSuprimentos = 0, totalEventos = 0

		escreva("=== MISSÃO: ÚLTIMA BASE HUMANA (VERSÃO EXPANDIDA) ===\n")
		
		// Escolha de Facção e Dificuldade (Mantendo sua lógica anterior)
		faca {
			escreva("\nEscolha sua Facção: 1-Militares | 2-Médicos | 3-Saqueadores: ")
			leia(faccao)
		} enquanto (faccao < 1 ou faccao > 3)

		faca {
			escreva("Dificuldade: 1-Sobrevivente | 2-Veterano | 3-Apocalipse: ")
			leia(dificuldade)
		} enquanto (dificuldade < 1 ou dificuldade > 3)

		escolha (dificuldade) {
			caso 1: energia = 90.0 chanceEvento = 10 pare
			caso 2: energia = 65.0 chanceEvento = 20 pare
			caso 3: energia = 40.0 chanceEvento = 30 pare
		}
		se (faccao == 2) { energia -= 10 }

		// LAÇO PRINCIPAL
		enquanto (turno <= 10 e energia > 0) {
			escreva("\n-------------------------------------------")
			escreva("\nTURNO: ", turno, " | ENERGIA: ", energia)
			escreva("\nMOCHILA: ", itensNaMochila, "/3 itens")
			se(temBarricadaAtiva) escreva(" | [BARRICADA MONTADA]")
			escreva("\n-------------------------------------------")
			
			escreva("\n1 - Explorar (-15)\n2 - Descansar\n3 - Procurar Suprimentos/Itens\n4 - Usar Item da Mochila\nEscolha: ")
			leia(acao)

			escolha (acao) {
				caso 1:
					energia -= 15
					totalExplorou++
					escreva("\n> Você avançou pela cidade devastada.")
					pare
				
				caso 2:
					se (faccao == 1) { energia -= 8 } senao { energia -= 5 }
					totalDescansou++
					escreva("\n> Você descansou. Recuperar as forças custa tempo e fôlego.")
					pare

				caso 3:
					totalSuprimentos++
					// Lógica de cura padrão
					inteiro cura = 10
					se (faccao == 2) { cura = 15 }
					energia += cura
					
					// CHANCE DE ENCONTRAR ITEM (Recurso Único)
					se (u.sorteia(1, 100) <= 50) { // 50% de chance de achar item
						se (itensNaMochila < 3) {
							inteiro itemAchado = u.sorteia(1, 3)
							mochila[itensNaMochila] = itemAchado
							itensNaMochila++
							escreva("\n[ITEM!] Você encontrou: ")
							se(itemAchado == 1) escreva("Kit Médico")
							se(itemAchado == 2) escreva("Barricada Portátil")
							se(itemAchado == 3) escreva("Ração")
						} senao {
							escreva("\nSua mochila está cheia! Não pôde levar o item novo.")
						}
					}
					pare

				caso 4:
					se (itensNaMochila > 0) {
						inteiro itemUsado = mochila[0] // Usa o primeiro item
						escreva("\n> Você usou um(a) ")
						escolha(itemUsado) {
							caso 1: escreva("Kit Médico (+20 Energia)") energia += 20 pare
							caso 2: escreva("Barricada (Proteção contra o próximo evento)") temBarricadaAtiva = verdadeiro pare
							caso 3: escreva("Ração (+10 Energia)") energia += 10 pare
						}
						// Organiza mochila (move itens para frente)
						mochila[0] = mochila[1]
						mochila[1] = mochila[2]
						mochila[2] = 0
						itensNaMochila--
					} senao {
						escreva("\nMochila vazia!")
					}
					pare
			}

			// EVENTO ALEATÓRIO
			se (u.sorteia(1, 100) <= chanceEvento) {
				totalEventos++
				escreva("\n\n!!! PERIGO: Horda de Zumbis se aproximando !!!")
				
				se (temBarricadaAtiva) {
					escreva("\n> A Barricada segurou o impacto! Você não perdeu energia.")
					temBarricadaAtiva = falso // Consome a proteção
				} senao {
					inteiro dano = 20
					se (faccao == 1) dano = 10
					se (faccao == 3) dano = 25
					energia -= dano
					escreva("\n> Você foi atingido e perdeu ", dano, " de energia.")
				}
			}

			se (energia > 100) energia = 100.0
			se (energia <= 0) pare
			
			turno++
			u.aguarde(800)
		}

		// RELATÓRIO FINAL (Conforme pedido no item 8)
		escreva("\n\n====================================")
		escreva("\n       FIM DA JORNADA")
		escreva("\n====================================")
		se (energia > 0) escreva("\nRESULTADO: Você chegou à BASE AURORA!")
		senao escreva("\nRESULTADO: Você virou comida de zumbi...")
		
		escreva("\nTurnos resistidos: ", (turno - 1))
		escreva("\nEnergia final: ", energia)
		escreva("\nExplorações: ", totalExplorou)
		escreva("\nDescansos: ", totalDescansou)
		escreva("\nBuscas por suprimentos: ", totalSuprimentos)
		escreva("\nEventos enfrentados: ", totalEventos)
		escreva("\n====================================\n")
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 3078; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */