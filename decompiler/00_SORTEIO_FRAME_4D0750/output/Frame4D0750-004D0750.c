
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void FUN_004d0750(int ****param_1)

{
  code *pcVar1;
  undefined1 uVar2;
  undefined2 uVar3;
  short sVar4;
  int ****ppppiVar5;
  int ****ppppiVar6;
  int *****pppppiVar7;
  int *piVar8;
  int iVar9;
  int *****pppppiVar10;
  int *****pppppiVar11;
  int *piVar12;
  undefined4 *unaff_FS_OFFSET;
  undefined4 uStack_f4;
  undefined2 auStack_f0 [10];
  int *piStack_dc;
  undefined4 uStack_d8;
  undefined4 uStack_d4;
  undefined4 uStack_d0;
  undefined4 uStack_cc;
  undefined *puStack_c4;
  int ***pppiStack_bc;
  undefined4 uStack_b8;
  int ***pppiStack_b4;
  undefined4 uStack_b0;
  int ***pppiStack_ac;
  int iStack_a8;
  int *piStack_a4;
  int *****pppppiStack_a0;
  int ***pppiStack_9c;
  int *****pppppiStack_98;
  int *****pppppiStack_94;
  int *****pppppiStack_90;
  int *****pppppiStack_8c;
  int *****pppppiStack_88;
  int *****pppppiStack_84;
  int *****pppppiStack_80;
  int *****pppppiStack_7c;
  int *piStack_78;
  int *****pppppiStack_74;
  int *****pppppiStack_70;
  int ***pppiStack_6c;
  int *****pppppiStack_68;
  int *****pppppiStack_64;
  int *****pppppiStack_60;
  int *****pppppiStack_5c;
  int *****pppppiStack_58;
  int *****pppppiStack_54;
  int *****pppppiStack_50;
  int *****pppppiStack_4c;
  int *****pppppiStack_48;
  int *****pppppiStack_44;
  int *****pppppiStack_40;
  int *****pppppiStack_3c;
  int *****pppppiStack_38;
  undefined4 uStack_34;
  undefined4 uStack_24;
  int *****pppppiStack_20;
  int *****pppppiStack_1c;
  int *****pppppiStack_18;
  int *****pppppiStack_14;
  int *****pppppiStack_10;
  int ****ppppiStack_c;
  int *piStack_8;
  
  pppppiStack_20 = (int *****)&UNK_0040c696;
  uStack_24 = (int *****)*unaff_FS_OFFSET;
  *unaff_FS_OFFSET = &uStack_24;
  func_0x0040c690();
  pppppiStack_1c = (int *****)((int)register0x00000010 + -0x30);
  pppppiStack_18 = (int *****)&UNK_0040b790;
  pppppiStack_14 = (int *****)0x0;
  pppppiStack_10 = (int *****)0x0;
  piStack_8 = (int *)0x2;
  uStack_34 = (int *****)0x1;
  pppppiStack_38 = (int *****)0x4d07a4;
  __vbaOnError();
  piStack_8 = (int *)0x4;
  uStack_34 = (int *****)param_1;
  pppppiStack_38 = (int *****)0x4d07ba;
  pppppiStack_38 = (int *****)(*(code *)(*param_1)[0xc3])();
  pppppiStack_3c = (int *****)&pppppiStack_40;
  pppppiStack_40 = (int *****)0x4d07c5;
  ppppiVar5 = (int ****)__vbaObjSet();
  pppppiStack_38 = (int *****)0x0;
  pppppiStack_40 = (int *****)0x4d07df;
  pppppiStack_3c = (int *****)ppppiVar5;
  ppppiVar6 = (int ****)(*(code *)(*ppppiVar5)[0x17])();
  if ((int)ppppiVar6 < 0) {
    pppppiStack_40 = (int *****)0x5c;
    pppppiStack_44 = (int *****)&UNK_0042050c;
    pppppiStack_50 = (int *****)0x4d080b;
    pppppiStack_4c = (int *****)ppppiVar6;
    pppppiStack_48 = (int *****)ppppiVar5;
    __vbaHresultCheckObj();
  }
  pppppiStack_40 = (int *****)0x4d0826;
  __vbaFreeObj();
  piStack_8 = (int *)0x6;
  if (SCARRY2(*(short *)(param_1 + 0x27),1)) {
    pppppiStack_40 = (int *****)0x4d1a83;
    __vbaErrorOverflow();
    pcVar1 = (code *)swi(3);
    (*pcVar1)();
    return;
  }
  *(short *)(param_1 + 0x27) = *(short *)(param_1 + 0x27) + 1;
  piStack_8 = (int *)0x8;
  auStack_f0[0] = 2;
  sVar4 = *(short *)(param_1 + 0x27);
  if (0x5a < (uint)(int)sVar4) {
    pppppiStack_40 = (int *****)0x4d0886;
    __vbaGenerateBoundsError();
  }
  pppiStack_b4 = param_1[0x24] + sVar4;
  pppiStack_bc = (int ***)0x4008;
  pppppiStack_40 = (int *****)auStack_f0;
  pppppiStack_44 = (int *****)&pppiStack_bc;
  pppppiStack_48 = (int *****)&pppppiStack_5c;
  pppppiStack_4c = (int *****)0x4d08c5;
  func_0x004add10();
  pppppiStack_4c = (int *****)&pppppiStack_5c;
  pppppiStack_50 = (int *****)0x4d08cf;
  __vbaStrVarMove();
  pppppiStack_4c = (int *****)0x4d08da;
  __vbaStrMove();
  pppppiStack_4c = (int *****)0x4d08eb;
  __vbaStrCopy();
  pppppiStack_44 = (int *****)0x4d08f4;
  __vbaFreeStr();
  pppppiStack_44 = (int *****)0x4d08fd;
  __vbaFreeVar();
  piStack_8 = (int *)0xa;
  pppppiStack_40 = (int *****)param_1;
  pppppiStack_44 = (int *****)0x4d0913;
  pppppiStack_44 = (int *****)(*(code *)(*param_1)[0xc9])();
  pppppiStack_48 = (int *****)&pppppiStack_40;
  pppppiStack_4c = (int *****)0x4d091e;
  ppppiVar5 = (int ****)__vbaObjSet();
  pppppiStack_44 =
       (int *****)CONCAT22((short)((uint)ppppiVar5 >> 0x10),*(undefined2 *)(param_1 + 0x27));
  pppppiStack_48 = (int *****)0x4d0935;
  __vbaStrI2();
  pppppiStack_44 = (int *****)0x4d0940;
  pppppiStack_44 = (int *****)__vbaStrMove();
  pppppiStack_48 = (int *****)&UNK_00421ea4;
  pppppiStack_4c = (int *****)0x4d094c;
  __vbaStrCat();
  pppppiStack_44 = (int *****)0x4d0957;
  pppppiStack_44 = (int *****)__vbaStrMove();
  pppppiStack_4c = (int *****)0x4d096a;
  pppppiStack_48 = (int *****)ppppiVar5;
  pppppiStack_58 = (int *****)(*(code *)(*ppppiVar5)[0x15])();
  if ((int)pppppiStack_58 < 0) {
    pppppiStack_4c = (int *****)0x54;
    pppppiStack_50 = (int *****)&UNK_00419f6c;
    pppppiStack_5c = (int *****)0x4d0996;
    pppppiStack_54 = (int *****)ppppiVar5;
    __vbaHresultCheckObj();
  }
  pppppiStack_4c = (int *****)&pppppiStack_3c;
  pppppiStack_50 = (int *****)&pppppiStack_38;
  pppppiStack_54 = (int *****)0x2;
  pppppiStack_58 = (int *****)0x4d09b8;
  __vbaFreeStrList();
  pppppiStack_4c = (int *****)0x4d09c4;
  __vbaFreeObj();
  piStack_8 = (int *)0xc;
  pppppiStack_4c = (int *****)param_1;
  pppppiStack_50 = (int *****)0x4d09da;
  pppppiStack_50 = (int *****)(*(code *)(*param_1)[0xca])();
  pppppiStack_54 = (int *****)&pppppiStack_4c;
  pppppiStack_58 = (int *****)0x4d09e5;
  ppppiVar5 = (int ****)__vbaObjSet();
  if (_DAT_004dc16c == (int *)0x0) {
    pppppiStack_50 = (int *****)&DAT_004dc16c;
    pppppiStack_54 = (int *****)&UNK_0040cf40;
    pppppiStack_58 = (int *****)0x4d0a04;
    __vbaNew2();
  }
  pppppiStack_50 = (int *****)_DAT_004dc16c;
  pppppiStack_54 = (int *****)0x4d0a33;
  pppppiStack_54 = (int *****)(**(code **)(*_DAT_004dc16c + 0x2fc))();
  pppppiStack_58 = (int *****)&pppppiStack_40;
  pppppiStack_5c = (int *****)0x4d0a3e;
  pppppiVar7 = (int *****)__vbaObjSet();
  pppppiStack_54 = (int *****)&pppppiStack_44;
  pppppiStack_58 = (int *****)param_1[0x28];
  pppppiStack_5c = (int *****)0x4d0a58;
  __vbaI2Str();
  pppppiStack_38 = (int *****)0x4d0a6b;
  uStack_34 = pppppiVar7;
  ppppiVar6 = (int ****)(*(code *)(*pppppiVar7)[0x10])();
  if ((int)ppppiVar6 < 0) {
    pppppiStack_38 = (int *****)0x40;
    pppppiStack_3c = (int *****)&UNK_00418ae4;
    pppppiStack_48 = (int *****)0x4d0a97;
    pppppiStack_44 = (int *****)ppppiVar6;
    pppppiStack_40 = pppppiVar7;
    __vbaHresultCheckObj();
  }
  pppppiStack_38 = (int *****)&UNK_00421028;
  pppppiStack_3c = pppppiStack_44;
  pppppiStack_40 = (int *****)0x4d0ab8;
  pppppiStack_38 = (int *****)__vbaCastObj();
  pppppiStack_3c = (int *****)&pppppiStack_48;
  pppppiStack_40 = (int *****)0x4d0ac3;
  pppppiStack_38 = (int *****)__vbaObjSet();
  pppppiStack_40 = (int *****)0x4d0ad6;
  pppppiStack_3c = (int *****)ppppiVar5;
  pppppiStack_4c = (int *****)(*(code *)(*ppppiVar5)[0x17])();
  if ((int)pppppiStack_4c < 0) {
    pppppiStack_40 = (int *****)0x5c;
    pppppiStack_44 = (int *****)&UNK_00421038;
    pppppiStack_50 = (int *****)0x4d0b02;
    pppppiStack_48 = (int *****)ppppiVar5;
    __vbaHresultCheckObj();
  }
  pppppiStack_40 = (int *****)&pppppiStack_4c;
  pppppiStack_44 = (int *****)&pppppiStack_48;
  pppppiStack_48 = (int *****)&pppppiStack_44;
  pppppiStack_4c = (int *****)&pppppiStack_40;
  pppppiStack_50 = (int *****)0x4;
  pppppiStack_54 = (int *****)0x4d0b2c;
  __vbaFreeObjList();
  piStack_8 = (int *)0xe;
  pppppiStack_40 = (int *****)param_1[0x28];
  pppppiStack_44 = (int *****)0x4d0b46;
  uVar3 = __vbaI2Str();
  pppiStack_b4 = (int ***)CONCAT22(pppiStack_b4._2_2_,uVar3);
  pppiStack_bc = (int ***)0x2;
  uStack_d4 = 0xffffffff;
  piStack_dc = (int *)0xb;
  pppppiStack_18 = (int *****)0x4d0b75;
  func_0x0040c690();
  pppppiStack_14 = (int *****)pppiStack_bc;
  pppppiStack_10 = (int *****)uStack_b8;
  ppppiStack_c = (int ****)pppiStack_b4;
  piStack_8 = (int *)uStack_b0;
  pppppiStack_18 = (int *****)0x4d0ba4;
  func_0x0040c690();
  pppppiStack_14 = (int *****)piStack_dc;
  pppppiStack_10 = (int *****)uStack_d8;
  ppppiStack_c = (int ****)uStack_d4;
  piStack_8 = (int *)uStack_d0;
  pppppiStack_18 = (int *****)0x2;
  pppppiStack_1c = (int *****)0x60030005;
  pppppiStack_20 = (int *****)param_1;
  uStack_24 = (int *****)0x4d0bdf;
  uStack_24 = (int *****)(*(code *)(*param_1)[0xf4])();
  uStack_24 = (int *****)__vbaObjSet();
  __vbaLateIdCall();
  __vbaFreeObj();
  if (sRam004d0c99 < 5) {
    piStack_8 = (int *)0x12;
    (**(code **)(iRam004d0bfd + 0x330))();
    piStack_8 = (int *)0x4d0c36;
    piVar8 = (int *)__vbaObjSet();
    ppppiStack_c = (int ****)0x4d0c5d;
    piStack_8 = piVar8;
    iVar9 = (**(code **)(*piVar8 + 0x40))();
    if (iVar9 < 0) {
      ppppiStack_c = (int ****)0x40;
      pppppiStack_10 = (int *****)&UNK_00418ae4;
      pppppiStack_1c = (int *****)0x4d0c89;
      pppppiStack_18 = (int *****)iVar9;
      pppppiStack_14 = (int *****)piVar8;
      __vbaHresultCheckObj();
    }
    pppppiVar7 = pppppiStack_44;
    ppppiStack_c = (int ****)pppiRam004d0c9d;
    pppppiStack_10 = pppppiStack_44;
    pppppiStack_14 = (int *****)0x4d0cc0;
    pppppiStack_20 = (int *****)(*(code *)(*pppppiStack_44)[0x15])();
    if ((int)pppppiStack_20 < 0) {
      pppppiStack_14 = (int *****)0x54;
      pppppiStack_18 = (int *****)&UNK_00419f6c;
      pppppiStack_1c = pppppiVar7;
      uStack_24 = (int *****)0x4d0cec;
      __vbaHresultCheckObj();
    }
    pppppiStack_14 = (int *****)&pppppiStack_44;
    pppppiStack_18 = (int *****)&pppppiStack_40;
    pppppiStack_1c = (int *****)0x2;
    pppppiStack_20 = (int *****)0x4d0d0e;
    __vbaFreeObjList();
  }
  else {
    piStack_8 = (int *)0x16;
    (**(code **)(iRam004d0bfd + 0x330))();
    piStack_8 = (int *)0x4d0d37;
    piVar8 = (int *)__vbaObjSet();
    ppppiStack_c = (int ****)0x4d0d55;
    piStack_8 = piVar8;
    iVar9 = (**(code **)(*piVar8 + 0x40))();
    if (iVar9 < 0) {
      ppppiStack_c = (int ****)0x40;
      pppppiStack_10 = (int *****)&UNK_00418ae4;
      pppppiStack_1c = (int *****)0x4d0d81;
      pppppiStack_18 = (int *****)iVar9;
      pppppiStack_14 = (int *****)piVar8;
      __vbaHresultCheckObj();
    }
    pppppiVar7 = pppppiStack_4c;
    ppppiStack_c = (int ****)&iRam004d0bfd;
    pppppiStack_10 = (int *****)0x4d0dab;
    pppppiStack_10 = (int *****)(**(code **)(iRam004d0bfd + 0x330))();
    pppppiStack_14 = (int *****)&pppppiStack_40;
    pppppiStack_18 = (int *****)0x4d0db6;
    piVar8 = (int *)__vbaObjSet();
    pppppiStack_10 = (int *****)&pppppiStack_44;
    pppppiStack_14 = (int *****)0x2;
    pppppiStack_1c = (int *****)0x4d0dd4;
    pppppiStack_18 = (int *****)piVar8;
    iVar9 = (**(code **)(*piVar8 + 0x40))();
    if (iVar9 < 0) {
      pppppiStack_1c = (int *****)0x40;
      pppppiStack_20 = (int *****)&UNK_00418ae4;
      uStack_24 = (int *****)piVar8;
      __vbaHresultCheckObj();
    }
    pppppiStack_1c = (int *****)&pppppiStack_38;
    pppppiStack_20 = pppppiStack_44;
    uStack_24 = (int *****)0x4d0e31;
    iVar9 = (*(code *)(*pppppiStack_44)[0x14])();
    if (iVar9 < 0) {
      uStack_24 = (int *****)0x50;
      uStack_34 = (int *****)0x4d0e5d;
      __vbaHresultCheckObj();
    }
    uStack_24 = pppppiStack_38;
    pppppiVar10 = (int *****)(*(code *)(*pppppiVar7)[0x15])();
    if ((int)pppppiVar10 < 0) {
      uStack_34 = pppppiVar7;
      pppppiStack_3c = (int *****)0x4d0eb1;
      pppppiStack_38 = pppppiVar10;
      __vbaHresultCheckObj();
    }
    __vbaFreeStr();
    uStack_34 = (int *****)&pppppiStack_44;
    pppppiStack_38 = (int *****)&pppppiStack_40;
    pppppiStack_3c = (int *****)0x4;
    pppppiStack_40 = (int *****)0x4d0ee4;
    __vbaFreeObjList();
    piStack_8 = (int *)0x18;
    (**(code **)(iRam004d0bfd + 0x330))();
    uStack_34 = (int *****)&pppppiStack_48;
    pppppiStack_38 = (int *****)0x4d0f08;
    pppppiVar7 = (int *****)__vbaObjSet();
    uStack_34 = (int *****)0x2;
    pppppiStack_3c = (int *****)0x4d0f26;
    pppppiStack_38 = pppppiVar7;
    pppppiVar10 = (int *****)(*(code *)(*pppppiVar7)[0x10])();
    if ((int)pppppiVar10 < 0) {
      pppppiStack_3c = (int *****)0x40;
      pppppiStack_40 = (int *****)&UNK_00418ae4;
      pppppiStack_4c = (int *****)0x4d0f52;
      pppppiStack_48 = pppppiVar10;
      pppppiStack_44 = pppppiVar7;
      __vbaHresultCheckObj();
    }
    pppppiVar7 = pppppiStack_4c;
    pppppiStack_3c = (int *****)&iRam004d0bfd;
    pppppiStack_40 = (int *****)0x4d0f7c;
    pppppiStack_40 = (int *****)(**(code **)(iRam004d0bfd + 0x330))();
    pppppiStack_44 = (int *****)&pppppiStack_40;
    pppppiStack_48 = (int *****)0x4d0f87;
    pppppiVar10 = (int *****)__vbaObjSet();
    pppppiStack_40 = (int *****)&pppppiStack_44;
    pppppiStack_44 = (int *****)0x3;
    pppppiStack_4c = (int *****)0x4d0fa5;
    pppppiStack_48 = pppppiVar10;
    pppppiVar11 = (int *****)(*(code *)(*pppppiVar10)[0x10])();
    if ((int)pppppiVar11 < 0) {
      pppppiStack_4c = (int *****)0x40;
      pppppiStack_50 = (int *****)&UNK_00418ae4;
      pppppiStack_5c = (int *****)0x4d0fd1;
      pppppiStack_58 = pppppiVar11;
      pppppiStack_54 = pppppiVar10;
      __vbaHresultCheckObj();
    }
    pppppiVar10 = pppppiStack_44;
    pppppiStack_4c = (int *****)&pppppiStack_38;
    pppppiStack_50 = pppppiStack_44;
    pppppiStack_54 = (int *****)0x4d1002;
    pppppiVar11 = (int *****)(*(code *)(*pppppiStack_44)[0x14])();
    if ((int)pppppiVar11 < 0) {
      pppppiStack_54 = (int *****)0x50;
      pppppiStack_58 = (int *****)&UNK_00419f6c;
      pppppiStack_5c = pppppiVar10;
      pppppiStack_64 = (int *****)0x4d102e;
      pppppiStack_60 = pppppiVar11;
      __vbaHresultCheckObj();
    }
    pppppiStack_54 = pppppiStack_38;
    pppppiStack_58 = pppppiVar7;
    pppppiStack_5c = (int *****)0x4d1056;
    piVar8 = (int *)(*(code *)(*pppppiVar7)[0x15])();
    if ((int)piVar8 < 0) {
      pppppiStack_5c = (int *****)0x54;
      pppppiStack_60 = (int *****)&UNK_00419f6c;
      pppppiStack_64 = pppppiVar7;
      pppiStack_6c = (int ***)0x4d1082;
      pppppiStack_68 = (int *****)piVar8;
      __vbaHresultCheckObj();
    }
    pppppiStack_5c = (int *****)0x4d109d;
    __vbaFreeStr();
    pppppiStack_5c = (int *****)&pppppiStack_4c;
    pppppiStack_60 = (int *****)&pppppiStack_48;
    pppppiStack_64 = (int *****)&pppppiStack_44;
    pppppiStack_68 = (int *****)&pppppiStack_40;
    pppiStack_6c = (int ***)0x4;
    pppppiStack_70 = (int *****)0x4d10b5;
    __vbaFreeObjList();
    piStack_8 = (int *)0x1a;
    pppppiStack_5c = (int *****)&iRam004d0bfd;
    pppppiStack_60 = (int *****)0x4d10ce;
    pppppiStack_60 = (int *****)(**(code **)(iRam004d0bfd + 0x330))();
    pppppiStack_64 = (int *****)&pppppiStack_48;
    pppppiStack_68 = (int *****)0x4d10d9;
    piVar8 = (int *)__vbaObjSet();
    pppppiStack_60 = (int *****)&pppppiStack_4c;
    pppppiStack_64 = (int *****)0x3;
    pppiStack_6c = (int ***)0x4d10f7;
    pppppiStack_68 = (int *****)piVar8;
    piVar12 = (int *)(**(code **)(*piVar8 + 0x40))();
    if ((int)piVar12 < 0) {
      pppiStack_6c = (int ***)0x40;
      pppppiStack_70 = (int *****)&UNK_00418ae4;
      pppppiStack_7c = (int *****)0x4d1123;
      piStack_78 = piVar12;
      pppppiStack_74 = (int *****)piVar8;
      __vbaHresultCheckObj();
    }
    pppppiVar7 = pppppiStack_4c;
    pppiStack_6c = (int ***)&iRam004d0bfd;
    pppppiStack_70 = (int *****)0x4d114d;
    pppppiStack_70 = (int *****)(**(code **)(iRam004d0bfd + 0x330))();
    pppppiStack_74 = (int *****)&pppppiStack_40;
    piStack_78 = (int *)0x4d1158;
    piVar8 = (int *)__vbaObjSet();
    pppppiStack_70 = (int *****)&pppppiStack_44;
    pppppiStack_74 = (int *****)0x4;
    pppppiStack_7c = (int *****)0x4d1176;
    piStack_78 = piVar8;
    pppppiVar10 = (int *****)(**(code **)(*piVar8 + 0x40))();
    if ((int)pppppiVar10 < 0) {
      pppppiStack_7c = (int *****)0x40;
      pppppiStack_80 = (int *****)&UNK_00418ae4;
      pppppiStack_8c = (int *****)0x4d11a2;
      pppppiStack_88 = pppppiVar10;
      pppppiStack_84 = (int *****)piVar8;
      __vbaHresultCheckObj();
    }
    pppppiVar10 = pppppiStack_44;
    pppppiStack_7c = (int *****)&pppppiStack_38;
    pppppiStack_80 = pppppiStack_44;
    pppppiStack_84 = (int *****)0x4d11d3;
    pppppiVar11 = (int *****)(*(code *)(*pppppiStack_44)[0x14])();
    if ((int)pppppiVar11 < 0) {
      pppppiStack_84 = (int *****)0x50;
      pppppiStack_88 = (int *****)&UNK_00419f6c;
      pppppiStack_8c = pppppiVar10;
      pppppiStack_94 = (int *****)0x4d11ff;
      pppppiStack_90 = pppppiVar11;
      __vbaHresultCheckObj();
    }
    pppppiStack_84 = pppppiStack_38;
    pppppiStack_88 = pppppiVar7;
    pppppiStack_8c = (int *****)0x4d1227;
    piVar8 = (int *)(*(code *)(*pppppiVar7)[0x15])();
    if ((int)piVar8 < 0) {
      pppppiStack_8c = (int *****)0x54;
      pppppiStack_90 = (int *****)&UNK_00419f6c;
      pppppiStack_94 = pppppiVar7;
      pppiStack_9c = (int ***)0x4d1253;
      pppppiStack_98 = (int *****)piVar8;
      __vbaHresultCheckObj();
    }
    pppppiStack_8c = (int *****)0x4d126e;
    __vbaFreeStr();
    pppppiStack_8c = (int *****)&pppppiStack_4c;
    pppppiStack_90 = (int *****)&pppppiStack_48;
    pppppiStack_94 = (int *****)&pppppiStack_44;
    pppppiStack_98 = (int *****)&pppppiStack_40;
    pppiStack_9c = (int ***)0x4;
    pppppiStack_a0 = (int *****)0x4d1286;
    __vbaFreeObjList();
    piStack_8 = (int *)0x1c;
    pppppiStack_8c = (int *****)&iRam004d0bfd;
    pppppiStack_90 = (int *****)0x4d129f;
    pppppiStack_90 = (int *****)(**(code **)(iRam004d0bfd + 0x330))();
    pppppiStack_94 = (int *****)&pppppiStack_40;
    pppppiStack_98 = (int *****)0x4d12aa;
    piVar8 = (int *)__vbaObjSet();
    pppppiStack_90 = (int *****)&pppppiStack_44;
    pppppiStack_94 = (int *****)0x4;
    pppiStack_9c = (int ***)0x4d12c8;
    pppppiStack_98 = (int *****)piVar8;
    iVar9 = (**(code **)(*piVar8 + 0x40))();
    if (iVar9 < 0) {
      pppiStack_9c = (int ***)0x40;
      pppppiStack_a0 = (int *****)&UNK_00418ae4;
      pppiStack_ac = (int ***)0x4d12f4;
      iStack_a8 = iVar9;
      piStack_a4 = piVar8;
      __vbaHresultCheckObj();
    }
    pppppiVar7 = pppppiStack_44;
    pppiStack_9c = pppiRam004d0c9d;
    pppppiStack_a0 = pppppiStack_44;
    piStack_a4 = (int *)0x4d132b;
    pppppiStack_20 = (int *****)(*(code *)(*pppppiStack_44)[0x15])();
    if ((int)pppppiStack_20 < 0) {
      pppppiStack_14 = (int *****)0x54;
      pppppiStack_18 = (int *****)&UNK_00419f6c;
      pppppiStack_1c = pppppiVar7;
      uStack_24 = (int *****)0x4d1357;
      __vbaHresultCheckObj();
    }
    pppppiStack_14 = (int *****)&pppppiStack_44;
    pppppiStack_18 = (int *****)&pppppiStack_40;
    pppppiStack_1c = (int *****)0x2;
    pppppiStack_20 = (int *****)0x4d1379;
    __vbaFreeObjList();
  }
  piStack_8 = (int *)0x21;
  uStack_f4 = (int ***)((uint)uStack_f4._2_2_ << 0x10);
  pppppiStack_14 = (int *****)pppiRam004d0c9d;
  pppppiStack_18 = (int *****)0x4d139c;
  __vbaI2Str();
  uVar2 = __vbaUI1I2();
  auStack_f0[0] = CONCAT11(auStack_f0[0]._1_1_,uVar2);
  piStack_8 = (int *)0x4d13d4;
  func_0x0049ef10();
  piStack_8 = (int *)((int)register0x00000010 + -0x28);
  pppppiStack_10 = (int *****)0x4d13ee;
  ppppiStack_c = (int ****)&uStack_f4;
  (*(code *)uStack_f4[0x1ed])();
  piStack_8 = (int *)0x25;
  pppppiStack_10 = (int *****)0x4d13fb;
  rtcDoEvents();
  piStack_8 = (int *)0x27;
  pppppiStack_14 = (int *****)0x4d1411;
  pppppiStack_10 = (int *****)&uStack_f4;
  pppppiStack_14 = (int *****)(*(code *)uStack_f4[0xcd])();
  pppppiStack_18 = (int *****)&pppppiStack_40;
  pppppiStack_1c = (int *****)0x4d141c;
  piVar8 = (int *)__vbaObjSet();
  pppppiStack_14 = (int *****)&uStack_34;
  pppppiStack_18 = (int *****)0x4d142b;
  func_0x00486ea0();
  pppppiStack_18 = (int *****)0x4d1436;
  pppppiStack_18 = (int *****)__vbaStrMove();
  pppppiStack_20 = (int *****)0x4d1449;
  pppppiStack_1c = (int *****)piVar8;
  iVar9 = (**(code **)(*piVar8 + 0x54))();
  if (iVar9 < 0) {
    pppppiStack_20 = (int *****)0x54;
    uStack_24 = (int *****)&UNK_00419f6c;
    __vbaHresultCheckObj();
  }
  pppppiStack_20 = (int *****)0x4d1490;
  __vbaFreeStr();
  pppppiStack_20 = (int *****)0x4d1499;
  __vbaFreeObj();
  piStack_8 = (int *)0x29;
  uStack_24 = (int *****)0x4d14af;
  pppppiStack_20 = (int *****)&uStack_f4;
  uStack_24 = (int *****)(*(code *)uStack_f4[0xcd])();
  uStack_24 = (int *****)__vbaObjSet();
  pppppiVar7 = (int *****)(**(code **)((int)*uStack_24 + 0x1c8))();
  if ((int)pppppiVar7 < 0) {
    pppppiStack_38 = (int *****)0x4d1504;
    uStack_34 = pppppiVar7;
    __vbaHresultCheckObj();
  }
  __vbaFreeObj();
  piStack_8 = (int *)0x2b;
  pppppiStack_54 = (int *****)func_0x00486ea0();
  pppppiStack_5c = (int *****)0x8;
  uStack_34 = (int *****)0x4d1547;
  rtcUpperCaseVar();
  (*(code *)uStack_f4[0xc4])();
  uStack_34 = (int *****)&pppppiStack_40;
  pppppiStack_38 = (int *****)0x4d1561;
  ppppiVar5 = (int ****)__vbaObjSet();
  puStack_c4 = &UNK_00418f58;
  uStack_cc = 8;
  __vbaVarDup();
  uStack_34 = (int *****)0x4d1598;
  __vbaStrI2();
  __vbaStrMove();
  uStack_34 = (int *****)&UNK_00421ec8;
  pppppiStack_38 = (int *****)0x4d15af;
  pppppiStack_74 = (int *****)__vbaStrCat();
  pppppiStack_7c = (int *****)0x8;
  pppiStack_b4 = (int ***)CONCAT22(pppiStack_b4._2_2_,-(ushort)(0 < (short)&uStack_f4));
  pppiStack_bc = (int ***)0xb;
  uStack_34 = (int *****)&pppppiStack_7c;
  pppppiStack_38 = (int *****)&pppiStack_6c;
  pppppiStack_3c = (int *****)&pppppiStack_8c;
  pppppiStack_40 = (int *****)0x4d15f2;
  uStack_34 = (int *****)__vbaVarCat();
  pppppiStack_38 = (int *****)&pppiStack_bc;
  pppppiStack_3c = (int *****)&pppiStack_ac;
  pppppiStack_40 = (int *****)0x4d1607;
  rtcImmediateIf();
  uStack_34 = (int *****)&pppppiStack_3c;
  pppppiStack_38 = (int *****)0x4d1618;
  sVar4 = __vbaStrVarVal();
  pppppiStack_38 = (int *****)0x4d162b;
  uStack_34 = (int *****)ppppiVar5;
  pppppiStack_44 = (int *****)(*(code *)(*ppppiVar5)[0x15])();
  if ((int)pppppiStack_44 < 0) {
    pppppiStack_38 = (int *****)0x54;
    pppppiStack_3c = (int *****)&UNK_00419f6c;
    pppppiStack_48 = (int *****)0x4d1657;
    pppppiStack_40 = (int *****)ppppiVar5;
    __vbaHresultCheckObj();
  }
  pppppiStack_38 = (int *****)&pppppiStack_3c;
  pppppiStack_3c = (int *****)&pppppiStack_38;
  pppppiStack_40 = (int *****)0x2;
  pppppiStack_44 = (int *****)0x4d1679;
  __vbaFreeStrList();
  pppppiStack_38 = (int *****)0x4d1685;
  __vbaFreeObj();
  pppppiStack_38 = (int *****)&pppiStack_ac;
  pppppiStack_3c = (int *****)&pppiStack_9c;
  pppppiStack_40 = (int *****)&pppppiStack_8c;
  pppppiStack_44 = (int *****)&pppiStack_bc;
  pppppiStack_48 = (int *****)&pppiStack_6c;
  pppppiStack_4c = (int *****)&pppppiStack_7c;
  pppppiStack_50 = (int *****)&pppppiStack_5c;
  pppppiStack_54 = (int *****)0x7;
  pppppiStack_58 = (int *****)0x4d16b5;
  __vbaFreeVarList();
  piStack_8 = (int *)0x2d;
  pppppiStack_3c = (int *****)0x4d16ce;
  pppppiStack_38 = (int *****)&uStack_f4;
  pppppiStack_3c = (int *****)(*(code *)uStack_f4[0xc4])();
  pppppiStack_40 = (int *****)&pppppiStack_40;
  pppppiStack_44 = (int *****)0x4d16d9;
  ppppiVar5 = (int ****)__vbaObjSet();
  pppppiStack_40 = (int *****)0x4d16f4;
  pppppiStack_3c = (int *****)ppppiVar5;
  pppppiVar7 = (int *****)(*(code *)(*ppppiVar5)[0x72])();
  if ((int)pppppiVar7 < 0) {
    pppppiStack_40 = (int *****)0x1c8;
    pppppiStack_44 = (int *****)&UNK_00419f6c;
    pppppiStack_50 = (int *****)0x4d1723;
    pppppiStack_4c = pppppiVar7;
    pppppiStack_48 = (int *****)ppppiVar5;
    __vbaHresultCheckObj();
  }
  pppppiStack_40 = (int *****)0x4d173e;
  __vbaFreeObj();
  pppppiStack_40 = (int *****)&uStack_f4;
  if (sVar4 == 0) {
    piStack_8 = (int *)0x31;
    pppppiStack_44 = (int *****)0x4d1767;
    pppppiStack_44 = (int *****)(*(code *)uStack_f4[0xc3])();
    pppppiStack_48 = (int *****)&pppppiStack_40;
    pppppiStack_4c = (int *****)0x4d1772;
    ppppiVar5 = (int ****)__vbaObjSet();
    pppppiStack_44 = (int *****)0xffffffff;
    pppppiStack_4c = (int *****)0x4d178c;
    pppppiStack_48 = (int *****)ppppiVar5;
    iVar9 = (*(code *)(*ppppiVar5)[0x17])();
    if (iVar9 < 0) {
      pppppiStack_4c = (int *****)0x5c;
      pppppiStack_50 = (int *****)&UNK_0042050c;
      pppppiStack_5c = (int *****)0x4d17b8;
      pppppiStack_58 = (int *****)iVar9;
      pppppiStack_54 = (int *****)ppppiVar5;
      __vbaHresultCheckObj();
    }
    pppppiStack_4c = (int *****)0x4d17d3;
    __vbaFreeObj();
  }
  else {
    piStack_8 = (int *)0x39;
    pppppiStack_44 = (int *****)0x4d17eb;
    (*(code *)uStack_f4[0x1ec])();
  }
  pppppiStack_4c = (int *****)0x4d19fc;
  __vbaExitProc();
  pppppiStack_4c = (int *****)&UNK_004d1a68;
  pppppiStack_50 = (int *****)0x4d1a67;
  __vbaFreeStr();
  return;
}
