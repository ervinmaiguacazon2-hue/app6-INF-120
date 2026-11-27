unit utexto;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Dialogs;
type

  { Texto }

  Texto = Class
    private
      nom:string;
      f:Text;
      estado:integer;//0=Cerrado,1=Lectura,2=Escritura
    public
      constructor inicializar();
      procedure setNom(nomb:string);
      function getNom():string;
      procedure crear();
      procedure abrir();
      procedure leer(var car:char);
      procedure leerln(var cad:string);
      procedure escribir(car:char);
      procedure escribirln(cad:string);
      function esFin():boolean;
      procedure cerrar();              //CTRL+SHIFT+C
      procedure mezclar(nomA,nomB,nomD:string);
  end;

implementation

{ Texto }

constructor Texto.inicializar();
begin
  nom:='texto.txt';
  estado:=0;//Cerrado
end;

procedure Texto.setNom(nomb: string);
begin
   nom:=nomb;
end;

function Texto.getNom(): string;
begin
   result:=nom;
end;

procedure Texto.crear();
begin
   if(estado=0)then //Cerrado
   begin
       assign(f,nom);
       {$I-}
       rewrite(f);  //CREAR
       {$I+}
       if(IOResult<>0)then
       begin
          showMessage('Error al CREAR archivo TXT...');
          exit;
       end;
       estado:=2;//Escritura
   end
   else
      showMessage('El Archivo TXT se encuentra ABIERTO...');
end;

procedure Texto.abrir();
begin
   if(estado=0)then //Cerrado
   begin
       assign(f,nom);
       {$I-}
       reset(f);  //ABRIR
       {$I+}
       if(IOResult<>0)then
       begin
          showMessage('Error al ABRIR archivo TXT...');
          exit;
       end;
       estado:=1;//Lectura
   end
   else
      showMessage('El Archivo TXT se encuentra ABIERTO...');
end;

procedure Texto.leer(var car: char);
begin
   if(estado<>0)then//Abierto
   begin
     if(estado=1)then//Lectura
         read(f,car)
     else
        showMessage('Archivo esta ABIERTO para Escritura...');
   end
   else
      showMessage('El Archivo esta CERRADO...');
end;

procedure Texto.leerln(var cad: string);
begin
   if(estado<>0)then//Abierto
   begin
     if(estado=1)then//Lectura
         readln(f,cad)
     else
        showMessage('Archivo esta ABIERTO para Escritura...');
   end
   else
      showMessage('El Archivo esta CERRADO...');
end;

procedure Texto.escribir(car: char);
begin
   if(estado<>0)then//Abierto
   begin
      if(estado=2)then //Escritura
         write(f,car)
      else
         showMessage('Archivo esta ABIERTO para Lectura...');
   end
   else
      showMessage('El Archivo esta CERRADO...');
end;

procedure Texto.escribirln(cad: string);
begin
   if(estado<>0)then//Abierto
   begin
      if(estado=2)then //Escritura
         writeln(f,cad)
      else
         showMessage('Archivo esta ABIERTO para Lectura...');
   end
   else
      showMessage('El Archivo esta CERRADO...');
end;

function Texto.esFin(): boolean;
begin
    result:= eof(f);
end;

procedure Texto.cerrar();
begin
   if(estado<>0)then //Abierto
   begin
      close(f);
      estado:=0;//Cerrado
   end
   else
      showMessage('El Archivo se encuentra CERRADO...');
end;

procedure Texto.mezclar(nomA, nomB, nomD: string);
var                         //A + B => D (una despues de la otra)
  fa,fb,fd:Text;
  linea:string;
begin
   if(estado<>0)then
   begin
      showMessage('Cierre el archivo antes de mezclar...');
      exit;
   end;
   if(nomD=nomA)OR(nomD=nomB)then
   begin
      showMessage('El destino debe ser un archivo distinto...');
      exit;
   end;
   assign(fa,nomA);
   {$I-}
   reset(fa);
   {$I+}
   if(IOResult<>0)then
   begin
      showMessage('Error al ABRIR el primer archivo...');
      exit;
   end;
   assign(fb,nomB);
   {$I-}
   reset(fb);
   {$I+}
   if(IOResult<>0)then
   begin
      showMessage('Error al ABRIR el segundo archivo...');
      close(fa);
      exit;
   end;
   assign(fd,nomD);
   {$I-}
   rewrite(fd);
   {$I+}
   if(IOResult<>0)then
   begin
      showMessage('Error al CREAR el archivo destino...');
      close(fa);
      close(fb);
      exit;
   end;
   while(Not eof(fa))do          //primero A
   begin
      readln(fa,linea);
      writeln(fd,linea);
   end;
   while(Not eof(fb))do          //despues B
   begin
      readln(fb,linea);
      writeln(fd,linea);
   end;
   close(fa);
   close(fb);
   close(fd);
   showMessage('Archivos mezclados correctamente...');
end;

end.

