import provincias.*
class Universidad{
    const property provincia
    const property honorarioRecomendado
}
class ProfesionalVinculado{
    const property universidad
    method honorarioPorHora()= universidad.honorarioRecomendado()
    method provinciasParaTrabajar()= [universidad.provincia()]
}
class ProfesionalDelLitoral {
    const property universidad
    method honorarioPorHora()= 3000
    method provinciasParaTrabajar()= [entreRios, santaFe, corrientes]
}
class ProfesionalLibre{
    const property universidad
    const property provinciasParaTrabajar
    const property honorarioPorHora 
}
