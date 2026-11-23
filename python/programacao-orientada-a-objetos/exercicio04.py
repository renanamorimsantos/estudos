#01 - Crie uma classe chamada Conta bancária, com os parâmetros "títular" e "saldo". O atributo "ativo" deve estar como False por padrão.
class ContaBancaria:
    def __init__(self, titular, saldo):
        self._titular = titular.title()
        self._saldo = saldo
        self._ativo = False

#02 - Crie um método __str__ que retorna uma mensagem com o titular e o saldo da conta. Crie duas instâncias e imprima-as.
    def __str__(self):
        return f"Títular: {self._titular}\nSaldo: R${self._saldo:.2f}\nConta ativa? {self.conta_ativa}\n"

#03 - Crie um método chamado ativar_conta para definir "ativo" como True. Chame-o e imprima o valor de ativo.
    def ativar_conta(self):
        self._ativo = True

    @property
    def conta_ativa(self):
        return "Sim" if self._ativo else "Não"

cliente01 = ContaBancaria("josé da silva", 351.66)
cliente01.ativar_conta()
cliente02 = ContaBancaria("joão do Nascimento", 1052.43)

print(cliente01)
print(cliente02)


