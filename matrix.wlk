object neo{
    method esElegido() =true
    var energia = 100

    method energia(unaEnergia){
        energia=unaEnergia
    }

    method saltar(){
        energia = energia /2
    }
    method vitalidad() = energia /10
}

object morfeo{
    var vitalidad= 8
    var cansado=false

    method esElegido()=false
    
    method vitalidad(unaVitalidad){
        vitalidad=unaVitalidad
    }
    method estaCansado()=cansado

    method saltar(){
        vitalidad=vitalidad -1
        cansado=!cansado
    }
}

object trinity {
  method vitalidad()=0

  method esElegido()=false

  method saltar(){
  }

}

object nave {
   
    var pasajeros = [neo, morfeo, trinity]

    method cuantoPasajerosHay(){
        pasajeros.size()
    }
    method pasajeroConMayorVitalidad(){
        pasajeros.max{pasajero => pasajero.vitalidad() }
    }
    method estaEquilibada(){
        pasajeros.add{pasajero => pasajeros.add{
            otroPasajero => pasajero.vitalidad() <= otroPasajero.vitalidad() * 2
        }
      }
    }

    method estaElElegido(){
        pasajeros.any{pasajero => pasajero.esElegido()}
    }

    method chocar(){
        pasajeros.forEach{pasajero => pasajero.saltar()}
        pasajeros.clear()
    }

    method acelerar(){
        pasajeros.filter{pasajero => !pasajero.esElegido()}.
        forEach{pasajero => pasajero.saltar() }
    }

}