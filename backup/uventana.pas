unit uventana;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, Menus, StdCtrls, utexto, ucadena;

type

  { TForm1 }

  TForm1 = class(TForm)
    MainMenu1: TMainMenu;
    Memo1: TMemo;
    MenuItem1: TMenuItem;
    MenuItem10: TMenuItem;
    MenuItem13: TMenuItem;
    MenuItem14: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    MenuItem6: TMenuItem;
    MenuItem7: TMenuItem;
    MenuItem8: TMenuItem;
    MenuItem9: TMenuItem;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    Separator1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure MenuItem10Click(Sender: TObject);
    procedure MenuItem12Click(Sender: TObject);
    procedure MenuItem13Click(Sender: TObject);
    procedure MenuItem14Click(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure MenuItem3Click(Sender: TObject);
    procedure MenuItem4Click(Sender: TObject);
    procedure MenuItem5Click(Sender: TObject);
    procedure MenuItem6Click(Sender: TObject);
    procedure MenuItem8Click(Sender: TObject);
    procedure MenuItem9Click(Sender: TObject);
  private
    t:Texto;
    cad:TCadena;
    procedure CargarCadena();
  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }



procedure TForm1.FormCreate(Sender: TObject);
begin
  T:=Texto.inicializar();
end;

procedure TForm1.MenuItem10Click(Sender: TObject);
var                             //Boton Buscar Palabra
  pal:string;
  pos:integer;
begin
   pal:=InputBox('Buscar','Palabra a buscar:','');
   if(pal='')then
      exit;
   CargarCadena();
   pos:=cad.busqPal(pal);
   if(pos<>-1)then
      showMessage('Encontrada en la linea '+IntToStr(cad.lineaDe(pos))+
                  '(aparece '+IntToStr(cad.cantVeces(pal))+' veces)')
   else
      showMessage('La palabra no existe...');
end;

procedure TForm1.MenuItem12Click(Sender: TObject);
begin

end;

procedure TForm1.MenuItem13Click(Sender: TObject);
var                             //Boton Reemplazar Palabra
  po,pr:string;
begin
   po:=InputBox('Reemplazar','Palabra a reemplazar:','');
   if(po='')then
      exit;
   pr:=InputBox('Reemplazar','Reemplazar por:','');
   CargarCadena();
   cad.reemplazarPal(po,pr);
   Memo1.Text:=cad.getTexto();
end;

procedure TForm1.MenuItem14Click(Sender: TObject);
var                             //Boton Mezclar Archivos
  nomA,nomB:string;
begin
   showMessage('Seleccione el PRIMER archivo');
   if(OpenDialog1.execute)then
   begin
      nomA:=OpenDialog1.FileName;
      showMessage('Seleccione el SEGUNDO archivo');
      if(OpenDialog1.execute)then
      begin
         nomB:=OpenDialog1.FileName;
         showMessage('Elija donde guardar el archivo resultante');
         if(SaveDialog1.execute)then
            t.mezclar(nomA,nomB,SaveDialog1.FileName);
      end;
   end;
end;

procedure TForm1.MenuItem2Click(Sender: TObject);
begin
  Memo1.Clear();
end;

procedure TForm1.MenuItem3Click(Sender: TObject);
var                             //Boton ABRIR
  linea:string;
begin
  if(OpenDialog1.execute)then  //Dialogo Abrir
  begin
      T.setNom(OpenDialog1.FileName);
      //T.setNom('../T6E01/misdatos.txt');
      T.abrir();
      Memo1.clear();
      while(Not T.esFin())do
      begin
         T.leerln(linea);
         Memo1.Lines.Add(linea);
      end;
      T.cerrar();
  end;
end;

procedure TForm1.MenuItem4Click(Sender: TObject);
var                             //Boton GUARDAR
  cl:integer;
begin
  T.crear();
  cl:=0;
  while(cl<=Memo1.Lines.Count)do
  begin
     T.escribirln(Memo1.Lines.Strings[cl]);
     cl:=cl+1;
  end;
  T.cerrar();
end;

procedure TForm1.MenuItem5Click(Sender: TObject);
var                             //Boton GUARDAR COMO
  cl:integer;
begin
   if(SaveDialog1.execute)then    //Dialogo Guardar
   begin
      T.setNom(SaveDialog1.FileName);
      //T.setNom('tusdatos.txt');
      T.crear();
      cl:=0;
      while(cl<Memo1.Lines.Count)do
      begin
         T.escribirln(Memo1.Lines.Strings[cl]);
         cl:=cl+1;
      end;
      T.cerrar();
   end;
end;

procedure TForm1.MenuItem6Click(Sender: TObject);
begin
  Close;
end;

procedure TForm1.MenuItem8Click(Sender: TObject);
var                             //Boton Cantidad Palabras
  linea:string;
begin
  cad:=TCadena.crear();
  T.abrir();
  while(Not T.esFin())do
  begin
     T.leerln(linea);
     Cad.addPal(linea);
  end;
  T.cerrar();
  showMessage('La Cantidad de Palabras es : '+IntToStr(cad.cantPal()));
end;

procedure TForm1.MenuItem9Click(Sender: TObject);
begin
 CargarCadena();
 showMessage('La Cantidad de Parrafos es : '+IntToStr(cad.contarParrafos()));
end;

procedure TForm1.CargarCadena();
var                             //Pasa el contenido del Memo a la cadena
  cl:integer;
begin
   if(Assigned(cad))then
      cad.Free;
   cad:=TCadena.crear();
   for cl:=0 to Memo1.Lines.Count-1 do
      cad.addLinea(Memo1.Lines.Strings[cl]);
end;

end.

