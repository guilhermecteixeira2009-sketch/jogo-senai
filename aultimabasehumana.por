programa
{
	inclua biblioteca Util --> u
	
	funcao inicio()
	{
		// Variáveis de Controle
		inteiro faccao, dificuldade, turno = 1
		inteiro acao, chanceEvento = 0, eventoSorteado = 0 // Inicialize aqui com 0
		real energia = 0.0
		logico vivo = verdadeiro
		
		// Variáveis para o Relatório Final
		inteiro totalExplorou = 0, totalDescansou = 0, totalSuprimentos = 0, totalEventos = 0

		escreva("=== MISSÃO: ÚLTIMA BASE HUMANA ===\n")
		
		// 1. ESCOLHA DA FACÇÃO
		escreva("\nEscolha sua Facção:\n1 - Militares\n2 - Médicos\n3 - Saqueadores\n\n")
		leia(faccao)
		enquanto (faccao < 1 ou faccao > 3) {
			escreva("Opção inválida! Escolha 1, 2 ou 3: ")
			leia(faccao)
		}

		// 2 e 3. ESCOLHA E VALIDAÇÃO DA DIFICULDADE
		faca {
			escreva("\nEscolha a Dificuldade:\n1 - Sobrevivente (Fácil)\n2 - Veterano (Normal)\n3 - Apocalipse (Difícil)\n\n")
			leia(dificuldade)
			se (dificuldade < 1 ou dificuldade > 3) {
				escreva("[ERRO] Dificuldade inexistente!\n\n")
			}
		} enquanto (dificuldade < 1 ou dificuldade > 3)

		// Definindo energia inicial e chance de evento
		escolha (dificuldade) {
			caso 1: energia = 90.0 chanceEvento = 10 pare
			caso 2: energia = 65.0 chanceEvento = 20 pare
			caso 3: energia = 40.0 chanceEvento = 30 pare
		}

		// Ajuste da Facção Médicos (Energia inicial reduzida em 10)
		se (faccao == 2) { energia = energia - 10 }

		// 4 e 5. JORNADA DE SOBREVIVÊNCIA (10 TURNOS)
		enquanto (turno <= 10 e energia > 0) {
			escreva("\n--- TURNO ", turno, " --- Energia Atual: ", energia, " ---\n\n")
			escreva("Ações:\n1 - Explorar (-15)\n2 - Descansar (-5 ou -8 p/ Militares)\n3 - Suprimentos (+10 ou +15 p/ Médicos)\n\n")
			leia(acao)

			enquanto (acao < 1 ou acao > 3) {
				escreva("Escolha uma ação válida (1 a 3): ")
				leia(acao)
			}

			// Lógica das Ações
			escolha (acao) {
				caso 1: 
					energia -= 15
					totalExplorou++
					escreva("Você explorou as ruínas da cidade.\n\n")
					pare
				caso 2:
					se (faccao == 1) { energia -= 8 } senao { energia -= 5 }
					totalDescansou++
					escreva("Você descansou em um abrigo improvisado.\n\n")
					pare
				caso 3:
					se (faccao == 2) { energia += 15 } 
					senao se (faccao == 3) {
						energia += 10
						se (u.sorteia(1, 100) <= 40) {
							escreva("BÔNUS: Como Saqueador, você achou recursos extras! (+10)\n\n")
							energia += 10
						}
					}
					senao { energia += 10 }
					totalSuprimentos++
					escreva("Você buscou suprimentos.\n\n")
					pare
			}

			// 6. EVENTOS ALEATÓRIOS
			se (u.sorteia(1, 100) <= chanceEvento) {
				totalEventos++
				inteiro dano = 20
				// Ajuste de dano por facção
				se (faccao == 1) { dano = 10 } 
				senao se (faccao == 3) { dano = 25 }

				escreva("!!! EVENTO PERIGOSO !!!\n\n")
				eventoSorteado = u.sorteia(1, 5) // Simplificado para o exemplo
				se(eventoSorteado == 1) escreva("Horda de zumbis atacou!\n\n")
				se(eventoSorteado == 2) escreva("Emboscada em um beco!\n\n")
				// ... adicionar as outras descrições conforme a tabela ...
				
				energia -= dano
				escreva("Você perdeu ", dano, " de energia.\n\n")
			}

			// Validação de Energia Máxima
			se (energia > 100) { energia = 100.0 }
			
			se (energia <= 0) {
				vivo = falso
				pare
			}

			turno++
			u.aguarde(1000)
		}

		// 8. RELATÓRIO FINAL
		escreva("\n====================================")
		escreva("\n       RELATÓRIO FINAL DA MISSÃO    ")
		escreva("\n====================================")
		se (energia > 0) {
			escreva("\nSTATUS: SOBREVIVEU! Você chegou à Aurora.")
		} senao {
			escreva("\nSTATUS: MORTE. Você sucumbiu à infecção.")
		}
		escreva("\nTurnos resistidos: ", (turno - 1))
		escreva("\nEnergia restante: ", energia)
		escreva("\nVezes que explorou: ", totalExplorou)
		escreva("\nVezes que descansou: ", totalDescansou)
		escreva("\nVezes que buscou suprimentos: ", totalSuprimentos)
		escreva("\nEventos perigosos enfrentados: ", totalEventos)
		escreva("\n====================================\n")
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 3081; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */