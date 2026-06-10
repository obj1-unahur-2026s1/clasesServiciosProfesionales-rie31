
class Persona{
    const provincia
    method puedeSerAtendidoPor(unProfesional)=unProfesional.provinciasParaTrabajar().contains(provincia)
}

class Institucion{
    const universidades
    method puedeSerAtendidoPor(unProfesional)= universidades.any({univ=> unProfesional.universidad()==univ})
}

class Club{
    const provincias
    method puedeSerAtendidoPor(unProfesional)= provincias.any({prov=> unProfesional.provinciasParaTrabajar().contains(prov)})
}
