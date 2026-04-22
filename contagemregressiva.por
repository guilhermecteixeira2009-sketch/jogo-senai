programa
{
	inclua biblioteca Util --> u
	
	funcao inicio()
	{
		// Variáveis de Configuração
		inteiro faccao, dificuldade, acao, turno = 1
		real energia = 0.0
		logico vivo = verdadeiro
		
		// Variáveis de Estatística
		inteiro qtdExplorar = 0, qtdDescansar = 0, qtdSuprimentos = 0, qtdEventos = 0

		cadeia eventos[10] = {
			"Horda de zumbis: Um grupo de infectados surge nas ruas!",
			"Emboscada em um beco: Zumbis atacam de surpresa no escuro!",
			"Carro abandonado dispara alarme: O barulho atrai infectados!",
			"Ponte destruída: Você precisa fazer um desvio longo.",
			"Zumbi corredor: Um infectado rápido começa a persegui-lo!",
			"Prédio em colapso: Parte de um prédio desmorona no caminho.",
			"Armadilha improvisada: Um sobrevivente hostil montou armadilhas.",
			"Cão infectado: Um animal contaminado aparece rosnando!",
			"Neblina tóxica: Um vazamento químico reduz sua resistência.",
			"Rádio com sinal estranho: O som atraiu zumbis para sua posição!"
		}

		escreva("=== SOBREVIVÊNCIA NA CIDADE INFESTADA ===\n")

		// 1. ESCOLHA DA FACÇÃO
		faca {
			escreva("\nEscolha sua Facção:\n")
			escreva("1 - Militares | 2 - Médicos | 3 - Saqueadores\n")
			escreva("Opção: ")
			leia(faccao)
		} enquanto (faccao < 1 ou faccao > 3)

		// 2 e 3. ESCOLHA E VALIDAÇÃO DA DIFICULDADE
		faca {
			escreva("\nEscolha a Dificuldade:\n")
			escreva("1 - Sobrevivente (90 Energia)\n2 - Veterano (65 Energia)\n3 - Apocalipse (40 Energia)\n")
			escreva("Opção: ")
			leia(dificuldade)
		} enquanto (dificuldade < 1 ou dificuldade > 3)

		escolha(dificuldade) {
			caso 1: energia = 90.0 pare
			caso 2: energia = 65.0 pare
			caso 3: energia = 40.0 pare
		}

		se (faccao == 2) { energia -= 10 }

		// 4. JORNADA
		enquanto (turno <= 10 e vivo) {
			
			// --- SISTEMA DE CRONÔMETRO ---
			para (inteiro i = 3; i > 0; i--) {
				limpa() // Limpa a tela para simular o cronômetro
				escreva("=========================================\n")
				escreva("       INICIANDO TURNO ", turno, " EM: 00:0", i, "\n")
				escreva("=========================================\n")
				u.aguarde(1000)
			}
			limpa()
			
			escreva("-----------------------------------------")
			escreva("\nTURNO ", turno, " | ENERGIA ATUAL: ", energia)
			escreva("\n-----------------------------------------")
			
			// 5. AÇÃO DO JOGADOR
			faca {
				escreva("\nO que deseja fazer?")
				escreva("\n1 - Explorar a cidade (-15)")
				escreva("\n2 - Descansar no abrigo (Custo variável)")
				escreva("\n3 - Procurar suprimentos (Recupera energia)")
				escreva("\nEscolha: ")
				leia(acao)
			} enquanto (acao < 1 ou acao > 3)

			escolha(acao) {
				caso 1: 
					energia -= 15
					qtdExplorar++
					escreva("\n>> Você avançou pela cidade.")
					pare
				caso 2: 
					se (faccao == 1) { energia -= 8 } senao { energia -= 5 }
					qtdDescansar++
					escreva("\n>> Você se abrigou temporariamente.")
					pare
				caso 3:
					inteiro ganho = 10
					se (faccao == 2) { ganho = 15 }
					se (faccao == 3 e u.sorteia(1, 100) <= 40) {
						ganho += 10
						escreva("\n>> [BÔNUS] Encontrou recursos extras!")
					}
					energia += ganho
					qtdSuprimentos++
					escreva("\n>> Você vasculhou a área por suprimentos.")
					pare
			}

			// 6. EVENTOS ALEATÓRIOS
			inteiro chanceEvento = 0
			escolha(dificuldade) {
				caso 1: chanceEvento = 10 pare
				caso 2: chanceEvento = 20 pare
				caso 3: chanceEvento = 30 pare
			}

			se (u.sorteia(1, 100) <= chanceEvento) {
				inteiro indiceEvento = u.sorteia(0, 9)
				inteiro danoEvento = 20
				se (faccao == 1) { danoEvento = 10 }
				se (faccao == 3) { danoEvento = 25 }

				escreva("\n\n⚠️ EVENTO: ", eventos[indiceEvento])
				escreva("\nDano recebido: -", danoEvento, " de energia.")
				energia -= danoEvento
				qtdEventos++
			}

			// Travas de energia
			se (energia > 100) { energia = 100.0 }
			se (energia <= 0) {
				energia = 0.0
				vivo = falso
			}

			se (vivo) { 
				turno++ 
				escreva("\n\nPressione Enter para continuar...")
				cadeia pausa
				leia(pausa) // Pausa para o jogador ler o resultado antes do próximo cronômetro
			}
		}

		// 8. RELATÓRIO FINAL
		limpa()
		escreva("\n=========================================")
		escreva("\n         RELATÓRIO FINAL DA MISSÃO       ")
		escreva("\n=========================================")
		se (vivo) {
			escreva("\nSTATUS: SOBREVIVEU! Perímetro alcançado.")
		} senao {
			escreva("\nSTATUS: VOCÊ MORREU! Fim da jornada.")
		}
		
		escreva("\nTurnos resistidos: ", turno - 1)
		escreva("\nEnergia final: ", energia)
		escreva("\nExplorações: ", qtdExplorar)
		escreva("\nDescansos: ", qtdDescansar)
		escreva("\nSuprimentos: ", qtdSuprimentos)
		escreva("\nEventos: ", qtdEventos)
		escreva("\n=========================================\n")
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 4764; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */