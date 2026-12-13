// Static recovery of ADO 2.5 from the exact MDAC installer shipped here.
// Usage: node extrair_ado25.cjs MDAC_TYP.EXE output_directory
// Does not load or execute extracted PE files.
'use strict';
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto');

const u16=(a,o)=>a[o]|a[o+1]<<8,u32=(a,o)=>(a[o]|a[o+1]<<8|a[o+2]<<16|a[o+3]<<24)>>>0;
function cab(a,o=0){if(u32(a,o)!==0x4643534d)throw Error("CAB signature "+o);let f=o+36,flags=u16(a,o+30),fr=0,dr=0;if(flags&4){fr=a[f+2];dr=a[f+3];f+=4+u16(a,f)}if(flags&3)throw Error("spanning cab");let folders=[];for(let i=0;i<u16(a,o+26);i++,f+=8+fr){let p=o+u32(a,f),blocks=[],type=u16(a,f+6);for(let j=0;j<u16(a,f+4);j++){let c=u16(a,p+4),n=u16(a,p+6);blocks.push({data:a.subarray(p+8+dr,p+8+dr+c),n});p+=8+dr+c}folders.push({type,blocks})}let p=o+u32(a,o+16),files=[];for(let i=0;i<u16(a,o+28);i++){let q=p+16,name="";while(a[q])name+=String.fromCharCode(a[q++]);files.push({name,size:u32(a,p),offset:u32(a,p+4),folder:u16(a,p+8)});p=q+1}return {folders,files}}
function lzx(folder){const wb=folder.type>>8,slots=wb===21?50:wb===20?42:2*wb,mainN=256+slots*8,ml=new Uint8Array(mainN),ll=new Uint8Array(249);let R0=1,R1=1,R2=1,typ=0,remain=0,blockLen=0,ip=0,start=0,src=null,outpos=0,intel=0,first=true;const output=new Uint8Array(folder.blocks.reduce((s,b)=>s+b.n,0));let extra=[],posbase=[],p=0;for(let i=0;i<slots;i++){extra[i]=i<4?0:Math.min(17,(i>>1)-1);posbase[i]=p;p+=1<<extra[i]}
function read(n){let v=0;while(n){let w=start+(ip>>>4)*2,off=ip&15,t=Math.min(n,16-off);if(w+1>=src.length)throw Error("bit overrun "+ip+"/"+src.length);let x=src[w]|src[w+1]<<8;v=v*2**t+((x>>>(16-off-t))&((1<<t)-1));ip+=t;n-=t}return v}
function tree(l){let c=new Array(17).fill(0),nx=new Array(17).fill(0),maps=Array.from({length:17},()=>new Map());for(let x of l)if(x)c[x]++;for(let i=1;i<=16;i++)nx[i]=(nx[i-1]+c[i-1])<<1;for(let i=0;i<l.length;i++)if(l[i])maps[l[i]].set(nx[l[i]]++,i);return maps}
function sym(t){let v=0;for(let n=1;n<=16;n++){v=(v<<1)|read(1);let x=t[n].get(v);if(x!==undefined)return x}throw Error("bad Huffman "+outpos)}
function lengths(l,start,end){let pre=new Uint8Array(20);for(let i=0;i<20;i++)pre[i]=read(4);let t=tree(pre);for(let i=start;i<end;){let z=sym(t),n=1,val;if(z===17){n=read(4)+4;val=0}else if(z===18){n=read(5)+20;val=0}else if(z===19){n=read(1)+4;val=(l[i]+17-sym(t))%17}else val=(l[i]+17-z)%17;if(i+n>end)throw Error("len run overflow");l.fill(val,i,i+n);i+=n}}
let mt,lt,at;
for(let frame=0;frame<folder.blocks.length;frame++){src=folder.blocks[frame].data;ip=0;start=0;let end=outpos+folder.blocks[frame].n;if(first){first=false;if(read(1))intel=read(16)*65536+read(16)}while(outpos<end){if(!remain){if(typ===3){start+=ip/8+(blockLen&1);ip=0}typ=read(3);remain=blockLen=read(16)*256+read(8);if(!remain||typ<1||typ>3)throw Error("bad block "+typ+" len "+remain+" at frame "+frame+" out "+outpos+" bit "+ip+" start "+start);if(typ===2){let l=new Uint8Array(8);for(let i=0;i<8;i++)l[i]=read(3);at=tree(l)}if(typ===1||typ===2){lengths(ml,0,256);lengths(ml,256,mainN);mt=tree(ml);lengths(ll,0,249);lt=tree(ll)}else{ip=(ip+16)&~15;let p=start+ip/8;R0=u32(src,p);R1=u32(src,p+4);R2=u32(src,p+8);ip+=96}}
if(typ===3){let n=Math.min(remain,end-outpos);output.set(src.subarray(start+ip/8,start+ip/8+n),outpos);outpos+=n;ip+=n*8;remain-=n;continue}
let x=sym(mt);if(x<256){output[outpos++]=x;remain--;continue}x-=256;let len=x&7,slot=x>>3;if(len===7)len+=sym(lt);len+=2;let off;if(slot===0)off=R0;else if(slot===1){off=R1;R1=R0;R0=off}else if(slot===2){off=R2;R2=R0;R0=off}else{let ex=extra[slot];off=posbase[slot]-2;if(typ===2&&ex>=3){if(ex>3)off+=read(ex-3)*8;off+=sym(at)}else if(ex)off+=read(ex);R2=R1;R1=R0;R0=off}if(off<=0||off>outpos||len>remain||outpos+len>end)throw Error("bad match frame "+frame+" off "+off+" pos "+outpos+" len "+len+" rem "+remain+" end "+end);for(let i=0;i<len;i++){output[outpos]=output[outpos-off];outpos++}remain-=len}
if(start+(typ===3?ip/8:Math.ceil(ip/16)*2)!==src.length&&frame<folder.blocks.length-1)throw Error("frame consumption "+frame+" "+ip+" "+src.length+" type "+typ+" remain "+remain)}
if(intel){let pos=0;for(let b of folder.blocks){let end=pos+b.n;for(let i=pos;i<end-10;i++){if(output[i]!==0xe8)continue;let abs=u32(output,i+1)|0;if(abs>=-i&&abs<intel){let rel=abs>=0?abs-i:abs+intel;for(let k=0;k<4;k++)output[i+1+k]=rel>>>(8*k)}i+=4}pos=end}}
return output}


function mszip(folder){
 const out=new Uint8Array(folder.blocks.reduce((s,b)=>s+b.n,0));let p=0;
 const lb=[3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258],le=[0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0],db=[1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577],de=[0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13];
 function tree(l){let c=Array(16).fill(0),nx=Array(16).fill(0),maps=Array.from({length:16},()=>new Map());for(let x of l)if(x)c[x]++;for(let i=1;i<=15;i++)nx[i]=(nx[i-1]+c[i-1])<<1;for(let i=0;i<l.length;i++)if(l[i])maps[l[i]].set(nx[l[i]]++,i);return maps}
 for(let j=0;j<folder.blocks.length;j++){let {data:a,n}=folder.blocks[j],end=p+n,bit=16;if(a[0]!==67||a[1]!==75)throw Error("no CK "+j);function rd(n){let v=0;for(let i=0;i<n;i++){if(bit>=a.length*8)throw Error("overrun "+j);v|=((a[bit>>3]>>(bit++&7))&1)<<i}return v}
 function sym(t){let v=0;for(let i=1;i<=15;i++){v=v*2+rd(1);let s=t[i].get(v);if(s!==undefined)return s}throw Error("invalid code")}
 let last;do{last=rd(1);let typ=rd(2);if(!typ){bit=(bit+7)&~7;let n=rd(16),inv=rd(16);if((n^inv)!==65535)throw Error("stored length");for(let i=0;i<n;i++)out[p++]=rd(8);continue}
 let l,d;if(typ===1){l=Array.from({length:288},(_,i)=>i<144?8:i<256?9:i<280?7:8);d=Array(32).fill(5)}else if(typ===2){let nl=rd(5)+257,nd=rd(5)+1,nc=rd(4)+4,order=[16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15],cl=Array(19).fill(0);for(let i=0;i<nc;i++)cl[order[i]]=rd(3);let t=tree(cl),all=[];while(all.length<nl+nd){let s=sym(t);if(s<16)all.push(s);else{let n=s===16?rd(2)+3:s===17?rd(3)+3:rd(7)+11,v=s===16?all.at(-1):0;for(let i=0;i<n;i++)all.push(v)}}if(all.length!==nl+nd)throw Error("code lengths");l=all.slice(0,nl);d=all.slice(nl)}else throw Error("block type");
 let lt=tree(l),dt=tree(d);while(true){let s=sym(lt);if(s<256){out[p++]=s;continue}if(s===256)break;let k=s-257,len=lb[k]+rd(le[k]),q=sym(dt),dist=db[q]+rd(de[q]);if(dist>32768||dist>p||p+len>end)throw Error("bad match "+j);for(let i=0;i<len;i++){out[p]=out[p-dist];p++}}
 }while(!last);if(p!==end)throw Error("frame length "+j+" "+p+" "+end);if(Math.ceil(bit/8)!==a.length)throw Error("input length "+j)
 }return out
}

const sha=a=>crypto.createHash('sha256').update(a).digest('hex');
if(process.argv.length!==4)throw Error('Usage: node extrair_ado25.cjs MDAC_TYP.EXE output_directory');
const installer=fs.readFileSync(process.argv[2]);
if(sha(installer)!=='b4893e0fbae52c19e0da0cd699fcf6ce066c91b7c1c12e36095709a32e3af6c0')throw Error('Unsupported original installer');
const outer=cab(installer,67232),decoded=lzx(outer.folders[0]),nested=outer.files.find(x=>x.name==='mdactwo.cab'),inner=cab(decoded,nested.offset),un=mszip(inner.folders[0]);
const f=inner.files.find(x=>x.name==='MSADO15.DLL'),dll=un.slice(f.offset,f.offset+f.size),tlb=dll.slice(390552,390552+68704);
if(dll.length!==487696||sha(dll)!=='754d488ff976343d4dd102b785a4274666c58c837e0bec84ca8f507d47527726'||sha(tlb)!=='527f159c2cb2a749027f19c5d48262e2447218fc09285277291ab3fd2d100410')throw Error('Extracted hash mismatch');
const out=process.argv[3];fs.mkdirSync(out,{recursive:true});
fs.writeFileSync(path.join(out,'MSADO15.DLL'),dll,{flag:'wx'});fs.writeFileSync(path.join(out,'ADODB25.TLB'),tlb,{flag:'wx'});
console.log(JSON.stringify({dll:sha(dll),typelib:sha(tlb)},null,2));
