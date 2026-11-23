#Criação da classe "ContaBancária", com "titular", "saldo" e "ativo" False por padrão.
class ContaBancaria:
    def __init__(self, titular, saldo):
        self._titular = titular.title()
        self._saldo = saldo
        self._ativo = False

    #Criação do método __str__ para imprimir o titular, o saldo e o estado da conta.
    def __str__(self):
        return f"Titular: {self._titular}\nSaldo: R${self._saldo:.2f}\nConta ativa? {self.conta_ativa}\n"

    #Criação do método ativar_conta para definir "ativo" como True.
    def ativar_conta(self):
        self._ativo = True

    #A propriedade conta_ativa "traduz" True/False para Sim/Não
    @property
    def conta_ativa(self):
        return "Sim" if self._ativo else "Não"


cliente01 = ContaBancaria("josé da silva", 351.66)
cliente01.ativar_conta()
cliente02 = ContaBancaria("joão do Nascimento", 1052.43)

print(cliente01)
print(cliente02)