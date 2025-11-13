programa
{
	inclua biblioteca Util 
	
	cadeia nomes[100]
	cadeia senhas[100]
	inteiro pontuacoes[100]
	inteiro total_usuarios = 0

	const inteiro TOTAL_PERGUNTAS = 15
	cadeia perguntas[TOTAL_PERGUNTAS]
	cadeia opcoes[TOTAL_PERGUNTAS][4] // 4 opções (A, B, C, D) para cada pergunta
	cadeia respostas_corretas[TOTAL_PERGUNTAS] // A, B, C ou D

	funcao carregar_quiz()
	{
		// Definição das Perguntas
		perguntas[0] = "Em que ano o Corinthians foi fundado?"
		opcoes[0][0] = "A)1910"
		opcoes[0][1] = "B)1920"
		opcoes[0][2] = "C)1904"
		opcoes[0][3] = "D)1899"
		respostas_corretas[0] = "A"

		perguntas[1] = "Qual foi o primeiro título da Libertadores conquistado pelo Corinthians?"
		opcoes[1][0] = "A)2000"
		opcoes[1][1] = "B)2012"
		opcoes[1][2] = "C)1999"
		opcoes[1][3] = "D)2015"
		respostas_corretas[1] = "B"

		perguntas[2] = "Qual estádio é conhecido como \"a casa do Corinthians\"?"
		opcoes[2][0] = "A)Morumbi"
		opcoes[2][1] = "B)Allianz Parque"
		opcoes[2][2] = "C)Arena Corinthians"
		opcoes[2][3] = "D)Maracanã"
		respostas_corretas[2] = "C"

		perguntas[3] = "Quantas vezes o São Paulo venceu a Libertadores (até 2023)?"
		opcoes[3][0] = "A)2"
		opcoes[3][1] = "B)3"
		opcoes[3][2] = "C)4"
		opcoes[3][3] = "D)5"
		respostas_corretas[3] = "B"

		perguntas[4] = "Quem é o maior ídolo da história do São Paulo?"
		opcoes[4][0] = "A)Rogério Ceni"
		opcoes[4][1] = "B)Raí"
		opcoes[4][2] = "C)Kaká"
		opcoes[4][3] = "D)Careca"
		respostas_corretas[4] = "A"

		perguntas[5] = "Em que estádio o São Paulo manda seus jogos?"
		opcoes[5][0] = "A)Arena Corinthians"
		opcoes[5][1] = "B)Allianz Parque"
		opcoes[5][2] = "C)Morumbi"
		opcoes[5][3] = "D)Vila Belmiro"
		respostas_corretas[5] = "C"

		perguntas[6] = "Qual era o antigo nome do Palmeiras antes de 1942?"
		opcoes[6][0] = "A)Palestra Itália"
		opcoes[6][1] = "B)Palestra Brasil"
		opcoes[6][2] = "C)Palmeiras Paulista"
		opcoes[6][3] = "D)Alviverde"
		respostas_corretas[6] = "A"

		perguntas[7] = "Qual técnico conquistou a Libertadores de 2020 e 2021 pelo Palmeiras?"
		opcoes[7][0] = "A)Felipão"
		opcoes[7][1] = "B)Luxemburgo"
		opcoes[7][2] = "C)Abel Ferreira"
		opcoes[7][3] = "D)Cuca"
		respostas_corretas[7] = "C"

		perguntas[8] = "Quantas vezes o Palmeiras venceu a Libertadores (até 2023)?"
		opcoes[8][0] = "A)2"
		opcoes[8][1] = "B)3"
		opcoes[8][2] = "C)4"
		opcoes[8][3] = "D)1"
		respostas_corretas[8] = "B"

		perguntas[9] = "Qual jogador lendário jogou a maior parte da carreira no Santos?"
		opcoes[9][0] = "A)Zico"
		opcoes[9][1] = "B)Romário"
		opcoes[9][2] = "C)Pelé"
		opcoes[9][3] = "D)Ronaldinho"
		respostas_corretas[9] = "C"

		perguntas[10] = "Quantas Libertadores o Santos ganhou (até 2023)?"
		opcoes[10][0] = "A)2"
		opcoes[10][1] = "B)3"
		opcoes[10][2] = "C)4"
		opcoes[10][3] = "D)1"
		respostas_corretas[10] = "B"

		perguntas[11] = "Qual o nome do estádio do Santos?"
		opcoes[11][0] = "A)Pacaembu"
		opcoes[11][1] = "B)Morumbi"
		opcoes[11][2] = "C)Vila Belmiro"
		opcoes[11][3] = "D)Arena Barueri"
		respostas_corretas[11] = "C"
		
		perguntas[12] = "Qual foi o ano do primeiro título da Libertadores do Flamengo?"
		opcoes[12][0] = "A)1980"
		opcoes[12][1] = "B)1981"
		opcoes[12][2] = "C)1992"
		opcoes[12][3] = "D)2009"
		respostas_corretas[12] = "B"
		
		perguntas[13] = "Quem era o técnico do Flamengo no título da Libertadores de 2019?"
		opcoes[13][0] = "A)Tite"
		opcoes[13][1] = "B)Jorge Jesus"
		opcoes[13][2] = "C)Renato Gaúcho"
		opcoes[13][3] = "D)Dorival Júnior"
		respostas_corretas[13] = "B"
		
		perguntas[14] = "Quem é o maior artilheiro da história do Flamengo?"
		opcoes[14][0] = "A)Gabigol"
		opcoes[14][1] = "B)Zico"
		opcoes[14][2] = "C)Adriano"
		opcoes[14][3] = "D)Romário"
		respostas_corretas[14] = "B"
	}

	funcao inicio()
	{
		// Inicializa o quiz
		carregar_quiz()

		// Dados de usuário padrão
		nomes[0] = "lucas"
		senhas[0] = "12345"
		pontuacoes[0] = 0
		total_usuarios = 1

		// Variáveis de controle
		inteiro opcao
		inteiro opcao2
		inteiro indice_logado = -1

		cadeia nomes_ordenados[100]
		inteiro pontuacoes_ordenadas[100]

		faca {
			//Limpar tela
			limpa()

			escreva("-----------------------\n")
			escreva("---Bem vindo ao FutQuiz---\n")
			escreva("-----------------------")


			escreva("\n(1)Logar\n(2)Criar Conta\n(3)Sair\n(4)Ver Pontuações\nOpçao: ")
			leia(opcao)

			escreva("----------------------------\n")

			se(opcao == 1){
				// LOGIN
				faca{
					cadeia nome_digitado
					cadeia senha_digitada
					logico login_sucesso = falso
					opcao2 = 0
	
					escreva("Nome do usuario: ")
					leia(nome_digitado)
	
					escreva("Senha: ")
					leia(senha_digitada)
	
	
					para(inteiro i = 0; i < total_usuarios; i++) {
						se(nome_digitado == nomes[i] e senha_digitada == senhas[i]){
							login_sucesso = verdadeiro
							indice_logado = i
							pare
						}
					}
	
					se(login_sucesso){
						escreva("-------------------\n")
						escreva("Login com sucesso\n")
						escreva("--------------------\n")
	
						// INÍCIO DO QUIZ
						inteiro acertos = 0
						inteiro erradas = 0
						inteiro inicia
	
	
						escreva("Sua pontuação atual é: " + pontuacoes[indice_logado] + "\n")
						escreva("----------------------------\n")
						escreva("Inicia (1)sim (2)não: ")
						leia(inicia)
						escreva("\n----------------------------\n")
	
						se(inicia == 1){
	
							faca{
								
								cadeia resposta
								cadeia resposta_maiuscula = "" 
								inteiro perguntas_feitas = 0
								logico ja_foi_feita[TOTAL_PERGUNTAS]
								inteiro indice_aleatorio = 0 
	
								
								para (inteiro i = 0; i < TOTAL_PERGUNTAS; i++) {
									ja_foi_feita[i] = falso
								}
								
								acertos = 0 
								erradas = 0 
								
								// Loop para fazer todas as perguntas aleatoriamente
								enquanto (perguntas_feitas < TOTAL_PERGUNTAS) {
									
									
									faca {
										
										indice_aleatorio = Util.sorteia(0, TOTAL_PERGUNTAS - 1)
									} enquanto (ja_foi_feita[indice_aleatorio] == verdadeiro)
									
									// Marca a pergunta como feita
									ja_foi_feita[indice_aleatorio] = verdadeiro
									perguntas_feitas++
									
									// Exibe a pergunta (o número exibido é a ordem da rodada)
									escreva(perguntas_feitas + ") " + perguntas[indice_aleatorio] + "\n")
									
									// Exibe as opções
									para (inteiro i = 0; i < 4; i++) {
										escreva(opcoes[indice_aleatorio][i] + "\n")
									}
									
									escreva("R: ")
									leia(resposta)
	
									
									logico acertou = falso
									cadeia resposta_correta = respostas_corretas[indice_aleatorio]
									
									
									se (resposta == resposta_correta) {
									    acertou = verdadeiro 
									} senao se (resposta == "a" e resposta_correta == "A") {
									    acertou = verdadeiro 
									} senao se (resposta == "b" e resposta_correta == "B") {
									    acertou = verdadeiro
									} senao se (resposta == "c" e resposta_correta == "C") {
									    acertou = verdadeiro
									} senao se (resposta == "d" e resposta_correta == "D") {
									    acertou = verdadeiro
									}
									
									se (acertou) {
										acertos ++
									} senao {
										erradas ++
									}
	
									escreva("----------------------------\n")
								}
	
								pontuacoes[indice_logado] = pontuacoes[indice_logado] + acertos
	
								escreva("--------------------\n")
								escreva("--Quiz finalizado!--\n")
								escreva("---------------------\n")
								escreva("Nome do Usuario: " + nomes[indice_logado] + "\n")
								escreva("Acertos na Rodada: ", acertos, "\n")
								escreva("Erros na Rodada: ", erradas, "\n")
								escreva("Pontuação Total: ", pontuacoes[indice_logado], "\n")
								escreva("--------------------\n")
	
								escreva("tentar novamente(1) ou voltar para o menu(2):\nOpcao: ")
								leia(opcao2)
								se(opcao2 == 1){
									opcao = 1
								} senao se(opcao2 == 2){
									opcao2 = 2
								}
	
							}enquanto(opcao2 != 2)
							opcao2 =2
						}senao{
							opcao2  = 2
						}
					} senao {
						escreva("\n----------------------------\n")
						escreva("Usuario ou senha incorretos.\n")
						escreva("----------------------------\n")
	
						escreva("Tentar novamente(1) ou sair(2)\nOpção: ")
						leia(opcao2)
	
						
					}
				}enquanto(opcao2 !=2)
				opcao = 1
				
			} senao se(opcao == 2){
				opcao2 = 1
				faca{
					// CADASTRO
					escreva("-------Criar Conta -------\n")
					escreva("--------------------------\n")
					se(total_usuarios < 100) {
						cadeia novo_nome
						cadeia nova_senha
						logico nome_existe = falso

						escreva("Digite o nome de usuário: ")
						leia(novo_nome)

						para(inteiro i = 0; i < total_usuarios; i++) {
							se(novo_nome == nomes[i]) {
								nome_existe = verdadeiro
								pare
							}
						}

						se(nome_existe) {
							escreva("Este nome de usuário já existe. Tente outro.\n")
							escreva("----------------------------------------------\n")
							escreva("Continuar(1)\nsair(2)\nOpçao: ")
							leia(opcao2)


						} senao {
							escreva("Digite a senha: ")
							leia(nova_senha)

							nomes[total_usuarios] = novo_nome
							senhas[total_usuarios] = nova_senha
							pontuacoes[total_usuarios] = 0

							total_usuarios = total_usuarios + 1

							escreva("--------------------------------------------------\n")
							escreva("Conta criada com sucesso! Você pode logar agora.\n")

							escreva("Voltar para o menu(2): ")
							leia(opcao2)

						}

					} senao {
						escreva("Limite de contas atingido. Não é possível cadastrar mais usuários.\n")
					}
				}enquanto(opcao2 != 2)

			} senao se(opcao == 4){
				// --- PLACAR GERAL ---
				escreva("--------- PLACAR GERAL ---------\n")
				se(total_usuarios == 0) {
					escreva("Nenhum usuário cadastrado.\n")
				} senao {
					escreva("--------------------------------\n")

					//  Copia os dados
					para (inteiro i = 0; i < total_usuarios; i++) {
						nomes_ordenados[i] = nomes[i]
						pontuacoes_ordenadas[i] = pontuacoes[i]
					}

					//  Bubble Sort para ordenar a pontuação decrescentemente
					para (inteiro i = 0; i < total_usuarios - 1; i++) {
						para (inteiro j = 0; j < total_usuarios - i - 1; j++) {
							// Se a pontuação atual
							se (pontuacoes_ordenadas[j] < pontuacoes_ordenadas[j + 1]) {
								// Troca das pontuações
								inteiro temp_p = pontuacoes_ordenadas[j]
								pontuacoes_ordenadas[j] = pontuacoes_ordenadas[j + 1]
								pontuacoes_ordenadas[j + 1] = temp_p

								// Troca dos nomes
								cadeia temp_n = nomes_ordenados[j]
								nomes_ordenados[j] = nomes_ordenados[j + 1]
								nomes_ordenados[j + 1] = temp_n
							}
						}
					}

					// Exibe o placar ordenado
					para(inteiro i = 0; i < total_usuarios; i++) {
						escreva((i + 1) + "º Lugar: " + nomes_ordenados[i] + " | Pontos: " + pontuacoes_ordenadas[i] + "\n")
					}
					escreva("--------------------------------\n")
				}

				escreva("volta pro menu(1)\nSair do jogo(3)\nOpção: ")
				leia(opcao)

			} senao se(opcao == 3){
				// Opção Sair
				escreva("Obrigado por jogar! Saindo...\n")
			} senao{
				escreva("Essa opção não existe. Tente novamente.\n")
			}

		} enquanto (opcao != 3)
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 12; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 11698; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */