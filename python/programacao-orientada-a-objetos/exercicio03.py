class Pessoa:
    
    def __init__(self, nome, idade, profissao):
        self.nome = nome
        self.idade = idade
        self.profissao = profissao

    def __str__(self):
        return f"Nome: {self.nome}\nIdade: {self.idade}\nProfissão: {self.profissao}\n"

    def aniversario(self):
        self.idade += 1

    def saudacao(self):
        self.aniversario()
        return f"Olá, {self.profissao.lower()} {self.nome.title()}. Você faz {self.idade} anos hoje."

pessoa01 = Pessoa("João", 31, "engenheiro")

print(pessoa01)

print(pessoa01.saudacao())