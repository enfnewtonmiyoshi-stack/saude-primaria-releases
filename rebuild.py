import base64,gzip,json,hashlib,struct,sys,pathlib
P=pathlib.Path
file,version=sys.argv[1:]
path=P(file)
raw=path.read_bytes()
def sha(b):return hashlib.sha256(b).hexdigest()
patch=json.loads(gzip.decompress(base64.b64decode(P("delta.b64").read_bytes())))
_,size,_,n=struct.unpack('<4I',raw[:16])
header=json.loads(raw[16:16+n])
for k in ['.claude','gep_dados','dados','PROGRESS.md']:
 header['files'].pop(k,None)
def walk(root,prefix=''):
 for name,entry in root['files'].items():
  if 'files' in entry:yield from walk(entry,prefix+name+'/')
  else: yield prefix+name,entry
out=bytearray()
for k,e in walk(header):
 assert not k.lower().endswith(('.db','.sqlite','.bak','licenca.json','.env'))
 pos=8+size+int(e['offset'])
 val=raw[pos:pos+e['size']]
 meta=e['integrity']
 assert sha(val)==meta['hash']
 if k in patch:val=patch.pop(k).encode()
 if k=='package.json':
  pkg=json.loads(val);pkg['version']=version
  val=json.dumps(pkg,indent=2,ensure_ascii=False).encode()
 block=meta['blockSize']
 meta.update(hash=sha(val),blocks=[sha(val[j:j+block]) for j in range(0,len(val),block)])
 e.update(size=len(val),offset=str(len(out)))
 out.extend(val)
assert not patch
head=json.dumps(header,ensure_ascii=False,separators=(',',':')).encode()
pad=(-len(head))%4;s=len(head)+pad+4
z=struct.pack('<4I',4,s+4,s,len(head))+head+bytes(pad)+out
for k,e in walk(json.loads(z[16:16+len(head)])):
 j=12+s+int(e['offset']);assert sha(z[j:j+e['size']])==e['integrity']['hash']
path.write_bytes(z)
print(sha(z))
