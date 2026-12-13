# Revisão dos formulários visuais e diagnóstico VBGuard

Base de revisão: 1f055b7c027fff6a2194cb3ac679d01ba9f8a5a2. Evidências dos exports em decompiler/02_CODIGO_RECUPERADO: frmFundo.frm 29d275bd921eaaaf7e20d9c846036c3e3a4c25ec; frmImgBola.frm 47b5a115e9e6b6be2bc7e4c620fae3f5ea124473; modVBGuard.bas 1499290c8f23caf28a52dd247a9e64f4748b3ef7. Não houve nova leitura direta dos bytes PE.

| VA | Evidência e limites |
|---|---|
| 00485D00 | 00485D44 Redim; 00485D4D BSTR "Empty"; 00485D54 VT_BSTR; 00485D7C rtcArray; 00485D90/95 move ao global 004DC038. Modelo retorna array sem escrever o global. |
| 00489790 | 004897F5 OnError; 004897FB salta direto a 004899FD (ExitProc). Não há carregamento de imagens no caminho normal. Handler 00489807/15 nomes Form_Load/frmImgBola, chamada 0048982B a 004D89D0; 3 chama Err via slots +1C/+44 (00489905/6C), 4 Resume(-2) 004899E6, 5 Resume(-1) 004899F7, demais epílogo. Modelo apenas despacha, não executa Raise ou Resume. |
| 00489A70 | 00489AB4 Redim; 00489ABD BSTR "Empty"; 00489AC4 VT_BSTR; 00489AEC rtcArray; 00489B00/05 move ao global 004DC038. Igual ao catálogo de frmFundo, não VT_EMPTY. |
| 004D9580 | 004D95D0/004D95DD buffer 255; 004D9619 tamanho 255; 004D9627 GetComputerName; 004D963A conversão Unicode; 004D965B InStr; 004D9664 decrementa; 004D966B Left; retorno BSTR 004D96CD. Sem teste explícito do resultado da API no listing. Modelo recebe buffer sintético já convertido, não consulta máquina. |
| 004D96F0 | 004D9787/004D97AB e 004D9827/004D984B getters +14/+E8, comparação com constante 00418F58, depois Split 004D989C e Split 004D999A (constantes de delimitador 0041B904 e 004230DC). Limites convertidos a I2 em 004D98E0/004D98FB. UpperCase de campo 0 e chave ByRef 4008 em 004D9A06/30; igualdade 004D9A3A; campo 1 copiado em 004D9AAB e laço segue 004D9AD2: última correspondência vence. Modelo recebe texto e delimitadores sintéticos, não resolve getters, constantes ou ABI completa. |

frmFundo declara dois PictureBox e frmImgBola declara um array de controles Image de 1 a 90, com imagens FRX. A geometria e os recursos são do designer; não são evidência de carregamento dinâmico pelo Form_Load. Nenhum FRX foi alterado ou executado.

Cinco recortes parciais; nenhum certificado. O módulo basVisuaisDiagnosticoRecuperado.bas evita WinAPI, SQL, controles reais, acesso a dados do host e mutação global. A suíte TestarVisuaisDiagnostico prevê 16 verificações: arrays, despacho, buffer NUL, caso sem NUL, comparação de chaves, última ocorrência e registro malformado. Os erros 5 e 9 são expectativas VB6, não resultados observados. Próximo: decodificar constantes e confirmar getters de 004D96F0, investigar demais eventos VBGuard e quatro rotinas basRotinasBingo. Não compilar ou executar produção.

