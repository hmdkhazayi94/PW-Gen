unit Unit1;

interface

uses
  Clipbrd, ufrmHistory,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls,
  Vcl.Samples.Spin;

type
  TForm1 = class(TForm)
    lblLength: TLabel;
    edtPassword: TEdit;
    chkUpper: TCheckBox;
    chkLower: TCheckBox;
    chkDigits: TCheckBox;
    chkSymbols: TCheckBox;
    btnGenerate: TButton;
    btnCopy: TButton;
    btnHistory: TButton;
    btnSave: TButton;
    tmrClearClipboard: TTimer;
    lblStrength: TLabel;
    ProgressBar1: TProgressBar;
    memHistory: TMemo;
    edtLength: TSpinEdit;
    procedure btnGenerateClick(Sender: TObject);
    procedure btnCopyClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnHistoryClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);


  private
    { Private declarations }
    private
    FPasswordHistory: TStringList;
    FLastCopiedPassword: string;  // ← Add this
    // ... other methods ...

   type
  TForm1 = class(TForm)
    // ... existing components ...

   end;



  public
    { Public declarations }
  end;

var
  Form1: TForm1;




implementation
{$R *.dfm}


function EvaluatePasswordStrength(const APass: string): Integer;
var
  HasLower, HasUpper, HasDigit, HasSymbol: Boolean;
  Score : Integer ;
  Min: integer;

begin
  HasLower := False;
  HasUpper := False;
  HasDigit := False;
  HasSymbol := False;

  for var Ch in APass do
  begin
    if Ch in ['a'..'z'] then HasLower := True
    else if Ch in ['A'..'Z'] then HasUpper := True
    else if Ch in ['0'..'9'] then HasDigit := True
    else HasSymbol := True; // Assume non-alphanumeric = symbol
  end;

  Score := 0;
  if HasLower then Inc(Score);
  if HasUpper then Inc(Score);
  if HasDigit then Inc(Score);
  if HasSymbol then Inc(Score);

  // Length bonus
  if Length(APass) >= 12 then
    Inc(Score)
  else if Length(APass) >= 8 then
    Inc(Score, 0); // no bonus, but not penalized

 // Very short passwords are weak regardless
  if Length(APass) < 6 then
    //Score := Min(1, Score);
    Dec(min) ;

  Result := Score; // Range: 0–5 (0=invalid, 1=Weak, 2–3=Medium, 4–5=Strong)


end;


procedure UpdateStrengthIndicator(Strength: Integer);
begin
  case Strength of
    0..1:
      begin
        form1.lblStrength.Color := clRed;
        form1.lblStrength.Caption := 'Weak';
      end;
    2..3:
      begin
        form1.lblStrength.Color := clYellow;
        form1.lblStrength.Caption := 'Medium';
      end;
    4..5:
      begin
        form1.lblStrength.Color := clGreen;
        form1.lblStrength.Caption := 'Strong';
      end;
  else
    begin
      form1.lblStrength.Color := clGray;
      form1.lblStrength.Caption := 'Unknown';
    end;
  end;
end;





procedure TForm1.btnGenerateClick(Sender: TObject);
const
  UpperChars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  LowerChars = 'abcdefghijklmnopqrstuvwxyz';
  DigitChars = '0123456789';
  SymbolChars = '!@#$%^&*()_+-=[]{}|;:,.<>?';
var
  CharSet: string;
  Password: string;
  i, Len: Integer;
  Strength: Integer;
begin
  CharSet := '';
  if chkUpper.Checked then CharSet := CharSet + UpperChars;
  if chkLower.Checked then CharSet := CharSet + LowerChars;
  if chkDigits.Checked then CharSet := CharSet + DigitChars;
  if chkSymbols.Checked then CharSet := CharSet + SymbolChars;

  if CharSet = '' then
  begin
    ShowMessage('Please select at least one character type.');
    Exit;
  end;

  if not TryStrToInt(edtLength.Text, Len) or (Len < 4) then
  begin
    ShowMessage('Password length should be at least 4 for meaningful strength.');
    Exit;
  end;

  Randomize;
  Password := '';
  for i := 1 to Len do
    Password := Password + CharSet[Random(Length(CharSet)) + 1];

  edtPassword.Text := Password;

    // Evaluate and display strength
  Strength := EvaluatePasswordStrength(Password);
  UpdateStrengthIndicator(Strength);

  // Save to history
  FPasswordHistory.Add(FormatDateTime('yyyy-mm-dd hh:nn:ss', Now) + ' : ' + Password);
end;

procedure TForm1.btnHistoryClick(Sender: TObject);
begin
  try
    memHistory.Lines.Assign(FPasswordHistory);
  finally

  end;
end;


procedure TForm1.btnSaveClick(Sender: TObject);
begin
  if edtPassword.Text <> '' then
    begin
      FPasswordHistory.SaveToFile('password_history.txt');
      ShowMessage('Passwords are saved to the file.') ;
    end
  else
    ShowMessage('Please first generate passwords! ')
end;



procedure TForm1.FormCreate(Sender: TObject);
begin
  FPasswordHistory := TStringList.Create;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  FPasswordHistory.Free;
end;

procedure TForm1.btnCopyClick(Sender: TObject);
begin
  if edtPassword.Text <> '' then
  begin
    Clipboard.AsText := edtPassword.Text;
    FLastCopiedPassword := edtPassword.Text; // Remember what we copied
    tmrClearClipboard.Enabled := True;       // Start the 30-second timer
    ShowMessage('Password copied to clipboard! Will be cleared in 30 seconds.');
  end
  else
    ShowMessage('No password to copy.');
end;

end.
