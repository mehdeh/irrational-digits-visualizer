unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Imaging.pngimage,
  Vcl.StdCtrls;

  type
     TPoint= record
          x,y:real;
     end;

type

  TForm1 = class(TForm)
    Image1: TImage;
    Button1: TButton;
    Timer1: TTimer;
    Button2: TButton;
    Memo1: TMemo;
    Button3: TButton;
    Button4: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;
  function DirectionMovement(xc,yc,r,alpha:real;i,count:word;clockwise:boolean):TPoint;

var
  Form1: TForm1;
  Centerxc,Centeryc,ScreenWidth,ScreenHeight:Integer;
  CurrentPoint:TPoint;
  Radius:real;
  CountOfIteration:Cardinal;
  num:Integer;
  digits: array of byte;
implementation

{$R *.dfm}

function DirectionMovement(xc,yc,r,alpha:real;i,count:word;clockwise:boolean):TPoint;
var
     Point:TPoint;
     cl:integer;
begin
     if clockwise then cl:=1
     else cl:=-1;
     Point.x:=xc+r*sin(alpha+i*2*pi/count*cl);
     Point.y:=yc+r*cos(alpha+i*2*pi/count*cl);
     Result:=Point;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
     Centerxc    :=Image1.Picture.Width div 2;
     Centeryc    :=Image1.Picture.Height div 2;
     ScreenWidth :=Image1.Picture.Width;
     ScreenHeight:=Image1.Picture.Height;
     CurrentPoint.x:=Centerxc;
     CurrentPoint.y:=Centeryc;
     Radius:=1;
   //  Timer1.Enabled:=true;
     CountOfIteration:=0;
     Randomize;
     num:=0;
     image1.Canvas.Pixels[Centerxc,ScreenHeight-Centeryc]:=RGB(0,0,0);
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
     timer1.Enabled:=false;
     Caption:=IntToStr(CountOfIteration);
     Image1.Picture.SaveToFile('new.bmp');
end;

procedure TForm1.Button3Click(Sender: TObject);
var  len,line,index,i:Integer;
begin
     len:=Memo1.Lines.Count*Memo1.Lines[0].Length;
     SetLength(digits,len);
     index:=0;
     for line := 0 to Memo1.Lines.Count-1 do
     begin
          len:=Memo1.Lines[line].Length;
          for i := 1 to len do
          begin
               digits[index]:=strtoint(Memo1.Lines[line][i]);
               index:=index+1;
          end;
     end;


end;

procedure TForm1.Button4Click(Sender: TObject);
var
     pixelxc,pixelyc:Integer;
begin
     if CountOfIteration>=Length(digits) then Button2.Click;

     num:=digits[CountOfIteration];
  //  num:=(num +1) mod 10;

 //    num:=((Random(9)*Random(9)) mod 9);
// num:=random(10);
  //  num:=(GetTickCount+random(100)) mod 10;
  //  num:= (GetTickCount) mod 100;
   // num:= (num mod 10) ;//+ (num div 10)  ;
   // sleep(num*10);
  //  Caption:=inttostr(num);

   {
     case num of
         0: begin xc:=xc; yc:=yc;  end;
         1: begin xc:=xc+1; yc:=yc-1;  end;
         2: begin xc:=xc; yc:=yc-1;  end;
         3: begin xc:=xc-1; yc:=yc-1;  end;
         4: begin xc:=xc-1; yc:=yc;  end;
         5: begin xc:=xc-1; yc:=yc+1;  end;
         6: begin xc:=xc; yc:=yc+1;  end;
         7: begin xc:=xc+1; yc:=yc+1;  end;
         8: begin xc:=xc+1; yc:=yc;  end;
     end;
    }
     CurrentPoint:=DirectionMovement(CurrentPoint.x,CurrentPoint.y,Radius,0,num,10,true);
     pixelxc:=Round(CurrentPoint.x);
     pixelyc:=ScreenHeight-Round(CurrentPoint.y);
     image1.Canvas.Pixels[pixelxc,pixelyc]:=RGB(0,0,0);
     inc(CountOfIteration );
end;


procedure TForm1.FormClick(Sender: TObject);
begin
     Caption:=Memo1.Lines[1][3];


end;

procedure TForm1.Timer1Timer(Sender: TObject);
var
     pixelxc,pixelyc:Integer;
begin
     if CountOfIteration>=Length(digits) then Button2.Click;

     num:=digits[CountOfIteration];
  //  num:=(num +1) mod 10;

  //   num:=((Random(9)*Random(9)) mod 9);
  //  num:= (GetTickCount) mod 100;
   // num:= (num mod 10) ;//+ (num div 10)  ;
   // sleep(num*10);
  //  Caption:=inttostr(num);

   {
     case num of
         0: begin xc:=xc; yc:=yc;  end;
         1: begin xc:=xc+1; yc:=yc-1;  end;
         2: begin xc:=xc; yc:=yc-1;  end;
         3: begin xc:=xc-1; yc:=yc-1;  end;
         4: begin xc:=xc-1; yc:=yc;  end;
         5: begin xc:=xc-1; yc:=yc+1;  end;
         6: begin xc:=xc; yc:=yc+1;  end;
         7: begin xc:=xc+1; yc:=yc+1;  end;
         8: begin xc:=xc+1; yc:=yc;  end;
     end;
    }
     CurrentPoint:=DirectionMovement(CurrentPoint.x,CurrentPoint.y,Radius,0,num,10,true);
     pixelxc:=Round(CurrentPoint.x);
     pixelyc:=ScreenHeight-Round(CurrentPoint.y);
     image1.Canvas.Pixels[pixelxc,pixelyc]:=RGB(0,0,0);
     inc(CountOfIteration );
end;

end.
