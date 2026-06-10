import profesionales-universidad.*
class Empresa{
    var property honorarioDeReferencia
    const property profesionales = []
    method contratar(unProfesional){
        profesionales.add(unProfesional)
    } 
    method estudiaronEn(unaUniversidad){
        return profesionales.count({profesional=>profesional.universidad()==unaUniversidad})
    }
    method esCaro(unProfesional)= unProfesional.honorarioPorHora()>honorarioDeReferencia
    method profesionalesCaros() {
      return profesionales.filter({profesional=>self.esCaro(profesional)})
    }
    method universidadesFormadoras(){
        return profesionales.map({profesional=>profesional.universidad()}).asSet()       
    }
    method elMasBarato(){
        return profesionales.min({profesional=>profesional.honorarioPorHora()})
    }
    method genteAcotada(){
        return profesionales.all({profesional=>profesional.provinciasParaTrabajar().size()>3})
    }

    method puedeSatisfacerA(unSolicitante){
        return profesionales.any({profesional=> unSolicitante.puedeSerAtendidoPor(profesional)})
    }
}
