(function dartProgram(){function copyProperties(a,b){var t=Object.keys(a)
for(var s=0;s<t.length;s++){var r=t[s]
b[r]=a[r]}}function mixinPropertiesHard(a,b){var t=Object.keys(a)
for(var s=0;s<t.length;s++){var r=t[s]
if(!b.hasOwnProperty(r)){b[r]=a[r]}}}function mixinPropertiesEasy(a,b){Object.assign(b,a)}var z=function(){var t=function(){}
t.prototype={p:{}}
var s=new t()
if(!(Object.getPrototypeOf(s)&&Object.getPrototypeOf(s).p===t.prototype.p))return false
try{if(typeof navigator!="undefined"&&typeof navigator.userAgent=="string"&&navigator.userAgent.indexOf("Chrome/")>=0)return true
if(typeof version=="function"&&version.length==0){var r=version()
if(/^\d+\.\d+\.\d+\.\d+$/.test(r))return true}}catch(q){}return false}()
function inherit(a,b){a.prototype.constructor=a
a.prototype["$i"+a.name]=a
if(b!=null){if(z){Object.setPrototypeOf(a.prototype,b.prototype)
return}var t=Object.create(b.prototype)
copyProperties(a.prototype,t)
a.prototype=t}}function inheritMany(a,b){for(var t=0;t<b.length;t++){inherit(b[t],a)}}function mixinEasy(a,b){mixinPropertiesEasy(b.prototype,a.prototype)
a.prototype.constructor=a}function mixinHard(a,b){mixinPropertiesHard(b.prototype,a.prototype)
a.prototype.constructor=a}function lazy(a,b,c,d){var t=a
a[b]=t
a[c]=function(){if(a[b]===t){a[b]=d()}a[c]=function(){return this[b]}
return a[b]}}function lazyFinal(a,b,c,d){var t=a
a[b]=t
a[c]=function(){if(a[b]===t){var s=d()
if(a[b]!==t){A.fY(b)}a[b]=s}var r=a[b]
a[c]=function(){return r}
return r}}function makeConstList(a,b){if(b!=null)A.n(a,b)
a.$flags=7
return a}function convertToFastObject(a){function t(){}t.prototype=a
new t()
return a}function convertAllToFastObject(a){for(var t=0;t<a.length;++t){convertToFastObject(a[t])}}var y=0
function instanceTearOffGetter(a,b){var t=null
return a?function(c){if(t===null)t=A.cF(b)
return new t(c,this)}:function(){if(t===null)t=A.cF(b)
return new t(this,null)}}function staticTearOffGetter(a){var t=null
return function(){if(t===null)t=A.cF(a).prototype
return t}}var x=0
function tearOffParameters(a,b,c,d,e,f,g,h,i,j){if(typeof h=="number"){h+=x}return{co:a,iS:b,iI:c,rC:d,dV:e,cs:f,fs:g,fT:h,aI:i||0,nDA:j}}function installStaticTearOff(a,b,c,d,e,f,g,h){var t=tearOffParameters(a,true,false,c,d,e,f,g,h,false)
var s=staticTearOffGetter(t)
a[b]=s}function installInstanceTearOff(a,b,c,d,e,f,g,h,i,j){c=!!c
var t=tearOffParameters(a,false,c,d,e,f,g,h,i,!!j)
var s=instanceTearOffGetter(c,t)
a[b]=s}function setOrUpdateInterceptorsByTag(a){var t=v.interceptorsByTag
if(!t){v.interceptorsByTag=a
return}copyProperties(a,t)}function setOrUpdateLeafTags(a){var t=v.leafTags
if(!t){v.leafTags=a
return}copyProperties(a,t)}function updateTypes(a){var t=v.types
var s=t.length
t.push.apply(t,a)
return s}function updateHolder(a,b){copyProperties(b,a)
return a}var hunkHelpers=function(){var t=function(a,b,c,d,e){return function(f,g,h,i){return installInstanceTearOff(f,g,a,b,c,d,[h],i,e,false)}},s=function(a,b,c,d){return function(e,f,g,h){return installStaticTearOff(e,f,a,b,c,[g],h,d)}}
return{inherit:inherit,inheritMany:inheritMany,mixin:mixinEasy,mixinHard:mixinHard,installStaticTearOff:installStaticTearOff,installInstanceTearOff:installInstanceTearOff,_instance_0u:t(0,0,null,["$0"],0),_instance_1u:t(0,1,null,["$1"],0),_instance_2u:t(0,2,null,["$2"],0),_instance_0i:t(1,0,null,["$0"],0),_instance_1i:t(1,1,null,["$1"],0),_instance_2i:t(1,2,null,["$2"],0),_static_0:s(0,null,["$0"],0),_static_1:s(1,null,["$1"],0),_static_2:s(2,null,["$2"],0),makeConstList:makeConstList,lazy:lazy,lazyFinal:lazyFinal,updateHolder:updateHolder,convertToFastObject:convertToFastObject,updateTypes:updateTypes,setOrUpdateInterceptorsByTag:setOrUpdateInterceptorsByTag,setOrUpdateLeafTags:setOrUpdateLeafTags}}()
function initializeDeferredHunk(a){x=v.types.length
a(hunkHelpers,v,w,$)}var J={
eq(a,b){var t=u.V
return J.e0(t.a(a),t.a(b))},
cZ(a){if(a<256)switch(a){case 9:case 10:case 11:case 12:case 13:case 32:case 133:case 160:return!0
default:return!1}switch(a){case 5760:case 8192:case 8193:case 8194:case 8195:case 8196:case 8197:case 8198:case 8199:case 8200:case 8201:case 8202:case 8232:case 8233:case 8239:case 8287:case 12288:case 65279:return!0
default:return!1}},
er(a,b){var t,s
for(t=a.length;b<t;){s=a.charCodeAt(b)
if(s!==32&&s!==13&&!J.cZ(s))break;++b}return b},
es(a,b){var t,s,r
for(t=a.length;b>0;b=s){s=b-1
if(!(s<t))return A.b(a,s)
r=a.charCodeAt(s)
if(r!==32&&r!==13&&!J.cZ(r))break}return b},
ag(a){if(typeof a=="number"){if(Math.floor(a)==a)return J.ay.prototype
return J.bj.prototype}if(typeof a=="string")return J.a7.prototype
if(a==null)return J.az.prototype
if(typeof a=="boolean")return J.bi.prototype
if(Array.isArray(a))return J.i.prototype
if(typeof a=="function")return J.aA.prototype
if(typeof a=="object"){if(a instanceof A.f){return a}else{return J.ap.prototype}}if(!(a instanceof A.f))return J.a1.prototype
return a},
bH(a){if(a==null)return a
if(Array.isArray(a))return J.i.prototype
if(!(a instanceof A.f))return J.a1.prototype
return a},
at(a){if(typeof a=="string")return J.a7.prototype
if(a==null)return a
if(Array.isArray(a))return J.i.prototype
if(!(a instanceof A.f))return J.a1.prototype
return a},
fQ(a){if(typeof a=="number")return J.an.prototype
if(typeof a=="string")return J.a7.prototype
if(a==null)return a
if(!(a instanceof A.f))return J.a1.prototype
return a},
av(a,b){if(a==null)return b==null
if(typeof a!="object")return b!=null&&a===b
return J.ag(a).J(a,b)},
e_(a,b){if(typeof b==="number")if(Array.isArray(a))if(b>>>0===b&&b<a.length)return a[b]
return J.bH(a).l(a,b)},
cM(a,b){return J.bH(a).i(a,b)},
e0(a,b){return J.fQ(a).E(a,b)},
cN(a,b){return J.bH(a).v(a,b)},
bK(a){return J.ag(a).gt(a)},
cO(a){return J.at(a).gq(a)},
e1(a){return J.at(a).gC(a)},
b3(a){return J.bH(a).gp(a)},
b4(a){return J.at(a).gk(a)},
e2(a){return J.ag(a).gI(a)},
aj(a){return J.ag(a).h(a)},
bg:function bg(){},
bi:function bi(){},
az:function az(){},
ap:function ap(){},
Y:function Y(){},
c2:function c2(){},
a1:function a1(){},
aA:function aA(){},
i:function i(a){this.$ti=a},
bh:function bh(){},
bT:function bT(a){this.$ti=a},
a4:function a4(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
an:function an(){},
ay:function ay(){},
bj:function bj(){},
a7:function a7(){}},A={cu:function cu(){},
e9(a,b,c){if(u.O.b(a))return new A.aU(a,b.j("@<0>").D(c).j("aU<1,2>"))
return new A.a5(a,b.j("@<0>").D(c).j("a5<1,2>"))},
dd(a,b){a=a+b&536870911
a=a+((a&524287)<<10)&536870911
return a^a>>>6},
eK(a){a=a+((a&67108863)<<3)&536870911
a^=a>>>11
return a+((a&16383)<<15)&536870911},
cI(a){var t,s
for(t=$.z.length,s=0;s<t;++s)if(a===$.z[s])return!0
return!1},
cY(){return new A.bv("No element")},
a2:function a2(){},
aw:function aw(a,b){this.a=a
this.$ti=b},
a5:function a5(a,b){this.a=a
this.$ti=b},
aU:function aU(a,b){this.a=a
this.$ti=b},
aT:function aT(){},
L:function L(a,b){this.a=a
this.$ti=b},
bn:function bn(a){this.a=a},
c7:function c7(){},
j:function j(){},
P:function P(){},
Q:function Q(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
aI:function aI(a,b,c){this.a=a
this.b=b
this.$ti=c},
b0:function b0(){},
dH(a){var t=A.dG(a)
if(t!=null)return t
return"minified:"+a},
h(a){var t
if(typeof a=="string")return a
if(typeof a=="number"){if(a!==0)return""+a}else if(!0===a)return"true"
else if(!1===a)return"false"
else if(a==null)return"null"
t=J.aj(a)
return t},
aL(a){var t,s=$.d3
if(s==null)s=$.d3=Symbol("identityHashCode")
t=a[s]
if(t==null){t=Math.random()*0x3fffffff|0
a[s]=t}return t},
eA(a,b){var t,s=/^\s*[+-]?((0x[a-f0-9]+)|(\d+)|([a-z0-9]+))\s*$/i.exec(a)
if(s==null)return null
if(3>=s.length)return A.b(s,3)
t=s[3]
if(t!=null)return parseInt(a,10)
if(s[2]!=null)return parseInt(a,16)
return null},
br(a){var t,s,r,q
if(a instanceof A.f)return A.y(A.bI(a),null)
t=J.ag(a)
if(t===B.E||t===B.F||u.o.b(a)){s=B.n(a)
if(s!=="Object"&&s!=="")return s
r=a.constructor
if(typeof r=="function"){q=r.name
if(typeof q=="string"&&q!=="Object"&&q!=="")return q}}return A.y(A.bI(a),null)},
eB(a){var t,s,r
if(typeof a=="number"||A.cD(a))return J.aj(a)
if(typeof a=="string")return JSON.stringify(a)
if(a instanceof A.V)return a.h(0)
t=$.dZ()
for(s=0;s<1;++s){r=t[s].aN(a)
if(r!=null)return r}return"Instance of '"+A.br(a)+"'"},
o(a){var t
if(a<=65535)return String.fromCharCode(a)
if(a<=1114111){t=a-65536
return String.fromCharCode((B.b.a8(t,10)|55296)>>>0,t&1023|56320)}throw A.a(A.a_(a,0,1114111,null,null))},
eC(a,b,c,d,e,f,g,h,i){var t,s,r,q=b-1
if(0<=a&&a<100){a+=400
q-=4800}t=B.b.ae(h,1000)
g+=B.b.N(h-t,1000)
s=i?Date.UTC(a,q,c,d,e,f,g):new Date(a,q,c,d,e,f,g).valueOf()
r=!0
if(!isNaN(s))if(!(s<-864e13))if(!(s>864e13))r=s===864e13&&t!==0
if(r)return null
return s},
x(a){if(a.date===void 0)a.date=new Date(a.a)
return a.date},
bq(a){return a.c?A.x(a).getUTCFullYear()+0:A.x(a).getFullYear()+0},
d8(a){return a.c?A.x(a).getUTCMonth()+1:A.x(a).getMonth()+1},
d4(a){return a.c?A.x(a).getUTCDate()+0:A.x(a).getDate()+0},
d5(a){return a.c?A.x(a).getUTCHours()+0:A.x(a).getHours()+0},
d7(a){return a.c?A.x(a).getUTCMinutes()+0:A.x(a).getMinutes()+0},
d9(a){return a.c?A.x(a).getUTCSeconds()+0:A.x(a).getSeconds()+0},
d6(a){return a.c?A.x(a).getUTCMilliseconds()+0:A.x(a).getMilliseconds()+0},
b(a,b){if(a==null)J.b4(a)
throw A.a(A.cH(a,b))},
cH(a,b){var t,s="index"
if(!A.cE(b))return new A.U(!0,b,s,null)
t=J.b4(a)
if(b<0||b>=t)return A.cs(b,t,a,s)
return A.eD(b,s)},
a(a){return A.r(a,new Error())},
r(a,b){var t
if(a==null)a=new A.aR()
b.dartException=a
t=A.fZ
if("defineProperty" in Object){Object.defineProperty(b,"message",{get:t})
b.name=""}else b.toString=t
return b},
fZ(){return J.aj(this.dartException)},
J(a,b){throw A.r(a,b==null?new Error():b)},
cn(a,b,c){var t
if(b==null)b=0
if(c==null)c=0
t=Error()
A.J(A.ff(a,b,c),t)},
ff(a,b,c){var t,s,r,q,p,o,n,m,l
if(typeof b=="string")t=b
else{s="[]=;add;removeWhere;retainWhere;removeRange;setRange;setInt8;setInt16;setInt32;setUint8;setUint16;setUint32;setFloat32;setFloat64".split(";")
r=s.length
q=b
if(q>r){c=q/r|0
q%=r}t=s[q]}p=typeof c=="string"?c:"modify;remove from;add to".split(";")[c]
o=u.j.b(a)?"list":"ByteData"
n=a.$flags|0
m="a "
if((n&4)!==0)l="constant "
else if((n&2)!==0){l="unmodifiable "
m="an "}else l=(n&1)!==0?"fixed-length ":""
return new A.aS("'"+t+"': Cannot "+p+" "+m+l+o)},
b2(a){throw A.a(A.w(a))},
T(a){var t,s,r,q,p,o
a=A.fW(a.replace(String({}),"$receiver$"))
t=a.match(/\\\$[a-zA-Z]+\\\$/g)
if(t==null)t=A.n([],u.s)
s=t.indexOf("\\$arguments\\$")
r=t.indexOf("\\$argumentsExpr\\$")
q=t.indexOf("\\$expr\\$")
p=t.indexOf("\\$method\\$")
o=t.indexOf("\\$receiver\\$")
return new A.c9(a.replace(new RegExp("\\\\\\$arguments\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$argumentsExpr\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$expr\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$method\\\\\\$","g"),"((?:x|[^x])*)").replace(new RegExp("\\\\\\$receiver\\\\\\$","g"),"((?:x|[^x])*)"),s,r,q,p,o)},
ca(a){return function($expr$){var $argumentsExpr$="$arguments$"
try{$expr$.$method$($argumentsExpr$)}catch(t){return t.message}}(a)},
de(a){return function($expr$){try{$expr$.$method$}catch(t){return t.message}}(a)},
cv(a,b){var t=b==null,s=t?null:b.method
return new A.bl(a,s,t?null:b.receiver)},
co(a){if(a==null)return new A.c0(a)
if(typeof a!=="object")return a
if("dartException" in a)return A.ai(a,a.dartException)
return A.fI(a)},
ai(a,b){if(u.C.b(b))if(b.$thrownJsError==null)b.$thrownJsError=a
return b},
fI(a){var t,s,r,q,p,o,n,m,l,k,j,i,h
if(!("message" in a))return a
t=a.message
if("number" in a&&typeof a.number=="number"){s=a.number
r=s&65535
if((B.b.a8(s,16)&8191)===10)switch(r){case 438:return A.ai(a,A.cv(A.h(t)+" (Error "+r+")",null))
case 445:case 5007:A.h(t)
return A.ai(a,new A.aK())}}if(a instanceof TypeError){q=$.dO()
p=$.dP()
o=$.dQ()
n=$.dR()
m=$.dU()
l=$.dV()
k=$.dT()
$.dS()
j=$.dX()
i=$.dW()
h=q.B(t)
if(h!=null)return A.ai(a,A.cv(A.F(t),h))
else{h=p.B(t)
if(h!=null){h.method="call"
return A.ai(a,A.cv(A.F(t),h))}else if(o.B(t)!=null||n.B(t)!=null||m.B(t)!=null||l.B(t)!=null||k.B(t)!=null||n.B(t)!=null||j.B(t)!=null||i.B(t)!=null){A.F(t)
return A.ai(a,new A.aK())}}return A.ai(a,new A.by(typeof t=="string"?t:""))}if(a instanceof RangeError){if(typeof t=="string"&&t.indexOf("call stack")!==-1)return new A.aQ()
t=function(b){try{return String(b)}catch(g){}return null}(a)
return A.ai(a,new A.U(!1,null,null,typeof t=="string"?t.replace(/^RangeError:\s*/,""):t))}if(typeof InternalError=="function"&&a instanceof InternalError)if(typeof t=="string"&&t==="too much recursion")return new A.aQ()
return a},
cJ(a){if(a==null)return J.bK(a)
if(typeof a=="object")return A.aL(a)
return J.bK(a)},
fK(a){if(typeof a=="number")return B.e.gt(a)
if(a instanceof A.bG)return A.aL(a)
return A.cJ(a)},
fP(a,b){var t,s,r,q=a.length
for(t=0;t<q;t=r){s=t+1
r=s+1
b.A(0,a[t],a[s])}return b},
fo(a,b,c,d,e,f){u.Z.a(a)
switch(A.ar(b)){case 0:return a.$0()
case 1:return a.$1(c)
case 2:return a.$2(c,d)
case 3:return a.$3(c,d,e)
case 4:return a.$4(c,d,e,f)}throw A.a(new A.cc("Unsupported number of arguments for wrapped closure"))},
fL(a,b){var t=a.$identity
if(!!t)return t
t=A.fM(a,b)
a.$identity=t
return t},
fM(a,b){var t
switch(b){case 0:t=a.$0
break
case 1:t=a.$1
break
case 2:t=a.$2
break
case 3:t=a.$3
break
case 4:t=a.$4
break
default:t=null}if(t!=null)return t.bind(a)
return function(c,d,e){return function(f,g,h,i){return e(c,d,f,g,h,i)}}(a,b,A.fo)},
ef(a1){var t,s,r,q,p,o,n,m,l,k,j=a1.co,i=a1.iS,h=a1.iI,g=a1.nDA,f=a1.aI,e=a1.fs,d=a1.cs,c=e[0],b=d[0],a=j[c],a0=a1.fT
a0.toString
t=i?Object.create(new A.bw().constructor.prototype):Object.create(new A.ak(null,null).constructor.prototype)
t.$initialize=t.constructor
s=i?function static_tear_off(){this.$initialize()}:function tear_off(a2,a3){this.$initialize(a2,a3)}
t.constructor=s
s.prototype=t
t.$_name=c
t.$_target=a
r=!i
if(r)q=A.cU(c,a,h,g)
else{t.$static_name=c
q=a}t.$S=A.eb(a0,i,h)
t[b]=q
for(p=q,o=1;o<e.length;++o){n=e[o]
if(typeof n=="string"){m=j[n]
l=n
n=m}else l=""
k=d[o]
if(k!=null){if(r)n=A.cU(l,n,h,g)
t[k]=n}if(o===f)p=n}t.$C=p
t.$R=a1.rC
t.$D=a1.dV
return s},
eb(a,b,c){if(typeof a=="number")return a
if(typeof a=="string"){if(b)throw A.a("Cannot compute signature for static tearoff.")
return function(d,e){return function(){return e(this,d)}}(a,A.e7)}throw A.a("Error in functionType of tearoff")},
ec(a,b,c,d){var t=A.cT
switch(b?-1:a){case 0:return function(e,f){return function(){return f(this)[e]()}}(c,t)
case 1:return function(e,f){return function(g){return f(this)[e](g)}}(c,t)
case 2:return function(e,f){return function(g,h){return f(this)[e](g,h)}}(c,t)
case 3:return function(e,f){return function(g,h,i){return f(this)[e](g,h,i)}}(c,t)
case 4:return function(e,f){return function(g,h,i,j){return f(this)[e](g,h,i,j)}}(c,t)
case 5:return function(e,f){return function(g,h,i,j,k){return f(this)[e](g,h,i,j,k)}}(c,t)
default:return function(e,f){return function(){return e.apply(f(this),arguments)}}(d,t)}},
cU(a,b,c,d){if(c)return A.ee(a,b,d)
return A.ec(b.length,d,a,b)},
ed(a,b,c,d){var t=A.cT,s=A.e8
switch(b?-1:a){case 0:throw A.a(new A.bt("Intercepted function with no arguments."))
case 1:return function(e,f,g){return function(){return f(this)[e](g(this))}}(c,s,t)
case 2:return function(e,f,g){return function(h){return f(this)[e](g(this),h)}}(c,s,t)
case 3:return function(e,f,g){return function(h,i){return f(this)[e](g(this),h,i)}}(c,s,t)
case 4:return function(e,f,g){return function(h,i,j){return f(this)[e](g(this),h,i,j)}}(c,s,t)
case 5:return function(e,f,g){return function(h,i,j,k){return f(this)[e](g(this),h,i,j,k)}}(c,s,t)
case 6:return function(e,f,g){return function(h,i,j,k,l){return f(this)[e](g(this),h,i,j,k,l)}}(c,s,t)
default:return function(e,f,g){return function(){var r=[g(this)]
Array.prototype.push.apply(r,arguments)
return e.apply(f(this),r)}}(d,s,t)}},
ee(a,b,c){var t,s
if($.cR==null)$.cR=A.cQ("interceptor")
if($.cS==null)$.cS=A.cQ("receiver")
t=b.length
s=A.ed(t,c,a,b)
return s},
cF(a){return A.ef(a)},
e7(a,b){return A.ci(v.typeUniverse,A.bI(a.a),b)},
cT(a){return a.a},
e8(a){return a.b},
cQ(a){var t,s,r,q=new A.ak("receiver","interceptor"),p=Object.getOwnPropertyNames(q)
p.$flags=1
t=p
for(p=t.length,s=0;s<p;++s){r=t[s]
if(q[r]===a)return r}throw A.a(A.cP("Field name "+a+" not found."))},
dF(a){return v.getIsolateTag(a)},
fO(a,b){var t=b.length,s=v.rttc[""+t+";"+a]
if(s==null)return null
if(t===0)return s
if(t===s.length)return s.apply(null,b)
return s(b)},
et(a,b,c,d,e,f){var t=b?"m":"",s=c?"":"i",r=d?"u":"",q=e?"s":"",p=function(g,h){try{return new RegExp(g,h)}catch(o){return o}}(a,t+s+r+q+f)
if(p instanceof RegExp)return p
throw A.a(A.be("Illegal RegExp pattern ("+String(p)+")",a))},
fX(a,b,c){var t=a.indexOf(b,c)
return t>=0},
fW(a){if(/[[\]{}()*+?.\\^$|]/.test(a))return a.replace(/[[\]{}()*+?.\\^$|]/g,"\\$&")
return a},
ab:function ab(a,b,c){var _=this
_.a=a
_.b=b
_.c=0
_.d=null
_.$ti=c},
al:function al(){},
W:function W(a,b,c){this.a=a
this.b=b
this.$ti=c},
ax:function ax(a,b){this.a=a
this.$ti=b},
aP:function aP(){},
c9:function c9(a,b,c,d,e,f){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f},
aK:function aK(){},
bl:function bl(a,b,c){this.a=a
this.b=b
this.c=c},
by:function by(a){this.a=a},
c0:function c0(a){this.a=a},
V:function V(){},
b7:function b7(){},
bx:function bx(){},
bw:function bw(){},
ak:function ak(a,b){this.a=a
this.b=b},
bt:function bt(a){this.a=a},
N:function N(a){var _=this
_.a=0
_.f=_.e=_.d=_.c=_.b=null
_.r=0
_.$ti=a},
bX:function bX(a,b){this.a=a
this.b=b
this.c=null},
a8:function a8(a,b){this.a=a
this.$ti=b},
aG:function aG(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=null
_.$ti=d},
aE:function aE(a,b){this.a=a
this.$ti=b},
aF:function aF(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=null
_.$ti=d},
aB:function aB(a){var _=this
_.a=0
_.f=_.e=_.d=_.c=_.b=null
_.r=0
_.$ti=a},
bk:function bk(a,b){var _=this
_.a=a
_.b=b
_.e=_.d=_.c=null},
cg:function cg(a){this.b=a},
cx(a,b){var t=b.c
return t==null?b.c=A.aZ(a,"cX",[b.x]):t},
db(a){var t=a.w
if(t===6||t===7)return A.db(a.x)
return t===11||t===12},
eI(a){return a.as},
b1(a){return A.ch(v.typeUniverse,a,!1)},
ae(a0,a1,a2,a3){var t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a=a1.w
switch(a){case 5:case 1:case 2:case 3:case 4:return a1
case 6:t=a1.x
s=A.ae(a0,t,a2,a3)
if(s===t)return a1
return A.dm(a0,s,!0)
case 7:t=a1.x
s=A.ae(a0,t,a2,a3)
if(s===t)return a1
return A.dl(a0,s,!0)
case 8:r=a1.y
q=A.as(a0,r,a2,a3)
if(q===r)return a1
return A.aZ(a0,a1.x,q)
case 9:p=a1.x
o=A.ae(a0,p,a2,a3)
n=a1.y
m=A.as(a0,n,a2,a3)
if(o===p&&m===n)return a1
return A.cA(a0,o,m)
case 10:l=a1.x
k=a1.y
j=A.as(a0,k,a2,a3)
if(j===k)return a1
return A.dn(a0,l,j)
case 11:i=a1.x
h=A.ae(a0,i,a2,a3)
g=a1.y
f=A.fF(a0,g,a2,a3)
if(h===i&&f===g)return a1
return A.dk(a0,h,f)
case 12:e=a1.y
a3+=e.length
d=A.as(a0,e,a2,a3)
p=a1.x
o=A.ae(a0,p,a2,a3)
if(d===e&&o===p)return a1
return A.cB(a0,o,d,!0)
case 13:c=a1.x
if(c<a3)return a1
b=a2[c-a3]
if(b==null)return a1
return b
default:throw A.a(A.b6("Attempted to substitute unexpected RTI kind "+a))}},
as(a,b,c,d){var t,s,r,q,p=b.length,o=A.cj(p)
for(t=!1,s=0;s<p;++s){r=b[s]
q=A.ae(a,r,c,d)
if(q!==r)t=!0
o[s]=q}return t?o:b},
fG(a,b,c,d){var t,s,r,q,p,o,n=b.length,m=A.cj(n)
for(t=!1,s=0;s<n;s+=3){r=b[s]
q=b[s+1]
p=b[s+2]
o=A.ae(a,p,c,d)
if(o!==p)t=!0
m.splice(s,3,r,q,o)}return t?m:b},
fF(a,b,c,d){var t,s=b.a,r=A.as(a,s,c,d),q=b.b,p=A.as(a,q,c,d),o=b.c,n=A.fG(a,o,c,d)
if(r===s&&p===q&&n===o)return b
t=new A.bB()
t.a=r
t.b=p
t.c=n
return t},
n(a,b){a[v.arrayRti]=b
return a},
dE(a){var t=a.$S
if(t!=null){if(typeof t=="number")return A.fS(t)
return a.$S()}return null},
fT(a,b){var t
if(A.db(b))if(a instanceof A.V){t=A.dE(a)
if(t!=null)return t}return A.bI(a)},
bI(a){if(a instanceof A.f)return A.l(a)
if(Array.isArray(a))return A.H(a)
return A.cC(J.ag(a))},
H(a){var t=a[v.arrayRti],s=u.b
if(t==null)return s
if(t.constructor!==s.constructor)return s
return t},
l(a){var t=a.$ti
return t!=null?t:A.cC(a)},
cC(a){var t=a.constructor,s=t.$ccache
if(s!=null)return s
return A.fm(a,t)},
fm(a,b){var t=a instanceof A.V?Object.getPrototypeOf(Object.getPrototypeOf(a)).constructor:b,s=A.f2(v.typeUniverse,t.name)
b.$ccache=s
return s},
fS(a){var t,s=v.types,r=s[a]
if(typeof r=="string"){t=A.ch(v.typeUniverse,r,!1)
s[a]=t
return t}return r},
fR(a){return A.af(A.l(a))},
fE(a){var t=a instanceof A.V?A.dE(a):null
if(t!=null)return t
if(u.R.b(a))return J.e2(a).a
if(Array.isArray(a))return A.H(a)
return A.bI(a)},
af(a){var t=a.r
return t==null?a.r=new A.bG(a):t},
h_(a){return A.af(A.ch(v.typeUniverse,a,!1))},
fl(a){var t=this
t.b=A.fD(t)
return t.b(a)},
fD(a){var t,s,r,q,p
if(a===u.K)return A.fu
if(A.ah(a))return A.fy
t=a.w
if(t===6)return A.fj
if(t===1)return A.dA
if(t===7)return A.fp
s=A.fC(a)
if(s!=null)return s
if(t===8){r=a.x
if(a.y.every(A.ah)){a.f="$i"+r
if(r==="O")return A.fs
if(a===u.m)return A.fr
return A.fx}}else if(t===10){q=A.fO(a.x,a.y)
p=q==null?A.dA:q
return p==null?A.du(p):p}return A.fh},
fC(a){if(a.w===8){if(a===u.S)return A.cE
if(a===u.i||a===u.H)return A.ft
if(a===u.N)return A.fw
if(a===u.y)return A.cD}return null},
fk(a){var t=this,s=A.fg
if(A.ah(t))s=A.fa
else if(t===u.K)s=A.du
else if(A.au(t)){s=A.fi
if(t===u.B)s=A.f7
else if(t===u.v)s=A.dv
else if(t===u.u)s=A.f5
else if(t===u.E)s=A.dt
else if(t===u.I)s=A.f6
else if(t===u.A)s=A.f9}else if(t===u.S)s=A.ar
else if(t===u.N)s=A.F
else if(t===u.y)s=A.f4
else if(t===u.H)s=A.ck
else if(t===u.i)s=A.ds
else if(t===u.m)s=A.f8
t.a=s
return t.a(a)},
fh(a){var t=this
if(a==null)return A.au(t)
return A.fU(v.typeUniverse,A.fT(a,t),t)},
fj(a){if(a==null)return!0
return this.x.b(a)},
fx(a){var t,s=this
if(a==null)return A.au(s)
t=s.f
if(a instanceof A.f)return!!a[t]
return!!J.ag(a)[t]},
fs(a){var t,s=this
if(a==null)return A.au(s)
if(typeof a!="object")return!1
if(Array.isArray(a))return!0
t=s.f
if(a instanceof A.f)return!!a[t]
return!!J.ag(a)[t]},
fr(a){var t=this
if(a==null)return!1
if(typeof a=="object"){if(a instanceof A.f)return!!a[t.f]
return!0}if(typeof a=="function")return!0
return!1},
dz(a){if(typeof a=="object"){if(a instanceof A.f)return u.m.b(a)
return!0}if(typeof a=="function")return!0
return!1},
fg(a){var t=this
if(a==null){if(A.au(t))return a}else if(t.b(a))return a
throw A.r(A.dw(a,t),new Error())},
fi(a){var t=this
if(a==null||t.b(a))return a
throw A.r(A.dw(a,t),new Error())},
dw(a,b){return new A.aX("TypeError: "+A.dg(a,A.y(b,null)))},
dg(a,b){return A.bc(a)+": type '"+A.y(A.fE(a),null)+"' is not a subtype of type '"+b+"'"},
E(a,b){return new A.aX("TypeError: "+A.dg(a,b))},
fp(a){var t=this
return t.x.b(a)||A.cx(v.typeUniverse,t).b(a)},
fu(a){return a!=null},
du(a){if(a!=null)return a
throw A.r(A.E(a,"Object"),new Error())},
fy(a){return!0},
fa(a){return a},
dA(a){return!1},
cD(a){return!0===a||!1===a},
f4(a){if(!0===a)return!0
if(!1===a)return!1
throw A.r(A.E(a,"bool"),new Error())},
f5(a){if(!0===a)return!0
if(!1===a)return!1
if(a==null)return a
throw A.r(A.E(a,"bool?"),new Error())},
ds(a){if(typeof a=="number")return a
throw A.r(A.E(a,"double"),new Error())},
f6(a){if(typeof a=="number")return a
if(a==null)return a
throw A.r(A.E(a,"double?"),new Error())},
cE(a){return typeof a=="number"&&Math.floor(a)===a},
ar(a){if(typeof a=="number"&&Math.floor(a)===a)return a
throw A.r(A.E(a,"int"),new Error())},
f7(a){if(typeof a=="number"&&Math.floor(a)===a)return a
if(a==null)return a
throw A.r(A.E(a,"int?"),new Error())},
ft(a){return typeof a=="number"},
ck(a){if(typeof a=="number")return a
throw A.r(A.E(a,"num"),new Error())},
dt(a){if(typeof a=="number")return a
if(a==null)return a
throw A.r(A.E(a,"num?"),new Error())},
fw(a){return typeof a=="string"},
F(a){if(typeof a=="string")return a
throw A.r(A.E(a,"String"),new Error())},
dv(a){if(typeof a=="string")return a
if(a==null)return a
throw A.r(A.E(a,"String?"),new Error())},
f8(a){if(A.dz(a))return a
throw A.r(A.E(a,"JSObject"),new Error())},
f9(a){if(a==null)return a
if(A.dz(a))return a
throw A.r(A.E(a,"JSObject?"),new Error())},
dC(a,b){var t,s,r
for(t="",s="",r=0;r<a.length;++r,s=", ")t+=s+A.y(a[r],b)
return t},
fB(a,b){var t,s,r,q,p,o,n=a.x,m=a.y
if(""===n)return"("+A.dC(m,b)+")"
t=m.length
s=n.split(",")
r=s.length-t
for(q="(",p="",o=0;o<t;++o,p=", "){q+=p
if(r===0)q+="{"
q+=A.y(m[o],b)
if(r>=0)q+=" "+s[r];++r}return q+"})"},
dx(a2,a3,a4){var t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0=", ",a1=null
if(a4!=null){t=a4.length
if(a3==null)a3=A.n([],u.s)
else a1=a3.length
s=a3.length
for(r=t;r>0;--r)B.a.i(a3,"T"+(s+r))
for(q=u.X,p="<",o="",r=0;r<t;++r,o=a0){n=a3.length
m=n-1-r
if(!(m>=0))return A.b(a3,m)
p=p+o+a3[m]
l=a4[r]
k=l.w
if(!(k===2||k===3||k===4||k===5||l===q))p+=" extends "+A.y(l,a3)}p+=">"}else p=""
q=a2.x
j=a2.y
i=j.a
h=i.length
g=j.b
f=g.length
e=j.c
d=e.length
c=A.y(q,a3)
for(b="",a="",r=0;r<h;++r,a=a0)b+=a+A.y(i[r],a3)
if(f>0){b+=a+"["
for(a="",r=0;r<f;++r,a=a0)b+=a+A.y(g[r],a3)
b+="]"}if(d>0){b+=a+"{"
for(a="",r=0;r<d;r+=3,a=a0){b+=a
if(e[r+1])b+="required "
b+=A.y(e[r+2],a3)+" "+e[r]}b+="}"}if(a1!=null){a3.toString
a3.length=a1}return p+"("+b+") => "+c},
y(a,b){var t,s,r,q,p,o,n,m=a.w
if(m===5)return"erased"
if(m===2)return"dynamic"
if(m===3)return"void"
if(m===1)return"Never"
if(m===4)return"any"
if(m===6){t=a.x
s=A.y(t,b)
r=t.w
return(r===11||r===12?"("+s+")":s)+"?"}if(m===7)return"FutureOr<"+A.y(a.x,b)+">"
if(m===8){q=A.fH(a.x)
p=a.y
return p.length>0?q+("<"+A.dC(p,b)+">"):q}if(m===10)return A.fB(a,b)
if(m===11)return A.dx(a,b,null)
if(m===12)return A.dx(a.x,b,a.y)
if(m===13){o=a.x
n=b.length
o=n-1-o
if(!(o>=0&&o<n))return A.b(b,o)
return b[o]}return"?"},
fH(a){var t=A.dG(a)
if(t!=null)return t
return"minified:"+a},
f3(a,b){var t=a.tR[b]
while(typeof t=="string")t=a.tR[t]
return t},
f2(a,b){var t,s,r,q,p,o=a.eT,n=o[b]
if(n==null)return A.ch(a,b,!1)
else if(typeof n=="number"){t=n
s=A.b_(a,5,"#")
r=A.cj(t)
for(q=0;q<t;++q)r[q]=s
p=A.aZ(a,b,r)
o[b]=p
return p}else return n},
f0(a,b){return A.dq(a.tR,b)},
f_(a,b){return A.dq(a.eT,b)},
ch(a,b,c){var t,s=a.eC,r=s.get(b)
if(r!=null)return r
t=A.dp(a,null,b,!1)
s.set(b,t)
return t},
ci(a,b,c){var t,s,r=b.z
if(r==null)r=b.z=new Map()
t=r.get(c)
if(t!=null)return t
s=A.dp(a,b,c,!0)
r.set(c,s)
return s},
f1(a,b,c){var t,s,r,q=b.Q
if(q==null)q=b.Q=new Map()
t=c.as
s=q.get(t)
if(s!=null)return s
r=A.cA(a,b,c.w===9?c.y:[c])
q.set(t,r)
return r},
dp(a,b,c,d){return A.eT(A.eN(a,b,c,d))},
a3(a,b){b.a=A.fk
b.b=A.fl
return b},
b_(a,b,c){var t,s,r=a.eC.get(c)
if(r!=null)return r
t=new A.G(null,null)
t.w=b
t.as=c
s=A.a3(a,t)
a.eC.set(c,s)
return s},
dm(a,b,c){var t,s=b.as+"?",r=a.eC.get(s)
if(r!=null)return r
t=A.eY(a,b,s,c)
a.eC.set(s,t)
return t},
eY(a,b,c,d){var t,s,r
if(d){t=b.w
s=!0
if(!A.ah(b))if(!(b===u.P||b===u.T))if(t!==6)s=t===7&&A.au(b.x)
if(s)return b
else if(t===1)return u.P}r=new A.G(null,null)
r.w=6
r.x=b
r.as=c
return A.a3(a,r)},
dl(a,b,c){var t,s=b.as+"/",r=a.eC.get(s)
if(r!=null)return r
t=A.eW(a,b,s,c)
a.eC.set(s,t)
return t},
eW(a,b,c,d){var t,s
if(d){t=b.w
if(A.ah(b)||b===u.K)return b
else if(t===1)return A.aZ(a,"cX",[b])
else if(b===u.P||b===u.T)return u.l}s=new A.G(null,null)
s.w=7
s.x=b
s.as=c
return A.a3(a,s)},
eZ(a,b){var t,s,r=""+b+"^",q=a.eC.get(r)
if(q!=null)return q
t=new A.G(null,null)
t.w=13
t.x=b
t.as=r
s=A.a3(a,t)
a.eC.set(r,s)
return s},
aY(a){var t,s,r,q=a.length
for(t="",s="",r=0;r<q;++r,s=",")t+=s+a[r].as
return t},
eV(a){var t,s,r,q,p,o=a.length
for(t="",s="",r=0;r<o;r+=3,s=","){q=a[r]
p=a[r+1]?"!":":"
t+=s+q+p+a[r+2].as}return t},
aZ(a,b,c){var t,s,r,q=b
if(c.length>0)q+="<"+A.aY(c)+">"
t=a.eC.get(q)
if(t!=null)return t
s=new A.G(null,null)
s.w=8
s.x=b
s.y=c
if(c.length>0)s.c=c[0]
s.as=q
r=A.a3(a,s)
a.eC.set(q,r)
return r},
cA(a,b,c){var t,s,r,q,p,o
if(b.w===9){t=b.x
s=b.y.concat(c)}else{s=c
t=b}r=t.as+(";<"+A.aY(s)+">")
q=a.eC.get(r)
if(q!=null)return q
p=new A.G(null,null)
p.w=9
p.x=t
p.y=s
p.as=r
o=A.a3(a,p)
a.eC.set(r,o)
return o},
dn(a,b,c){var t,s,r="+"+(b+"("+A.aY(c)+")"),q=a.eC.get(r)
if(q!=null)return q
t=new A.G(null,null)
t.w=10
t.x=b
t.y=c
t.as=r
s=A.a3(a,t)
a.eC.set(r,s)
return s},
dk(a,b,c){var t,s,r,q,p,o=b.as,n=c.a,m=n.length,l=c.b,k=l.length,j=c.c,i=j.length,h="("+A.aY(n)
if(k>0){t=m>0?",":""
h+=t+"["+A.aY(l)+"]"}if(i>0){t=m>0?",":""
h+=t+"{"+A.eV(j)+"}"}s=o+(h+")")
r=a.eC.get(s)
if(r!=null)return r
q=new A.G(null,null)
q.w=11
q.x=b
q.y=c
q.as=s
p=A.a3(a,q)
a.eC.set(s,p)
return p},
cB(a,b,c,d){var t,s=b.as+("<"+A.aY(c)+">"),r=a.eC.get(s)
if(r!=null)return r
t=A.eX(a,b,c,s,d)
a.eC.set(s,t)
return t},
eX(a,b,c,d,e){var t,s,r,q,p,o,n,m
if(e){t=c.length
s=A.cj(t)
for(r=0,q=0;q<t;++q){p=c[q]
if(p.w===1){s[q]=p;++r}}if(r>0){o=A.ae(a,b,s,0)
n=A.as(a,c,s,0)
return A.cB(a,o,n,c!==n)}}m=new A.G(null,null)
m.w=12
m.x=b
m.y=c
m.as=d
return A.a3(a,m)},
eN(a,b,c,d){return{u:a,e:b,r:c,s:[],p:0,n:d}},
eT(a){var t,s,r,q,p,o,n,m=a.r,l=a.s
for(t=m.length,s=0;s<t;){r=m.charCodeAt(s)
if(r>=48&&r<=57)s=A.eP(s+1,r,m,l)
else if((((r|32)>>>0)-97&65535)<26||r===95||r===36||r===124)s=A.di(a,s,m,l,!1)
else if(r===46)s=A.di(a,s,m,l,!0)
else{++s
switch(r){case 44:break
case 58:l.push(!1)
break
case 33:l.push(!0)
break
case 59:l.push(A.ad(a.u,a.e,l.pop()))
break
case 94:l.push(A.eZ(a.u,l.pop()))
break
case 35:l.push(A.b_(a.u,5,"#"))
break
case 64:l.push(A.b_(a.u,2,"@"))
break
case 126:l.push(A.b_(a.u,3,"~"))
break
case 60:l.push(a.p)
a.p=l.length
break
case 62:A.eR(a,l)
break
case 38:A.eQ(a,l)
break
case 63:q=a.u
l.push(A.dm(q,A.ad(q,a.e,l.pop()),a.n))
break
case 47:q=a.u
l.push(A.dl(q,A.ad(q,a.e,l.pop()),a.n))
break
case 40:l.push(-3)
l.push(a.p)
a.p=l.length
break
case 41:A.eO(a,l)
break
case 91:l.push(a.p)
a.p=l.length
break
case 93:p=l.splice(a.p)
A.dj(a.u,a.e,p)
a.p=l.pop()
l.push(p)
l.push(-1)
break
case 123:l.push(a.p)
a.p=l.length
break
case 125:p=l.splice(a.p)
A.eU(a.u,a.e,p)
a.p=l.pop()
l.push(p)
l.push(-2)
break
case 43:o=m.indexOf("(",s)
l.push(m.substring(s,o))
l.push(-4)
l.push(a.p)
a.p=l.length
s=o+1
break
default:throw"Bad character "+r}}}n=l.pop()
return A.ad(a.u,a.e,n)},
eP(a,b,c,d){var t,s,r=b-48
for(t=c.length;a<t;++a){s=c.charCodeAt(a)
if(!(s>=48&&s<=57))break
r=r*10+(s-48)}d.push(r)
return a},
di(a,b,c,d,e){var t,s,r,q,p,o,n=b+1
for(t=c.length;n<t;++n){s=c.charCodeAt(n)
if(s===46){if(e)break
e=!0}else{if(!((((s|32)>>>0)-97&65535)<26||s===95||s===36||s===124))r=s>=48&&s<=57
else r=!0
if(!r)break}}q=c.substring(b,n)
if(e){t=a.u
p=a.e
if(p.w===9)p=p.x
o=A.f3(t,p.x)[q]
if(o==null)A.J('No "'+q+'" in "'+A.eI(p)+'"')
d.push(A.ci(t,p,o))}else d.push(q)
return n},
eR(a,b){var t,s=a.u,r=A.dh(a,b),q=b.pop()
if(typeof q=="string")b.push(A.aZ(s,q,r))
else{t=A.ad(s,a.e,q)
switch(t.w){case 11:b.push(A.cB(s,t,r,a.n))
break
default:b.push(A.cA(s,t,r))
break}}},
eO(a,b){var t,s,r,q=a.u,p=b.pop(),o=null,n=null
if(typeof p=="number")switch(p){case-1:o=b.pop()
break
case-2:n=b.pop()
break
default:b.push(p)
break}else b.push(p)
t=A.dh(a,b)
p=b.pop()
switch(p){case-3:p=b.pop()
if(o==null)o=q.sEA
if(n==null)n=q.sEA
s=A.ad(q,a.e,p)
r=new A.bB()
r.a=t
r.b=o
r.c=n
b.push(A.dk(q,s,r))
return
case-4:b.push(A.dn(q,b.pop(),t))
return
default:throw A.a(A.b6("Unexpected state under `()`: "+A.h(p)))}},
eQ(a,b){var t=b.pop()
if(0===t){b.push(A.b_(a.u,1,"0&"))
return}if(1===t){b.push(A.b_(a.u,4,"1&"))
return}throw A.a(A.b6("Unexpected extended operation "+A.h(t)))},
dh(a,b){var t=b.splice(a.p)
A.dj(a.u,a.e,t)
a.p=b.pop()
return t},
ad(a,b,c){if(typeof c=="string")return A.aZ(a,c,a.sEA)
else if(typeof c=="number"){b.toString
return A.eS(a,b,c)}else return c},
dj(a,b,c){var t,s=c.length
for(t=0;t<s;++t)c[t]=A.ad(a,b,c[t])},
eU(a,b,c){var t,s=c.length
for(t=2;t<s;t+=3)c[t]=A.ad(a,b,c[t])},
eS(a,b,c){var t,s,r=b.w
if(r===9){if(c===0)return b.x
t=b.y
s=t.length
if(c<=s)return t[c-1]
c-=s
b=b.x
r=b.w}else if(c===0)return b
if(r!==8)throw A.a(A.b6("Indexed base must be an interface type"))
t=b.y
if(c<=t.length)return t[c-1]
throw A.a(A.b6("Bad index "+c+" for "+b.h(0)))},
fU(a,b,c){var t,s=b.d
if(s==null)s=b.d=new Map()
t=s.get(c)
if(t==null){t=A.m(a,b,null,c,null)
s.set(c,t)}return t},
m(a,b,c,d,e){var t,s,r,q,p,o,n,m,l,k,j
if(b===d)return!0
if(A.ah(d))return!0
t=b.w
if(t===4)return!0
if(A.ah(b))return!1
if(b.w===1)return!0
s=t===13
if(s)if(A.m(a,c[b.x],c,d,e))return!0
r=d.w
q=u.P
if(b===q||b===u.T){if(r===7)return A.m(a,b,c,d.x,e)
return d===q||d===u.T||r===6}if(d===u.K){if(t===7)return A.m(a,b.x,c,d,e)
return t!==6}if(t===7){if(!A.m(a,b.x,c,d,e))return!1
return A.m(a,A.cx(a,b),c,d,e)}if(t===6)return A.m(a,q,c,d,e)&&A.m(a,b.x,c,d,e)
if(r===7){if(A.m(a,b,c,d.x,e))return!0
return A.m(a,b,c,A.cx(a,d),e)}if(r===6)return A.m(a,b,c,q,e)||A.m(a,b,c,d.x,e)
if(s)return!1
q=t!==11
if((!q||t===12)&&d===u.Z)return!0
p=t===10
if(p&&d===u.Y)return!0
if(r===12){if(b===u.g)return!0
if(t!==12)return!1
o=b.y
n=d.y
m=o.length
if(m!==n.length)return!1
c=c==null?o:o.concat(c)
e=e==null?n:n.concat(e)
for(l=0;l<m;++l){k=o[l]
j=n[l]
if(!A.m(a,k,c,j,e)||!A.m(a,j,e,k,c))return!1}return A.dy(a,b.x,c,d.x,e)}if(r===11){if(b===u.g)return!0
if(q)return!1
return A.dy(a,b,c,d,e)}if(t===8){if(r!==8)return!1
return A.fq(a,b,c,d,e)}if(p&&r===10)return A.fv(a,b,c,d,e)
return!1},
dy(a2,a3,a4,a5,a6){var t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1
if(!A.m(a2,a3.x,a4,a5.x,a6))return!1
t=a3.y
s=a5.y
r=t.a
q=s.a
p=r.length
o=q.length
if(p>o)return!1
n=o-p
m=t.b
l=s.b
k=m.length
j=l.length
if(p+k<o+j)return!1
for(i=0;i<p;++i){h=r[i]
if(!A.m(a2,q[i],a6,h,a4))return!1}for(i=0;i<n;++i){h=m[i]
if(!A.m(a2,q[p+i],a6,h,a4))return!1}for(i=0;i<j;++i){h=m[n+i]
if(!A.m(a2,l[i],a6,h,a4))return!1}g=t.c
f=s.c
e=g.length
d=f.length
for(c=0,b=0;b<d;b+=3){a=f[b]
for(;;){if(c>=e)return!1
a0=g[c]
c+=3
if(a<a0)return!1
a1=g[c-2]
if(a0<a){if(a1)return!1
continue}h=f[b+1]
if(a1&&!h)return!1
h=g[c-1]
if(!A.m(a2,f[b+2],a6,h,a4))return!1
break}}while(c<e){if(g[c+1])return!1
c+=3}return!0},
fq(a,b,c,d,e){var t,s,r,q,p,o=b.x,n=d.x
while(o!==n){t=a.tR[o]
if(t==null)return!1
if(typeof t=="string"){o=t
continue}s=t[n]
if(s==null)return!1
r=s.length
q=r>0?new Array(r):v.typeUniverse.sEA
for(p=0;p<r;++p)q[p]=A.ci(a,b,s[p])
return A.dr(a,q,null,c,d.y,e)}return A.dr(a,b.y,null,c,d.y,e)},
dr(a,b,c,d,e,f){var t,s=b.length
for(t=0;t<s;++t)if(!A.m(a,b[t],d,e[t],f))return!1
return!0},
fv(a,b,c,d,e){var t,s=b.y,r=d.y,q=s.length
if(q!==r.length)return!1
if(b.x!==d.x)return!1
for(t=0;t<q;++t)if(!A.m(a,s[t],c,r[t],e))return!1
return!0},
au(a){var t=a.w,s=!0
if(!(a===u.P||a===u.T))if(!A.ah(a))if(t!==6)s=t===7&&A.au(a.x)
return s},
ah(a){var t=a.w
return t===2||t===3||t===4||t===5||a===u.X},
dq(a,b){var t,s,r=Object.keys(b),q=r.length
for(t=0;t<q;++t){s=r[t]
a[s]=b[s]}},
cj(a){return a>0?new Array(a):v.typeUniverse.sEA},
G:function G(a,b){var _=this
_.a=a
_.b=b
_.r=_.f=_.d=_.c=null
_.w=0
_.as=_.Q=_.z=_.y=_.x=null},
bB:function bB(){this.c=this.b=this.a=null},
bG:function bG(a){this.a=a},
bA:function bA(){},
aX:function aX(a){this.a=a},
bZ(a,b,c){return b.j("@<0>").D(c).j("cw<1,2>").a(A.fP(a,new A.N(b.j("@<0>").D(c).j("N<1,2>"))))},
bY(a,b){return new A.N(a.j("@<0>").D(b).j("N<1,2>"))},
d0(a){return new A.ac(a.j("ac<0>"))},
ev(a){return new A.ac(a.j("ac<0>"))},
cz(){var t=Object.create(null)
t["<non-identifier-key>"]=t
delete t["<non-identifier-key>"]
return t},
ew(a,b){var t,s,r=A.d0(b)
for(t=a.length,s=0;s<a.length;a.length===t||(0,A.b2)(a),++s)r.i(0,b.a(a[s]))
return r},
d2(a){var t,s
if(A.cI(a))return"{...}"
t=new A.aq("")
try{s={}
B.a.i($.z,a)
t.a+="{"
s.a=!0
a.K(0,new A.c_(s,t))
t.a+="}"}finally{if(0>=$.z.length)return A.b($.z,-1)
$.z.pop()}s=t.a
return s.charCodeAt(0)==0?s:s},
ac:function ac(a){var _=this
_.a=0
_.f=_.e=_.d=_.c=_.b=null
_.r=0
_.$ti=a},
bF:function bF(a){this.a=a
this.b=null},
aV:function aV(a,b,c){var _=this
_.a=a
_.b=b
_.d=_.c=null
_.$ti=c},
C:function C(){},
q:function q(){},
c_:function c_(a,b){this.a=a
this.b=b},
R:function R(){},
aW:function aW(){},
fA(a,b){var t,s,r,q=null
try{q=JSON.parse(a)}catch(s){t=A.co(s)
r=A.be(String(t),null)
throw A.a(r)}r=A.cl(q)
return r},
cl(a){var t
if(a==null)return null
if(typeof a!="object")return a
if(!Array.isArray(a))return new A.bC(a,Object.create(null))
for(t=0;t<a.length;++t)a[t]=A.cl(a[t])
return a},
d_(a,b,c){return new A.aC(a,b)},
fd(a){return a.aS()},
eL(a,b){return new A.cd(a,[],A.fN())},
eM(a,b,c){var t,s=new A.aq(""),r=A.eL(s,b)
r.T(a)
t=s.a
return t.charCodeAt(0)==0?t:t},
bC:function bC(a,b){this.a=a
this.b=b
this.c=null},
bD:function bD(a){this.a=a},
b8:function b8(){},
ba:function ba(){},
aC:function aC(a,b){this.a=a
this.b=b},
bm:function bm(a,b){this.a=a
this.b=b},
bU:function bU(){},
bW:function bW(a){this.b=a},
bV:function bV(a){this.a=a},
ce:function ce(){},
cf:function cf(a,b){this.a=a
this.b=b},
cd:function cd(a,b,c){this.c=a
this.a=b
this.b=c},
bJ(a){var t=A.eA(a,null)
if(t!=null)return t
throw A.a(A.be(a,null))},
d1(a,b,c){var t,s,r
if(a>4294967295)A.J(A.a_(a,0,4294967295,"length",null))
t=A.n(new Array(a),c.j("i<0>"))
t.$flags=1
s=t
if(a!==0&&b!=null)for(t=s.length,r=0;r<t;++r)s[r]=b
return s},
ey(a,b,c){var t,s=A.n([],c.j("i<0>"))
for(t=J.b3(a);t.m();)B.a.i(s,c.a(t.gn()))
s.$flags=1
return s},
ex(a,b){var t=A.n(a.slice(0),b.j("i<0>"))
return t},
aH(a,b){var t=A.ey(a,!1,b)
t.$flags=3
return t},
aN(a){return new A.bk(a,A.et(a,!1,!0,!1,!1,""))},
dc(a,b,c){var t=J.b3(b)
if(!t.m())return a
if(c.length===0){do a+=A.h(t.gn())
while(t.m())}else{a+=A.h(t.gn())
while(t.m())a=a+c+A.h(t.gn())}return a},
ek(a,b,c,d,e,f,g,h,i){var t="microsecond",s=A.eC(a,b,c,d,e,f,g,h,i)
if(s==null)return null
if(h>999)A.J(A.a_(h,0,999,t,null))
if(s<-864e13||s>864e13)A.J(A.a_(s,-864e13,864e13,"millisecondsSinceEpoch",null))
if(s===864e13&&h!==0)A.J(A.cp(h,t,"Time including microseconds is outside valid range"))
return new A.a6(s,h,i)},
em(a){var t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=$.dN().aE(a)
if(d!=null){t=new A.bQ()
s=d.b
if(1>=s.length)return A.b(s,1)
r=s[1]
r.toString
q=A.bJ(r)
if(2>=s.length)return A.b(s,2)
r=s[2]
r.toString
p=A.bJ(r)
if(3>=s.length)return A.b(s,3)
r=s[3]
r.toString
o=A.bJ(r)
if(4>=s.length)return A.b(s,4)
n=t.$1(s[4])
if(5>=s.length)return A.b(s,5)
m=t.$1(s[5])
if(6>=s.length)return A.b(s,6)
l=t.$1(s[6])
if(7>=s.length)return A.b(s,7)
k=new A.bR().$1(s[7])
j=B.b.N(k,1000)
r=s.length
if(8>=r)return A.b(s,8)
i=s[8]!=null
if(i){if(9>=r)return A.b(s,9)
h=s[9]
if(h!=null){g=h==="-"?-1:1
if(10>=r)return A.b(s,10)
r=s[10]
r.toString
f=A.bJ(r)
if(11>=s.length)return A.b(s,11)
m-=g*(t.$1(s[11])+60*f)}}e=A.ek(q,p,o,n,m,l,j,k%1000,i)
if(e==null)throw A.a(A.be("Time out of range",a))
return e}else throw A.a(A.be("Invalid date format",a))},
en(a){var t,s
try{t=A.em(a)
return t}catch(s){if(A.co(s) instanceof A.bd)return null
else throw s}},
cW(a){var t=Math.abs(a),s=a<0?"-":""
if(t>=1000)return""+a
if(t>=100)return s+"0"+t
if(t>=10)return s+"00"+t
return s+"000"+t},
el(a){var t=Math.abs(a),s=a<0?"-":"+"
if(t>=1e5)return s+t
return s+"0"+t},
bP(a){if(a>=100)return""+a
if(a>=10)return"0"+a
return"00"+a},
M(a){if(a>=10)return""+a
return"0"+a},
bc(a){if(typeof a=="number"||A.cD(a)||a==null)return J.aj(a)
if(typeof a=="string")return JSON.stringify(a)
return A.eB(a)},
b6(a){return new A.b5(a)},
cP(a){return new A.U(!1,null,null,a)},
cp(a,b,c){return new A.U(!0,a,b,c)},
eD(a,b){return new A.aM(null,null,!0,a,b,"Value not in range")},
a_(a,b,c,d,e){return new A.aM(b,c,!0,a,d,"Invalid value")},
eE(a,b,c){if(0>a||a>c)throw A.a(A.a_(a,0,c,"start",null))
if(b!=null){if(a>b||b>c)throw A.a(A.a_(b,a,c,"end",null))
return b}return c},
da(a,b){if(a<0)throw A.a(A.a_(a,0,null,b,null))
return a},
cs(a,b,c,d){return new A.bf(b,!0,a,d,"Index out of range")},
df(a){return new A.aS(a)},
w(a){return new A.b9(a)},
be(a,b){return new A.bd(a,b)},
ep(a,b,c){var t,s
if(A.cI(a)){if(b==="("&&c===")")return"(...)"
return b+"..."+c}t=A.n([],u.s)
B.a.i($.z,a)
try{A.fz(a,t)}finally{if(0>=$.z.length)return A.b($.z,-1)
$.z.pop()}s=A.dc(b,u.W.a(t),", ")+c
return s.charCodeAt(0)==0?s:s},
ct(a,b,c){var t,s
if(A.cI(a))return b+"..."+c
t=new A.aq(b)
B.a.i($.z,a)
try{s=t
s.a=A.dc(s.a,a,", ")}finally{if(0>=$.z.length)return A.b($.z,-1)
$.z.pop()}t.a+=c
s=t.a
return s.charCodeAt(0)==0?s:s},
fz(a,b){var t,s,r,q,p,o,n,m=a.gp(a),l=0,k=0
for(;;){if(!(l<80||k<3))break
if(!m.m())return
t=A.h(m.gn())
B.a.i(b,t)
l+=t.length+2;++k}if(!m.m()){if(k<=5)return
if(0>=b.length)return A.b(b,-1)
s=b.pop()
if(0>=b.length)return A.b(b,-1)
r=b.pop()}else{q=m.gn();++k
if(!m.m()){if(k<=4){B.a.i(b,A.h(q))
return}s=A.h(q)
if(0>=b.length)return A.b(b,-1)
r=b.pop()
l+=s.length+2}else{p=m.gn();++k
for(;m.m();q=p,p=o){o=m.gn();++k
if(k>100){for(;;){if(!(l>75&&k>3))break
if(0>=b.length)return A.b(b,-1)
l-=b.pop().length+2;--k}B.a.i(b,"...")
return}}r=A.h(q)
s=A.h(p)
l+=s.length+r.length+4}}if(k>b.length+2){l+=5
n="..."}else n=null
for(;;){if(!(l>80&&b.length>3))break
if(0>=b.length)return A.b(b,-1)
l-=b.pop().length+2
if(n==null){l+=5
n="..."}}if(n!=null)B.a.i(b,n)
B.a.i(b,r)
B.a.i(b,s)},
ez(a,b){var t=B.b.gt(a)
b=B.b.gt(b)
b=A.eK(A.dd(A.dd($.dY(),t),b))
return b},
a6:function a6(a,b,c){this.a=a
this.b=b
this.c=c},
bQ:function bQ(){},
bR:function bR(){},
X:function X(a){this.a=a},
cb:function cb(){},
k:function k(){},
b5:function b5(a){this.a=a},
aR:function aR(){},
U:function U(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
aM:function aM(a,b,c,d,e,f){var _=this
_.e=a
_.f=b
_.a=c
_.b=d
_.c=e
_.d=f},
bf:function bf(a,b,c,d,e){var _=this
_.f=a
_.a=b
_.b=c
_.c=d
_.d=e},
aS:function aS(a){this.a=a},
bv:function bv(a){this.a=a},
b9:function b9(a){this.a=a},
bp:function bp(){},
aQ:function aQ(){},
cc:function cc(a){this.a=a},
bd:function bd(a,b){this.a=a
this.b=b},
d:function d(){},
Z:function Z(a,b,c){this.a=a
this.b=b
this.$ti=c},
aJ:function aJ(){},
f:function f(){},
aq:function aq(a){this.a=a},
e5(a){var t
if(!(a>=1569&&a<=1594))t=a>=1601&&a<=1610
else t=!0
return t},
e4(a){var t,s,r,q,p,o,n=A.n([],u.U)
if(a.length===0)return B.L
if(B.c.ag(a," ")||B.c.aC(a," ")||B.c.u(a,"  "))B.a.i(n,B.m)
for(t=a.split(" "),s=t.length,r=0,q=0;q<s;++q){p=t[q]
o=p.length
if(o!==0)B.a.au(n,A.e3(p,r))
r+=o+1}return n},
e3(a,b){var t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=A.n([],u.U),e=A.n([],u.h)
for(t=a.length,s=u.t,r=0;r<t;++r){q=a.charCodeAt(r)
if(!(q>=1569&&q<=1594))p=q>=1601&&q<=1610
else p=!0
if(p)B.a.i(e,new A.bE(q,b+r,A.n([],s)))
else if(q>=1611&&q<=1618||q===1648)if(e.length===0)B.a.i(f,new A.K(b+r,"diacritic before any letter"))
else B.a.i(B.a.gaH(e).c,q)
else if(q!==32)B.a.i(f,new A.K(b+r,"unexpected character U+"+B.c.ab(B.b.aJ(q,16),4,"0")))}for(r=0;r<e.length;++r){o=e[r]
n=o.c
t=n.length
if(t<=2)t=t===2&&!B.a.u(n,1617)||A.ew(n,A.H(n).c).a!==n.length
else t=!0
if(t)B.a.i(f,new A.K(o.b,"invalid mark combination on a letter"))
t=e.length
m=r===t-1
if(n.length!==0||m)continue
if(r>0){s=r-1
if(!(s<t))return A.b(e,s)
l=e[s]}else l=null
s=r+1
k=s<t?e[s]:null
q=o.a
j=q===1575||q===1570||q===1609
i=q===1608&&l!=null&&B.a.u(l.c,1615)
h=q===1610&&l!=null&&B.a.u(l.c,1616)
g=!1
if(q===1604)if(r===1){if(0>=t)return A.b(e,0)
t=e[0].a===1575&&k!=null&&B.a.u(k.c,1617)
g=t}if(!(j||i||h||g))B.a.i(f,new A.K(o.b,"letter "+A.o(q)+" has no diacritic"))}return f},
e6(a){var t
A.F(a)
t=a.length
if(t===1){if(0>=t)return A.b(a,0)
t=A.e5(a.charCodeAt(0))}else t=!1
return t},
K:function K(a,b){this.a=a
this.b=b},
bE:function bE(a,b,c){this.a=a
this.b=b
this.c=c},
ej(a){var t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=A.n([],u.n),c=A.n([],u.a)
if(!u.f.b(a))return new A.bz(null,B.K,B.J)
A.cq(a,B.a2,"$",d)
if(!J.av(a.l(0,"schemaVersion"),1))B.a.i(d,B.A)
t=a.l(0,"packId")
s=typeof t=="string"
if(s){r=$.cK()
r=!r.b.test(t)}else r=!0
if(r)B.a.i(d,B.C)
if(!J.av(a.l(0,"language"),"ar"))B.a.i(d,B.B)
q=a.l(0,"entries")
if(!u.j.b(q)||J.cO(q))B.a.i(d,B.z)
else{r=u.N
p=A.ev(r)
o=A.bY(r,r)
for(r=J.at(q),n=0;n<r.gk(q);++n){m="entries["+n
l=A.eh(r.l(q,n),m+"]",d)
if(l==null)continue
k=l.a
if(!p.i(0,k)){B.a.i(d,new A.e(m+"].id","duplicate id "+k))
continue}for(j=l.b,i=j.length,m+="].visionLabels",h=!1,g=0;g<i;++g){f=j[g]
e=o.l(0,f)
if(e!=null){B.a.i(d,new A.e(m,'"'+f+'" already belongs to '+e))
h=!0}else o.A(0,f,k)}if(!h)B.a.i(c,l)}}s=s?t:null
return new A.bz(s,A.aH(c,u.z),A.aH(d,u.e))},
eh(a2,a3,a4){var t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1=null
if(!u.f.b(a2)){B.a.i(a4,new A.e(a3,"entry must be a JSON object"))
return a1}t=a4.length
A.cq(a2,B.a1,a3,a4)
s=a2.l(0,"id")
if(typeof s=="string"){r=$.cK()
r=!r.b.test(s)}else r=!0
if(r)B.a.i(a4,new A.e(a3+".id","must be a lowercase slug"))
q=A.cr(a2.l(0,"visionLabels"))
if(q==null||q.gk(0)===0)B.a.i(a4,new A.e(a3+".visionLabels","must be a non-empty list of strings"))
else{for(r=q.$ti,p=new A.Q(q,q.gk(0),r.j("Q<C.E>")),r=r.j("C.E"),o=a3+".visionLabels";p.m();){n=p.d
if(n==null)n=r.a(n)
m=$.dL()
if(!m.b.test(n))B.a.i(a4,new A.e(o,'"'+n+'" must be lowercase letters, digits and spaces'))
if(B.f.u(0,n))B.a.i(a4,new A.e(o,'"'+n+'" is blocked by the safety policy'))}if(q.aK(0).a!==J.b4(q.a))B.a.i(a4,new A.e(o,"duplicate label"))}l=a2.l(0,"arabic")
r=a3+".arabic"
if(typeof l!="string")B.a.i(a4,new A.e(r,"must be a string"))
else A.cV(l,r,a4)
k=a2.l(0,"root")
if(k!=null){j=A.cr(k)
if(j!=null){r=j.a
p=J.at(r)
r=p.gk(r)<3||p.gk(r)>4||!j.P(0,A.fJ())}else r=!0
if(r)B.a.i(a4,new A.e(a3+".root","must be 3 or 4 single Arabic letters, or absent for loanwords"))}else j=a1
i=a2.l(0,"relatedWords")
if(i!=null){h=A.cr(i)
if(h==null){B.a.i(a4,new A.e(a3+".relatedWords","must be a list of strings"))
g=B.j}else{for(r=h.a,p=J.at(r),o=h.$ti.y[1],n=a3+".relatedWords[",f=0;f<p.gk(r);++f)A.cV(o.a(p.l(r,f)),n+f+"]",a4)
if(!h.gq(0)&&j==null)B.a.i(a4,new A.e(a3+".relatedWords","related words need a root"))
g=h}}else g=B.j
e=a2.l(0,"english")
if(typeof e=="string"){r=$.dJ()
r=!r.b.test(e)}else r=!0
if(r)B.a.i(a4,new A.e(a3+".english","must be a short English word"))
d=a2.l(0,"category")
c=typeof d=="string"?A.ea(d):a1
if(c==null)B.a.i(a4,new A.e(a3+".category","must be one of "+new A.aI(B.i,u._.a(new A.bO()),u.Q).L(0,", ")))
b=a2.l(0,"minAge")
if(!A.cE(b)||!B.k.u(0,b))B.a.i(a4,new A.e(a3+".minAge","must be one of "+B.k.L(0,", ")))
a=a2.l(0,"audio")
r=a==null
if(!r)if(typeof a=="string"){p=$.dI()
p=!p.b.test(a)}else p=!0
else p=!1
if(p)B.a.i(a4,new A.e(a3+".audio","must look like audio/ar/<name>.opus"))
a0=A.ei(a2.l(0,"review"),a3+".review",a4)
if(a0!=null&&a0.a===B.h&&r)B.a.i(a4,new A.e(a3+".audio","an approved entry needs its recorded audio"))
if(a4.length!==t)return a1
A.F(s)
q.toString
r=u.N
p=A.aH(q,r)
A.F(l)
o=j==null?a1:A.aH(j,r)
r=A.aH(g,r)
A.F(e)
c.toString
A.ar(b)
A.dv(a)
a0.toString
return new A.aD(s,p,l,o,r,e,b,a0)},
ei(a,b,c){var t,s,r,q,p,o,n
if(!u.f.b(a)){B.a.i(c,new A.e(b,"must be a JSON object"))
return null}A.cq(a,B.a0,b,c)
t=a.l(0,"status")
s=typeof t=="string"?A.eH(t):null
if(s==null){B.a.i(c,new A.e(b+".status","must be draft or approved"))
return null}r=a.l(0,"reviewer")
q=a.l(0,"date")
p=r==null
if(!p)o=typeof r!="string"||B.c.aM(r).length===0
else o=!1
if(o)B.a.i(c,new A.e(b+".reviewer","must be a non-empty name"))
o=q==null
if(!o)n=typeof q!="string"||!A.eg(q)
else n=!1
if(n)B.a.i(c,new A.e(b+".date","must be a real YYYY-MM-DD date"))
if(s===B.h){if(p)B.a.i(c,new A.e(b+".reviewer","approved entries name a reviewer"))
if(o)B.a.i(c,new A.e(b+".date","approved entries carry a date"))}return new A.c3(s)},
cV(a,b,c){var t,s,r,q
for(t=A.e4(a),s=t.length,r='"'+a+'" ',q=0;q<t.length;t.length===s||(0,A.b2)(t),++q)B.a.i(c,new A.e(b,r+t[q].h(0)))},
eg(a){var t,s=$.dK()
if(!s.b.test(a))return!1
t=A.en(a)
return t!=null&&B.c.F(t.aI(),0,10)===a},
cr(a){var t
if(!u.j.b(a))return null
t=J.bH(a)
if(!t.P(a,new A.bN()))return null
return t.O(a,u.N)},
cq(a,b,c,d){var t,s,r
for(t=a.gH(),t=t.gp(t),s=c+".";t.m();){r=t.gn()
if(!b.u(0,r))B.a.i(d,new A.e(s+r,"unknown key"))}},
e:function e(a,b){this.a=a
this.b=b},
bz:function bz(a,b,c){this.a=a
this.b=b
this.c=c},
bO:function bO(){},
bN:function bN(){},
eu(a,b){var t,s,r,q,p,o,n=u.z,m=A.aH(b,n)
n=A.bY(u.N,n)
for(t=b.length,s=0;s<t;++s){r=b[s]
for(q=r.b,p=q.length,o=0;o<p;++o)n.A(0,q[o],r)}return new A.bo(m,n)},
bM:function bM(a){this.a=a},
bo:function bo(a,b){this.b=a
this.c=b},
ea(a){var t,s
for(t=0;t<9;++t){s=B.i[t]
if(s.b===a)return s}return null},
eH(a){var t,s
for(t=0;t<2;++t){s=B.I[t]
if(s.b===a)return s}return null},
p:function p(a,b){this.a=a
this.b=b},
aO:function aO(a,b){this.a=a
this.b=b},
c3:function c3(a){this.a=a},
aD:function aD(a,b,c,d,e,f,g,h){var _=this
_.a=a
_.b=b
_.c=c
_.d=d
_.e=e
_.f=f
_.w=g
_.y=h},
eG(a){var t,s,r,q,p,o,n,m=A.bY(u.N,u.z)
for(t=a.b,s=t.length,r=0;r<s;++r){q=t[r]
for(p=q.b,o=p.length,n=0;n<o;++n)m.A(0,p[n],q)}return new A.bs(m)},
bs:function bs(a){this.a=a},
D:function D(a,b){this.a=a
this.b=b},
aa:function aa(a,b){this.a=a
this.b=b},
bS:function bS(){},
bu:function bu(a,b){this.a=a
this.b=b},
a0:function a0(a){this.a=a},
c4:function c4(a,b){this.a=a
this.b=b},
c5:function c5(){},
c6:function c6(){},
c8:function c8(a,b){this.a=a
this.b=b},
eo(a){var t,s,r,q,p,o,n,m=A.bY(u.N,u.i)
for(t=a.length,s=0;s<a.length;a.length===t||(0,A.b2)(a),++s){r=a[s]
q=r.a
if(!B.f.u(0,q)){p=r.c
o=p.b<=0.5&&0.5<=p.d&&p.a<=0.5&&0.5<=p.c}else o=!0
if(!o)continue
n=m.l(0,q)
if(n==null||r.b>n)m.A(0,q,r.b)}t=A.n([],u.x)
for(q=new A.aE(m,m.$ti.j("aE<1,2>")).gp(0);q.m();){p=q.d
t.push(new A.D(p.a,p.b))}return t},
bL:function bL(a,b,c,d){var _=this
_.a=a
_.b=b
_.c=c
_.d=d},
bb:function bb(a,b,c){this.a=a
this.b=b
this.c=c},
fV(){if(typeof A.cG()=="function")A.J(A.cP("Attempting to rewrap a JS function."))
var t=function(a,b){return function(c,d,e,f){return a(b,c,d,e,f,arguments.length)}}(A.fb,A.cG())
t[$.cL()]=A.cG()
v.G.smartLensDecide=t},
fc(a2,a3,a4,a5){var t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,c,b,a,a0,a1=null
A.F(a2)
A.F(a3)
A.ar(a4)
A.ds(a5)
try{if(a2!==$.dB){f=A.ej(B.d.a9(a2,a1))
e=f.c
if(e.length!==0)A.J(new A.bM(e))
e=f.a
e.toString
$.dD=A.eG(A.eu(e,f.b))
$.dB=a2}t=A.n([],u.D)
for(e=J.b3(u.j.a(B.d.a9(a3,a1))),d=u.d;e.m();){s=e.gn()
J.cM(t,A.fe(d.a(s)))}r=t
q=A.eo(r)
t=$.dD
t.toString
if(a4<3||a4>12)A.J(A.cp(a4,"childAge","must be 3 to 12"))
if(a5<0.6||a5>1)A.J(A.cp(a5,"confidenceThreshold","must be between 0.6 and 1"))
p=new A.c4(t,new A.c8(a4,a5))
o=A.n([],u.J)
for(t=q,e=t.length,d=u.N,c=u.K,b=0;b<t.length;t.length===e||(0,A.b2)(t),++b){n=t[b]
J.cM(o,A.bZ(["label",n.a,"score",n.b],d,c))}m=o
l=null
k=p.az(q)
A:{j=null
i=null
if(k instanceof A.bu){j=k.a
i=k.b
t=j.a
o=j.c
e=j.f
c=j.d
a=a4>=6?j.e:A.n([],u.s)
l=A.bZ(["decision","word","id",t,"arabic",o,"english",e,"root",c,"related",a,"confidence",i,"focused",m],d,u.X)
break A}h=null
if(k instanceof A.a0){h=k.a
l=A.bZ(["decision","retry","reason",h.b,"phrase","\u0647\u064e\u064a\u064e\u0651\u0627 \u0646\u064f\u062c\u064e\u0631\u0650\u0651\u0628\u064f \u0634\u064e\u064a\u0652\u0626\u064b\u0627 \u0622\u062e\u064e\u0631\u064e","focused",m],d,c)
break A}}t=B.d.aa(l,a1)
return t}catch(a0){g=A.co(a0)
t=u.N
t=B.d.aa(A.bZ(["decision","error","message",A.h(g)],t,t),a1)
return t}},
fe(a){var t=new A.cm(u.d.a(a.l(0,"box")))
return new A.bb(A.F(a.l(0,"label")),A.ck(a.l(0,"score")),new A.bL(t.$1("top"),t.$1("left"),t.$1("bottom"),t.$1("right")))},
cm:function cm(a){this.a=a},
dG(a){return v.mangledGlobalNames[a]},
fY(a){throw A.r(new A.bn("Field '"+a+"' has been assigned during initialization."),new Error())},
fb(a,b,c,d,e,f){u.Z.a(a)
A.ar(f)
if(f>=4)return a.$4(b,c,d,e)
if(f===3)return a.$3(b,c,d)
if(f===2)return a.$2(b,c)
if(f===1)return a.$1(b)
return a.$0()}},B={}
var w=[A,J,B]
var $={}
A.cu.prototype={}
J.bg.prototype={
J(a,b){return a===b},
gt(a){return A.aL(a)},
h(a){return"Instance of '"+A.br(a)+"'"},
gI(a){return A.af(A.cC(this))}}
J.bi.prototype={
h(a){return String(a)},
gt(a){return a?519018:218159},
gI(a){return A.af(u.y)},
$iS:1,
$iA:1}
J.az.prototype={
J(a,b){return null==b},
h(a){return"null"},
gt(a){return 0},
$iS:1}
J.ap.prototype={$iao:1}
J.Y.prototype={
gt(a){return 0},
h(a){return String(a)}}
J.c2.prototype={}
J.a1.prototype={}
J.aA.prototype={
h(a){var t=a[$.dM()]
if(t==null)t=a[$.cL()]
if(t==null)return this.ai(a)
return"JavaScript function for "+J.aj(t)},
$iam:1}
J.i.prototype={
O(a,b){return new A.L(a,A.H(a).j("@<1>").D(b).j("L<1,2>"))},
i(a,b){A.H(a).c.a(b)
a.$flags&1&&A.cn(a,29)
a.push(b)},
au(a,b){var t
A.H(a).j("d<1>").a(b)
a.$flags&1&&A.cn(a,"addAll",2)
if(Array.isArray(b)){this.ak(a,b)
return}for(t=J.b3(b);t.m();)a.push(t.gn())},
ak(a,b){var t,s
u.b.a(b)
t=b.length
if(t===0)return
if(a===b)throw A.a(A.w(a))
for(s=0;s<t;++s)a.push(b[s])},
L(a,b){var t,s=A.d1(a.length,"",u.N)
for(t=0;t<a.length;++t)this.A(s,t,A.h(a[t]))
return s.join(b)},
v(a,b){if(!(b>=0&&b<a.length))return A.b(a,b)
return a[b]},
gaD(a){if(a.length>0)return a[0]
throw A.a(A.cY())},
gaH(a){var t=a.length
if(t>0)return a[t-1]
throw A.a(A.cY())},
av(a,b){var t,s
A.H(a).j("A(1)").a(b)
t=a.length
for(s=0;s<t;++s){if(b.$1(a[s]))return!0
if(a.length!==t)throw A.a(A.w(a))}return!1},
P(a,b){var t,s
A.H(a).j("A(1)").a(b)
t=a.length
for(s=0;s<t;++s){if(!b.$1(a[s]))return!1
if(a.length!==t)throw A.a(A.w(a))}return!0},
af(a,b){var t,s,r,q,p,o=A.H(a)
o.j("t(1,1)?").a(b)
a.$flags&2&&A.cn(a,"sort")
t=a.length
if(t<2)return
if(b==null)b=J.fn()
if(t===2){s=a[0]
r=a[1]
o=b.$2(s,r)
if(typeof o!=="number")return o.aR()
if(o>0){a[0]=r
a[1]=s}return}q=0
if(o.c.b(null))for(p=0;p<a.length;++p)if(a[p]===void 0){a[p]=null;++q}a.sort(A.fL(b,2))
if(q>0)this.ap(a,q)},
ap(a,b){var t,s=a.length
for(;t=s-1,s>0;s=t)if(a[t]===null){a[t]=void 0;--b
if(b===0)break}},
u(a,b){var t
for(t=0;t<a.length;++t)if(J.av(a[t],b))return!0
return!1},
gq(a){return a.length===0},
gC(a){return a.length!==0},
h(a){return A.ct(a,"[","]")},
gp(a){return new J.a4(a,a.length,A.H(a).j("a4<1>"))},
gt(a){return A.aL(a)},
gk(a){return a.length},
l(a,b){if(!(b>=0&&b<a.length))throw A.a(A.cH(a,b))
return a[b]},
A(a,b,c){A.H(a).c.a(c)
a.$flags&2&&A.cn(a)
if(!(b>=0&&b<a.length))throw A.a(A.cH(a,b))
a[b]=c},
$ij:1,
$id:1,
$iO:1}
J.bh.prototype={
aN(a){var t,s,r
if(!Array.isArray(a))return null
t=a.$flags|0
if((t&4)!==0)s="const, "
else if((t&2)!==0)s="unmodifiable, "
else s=(t&1)!==0?"fixed, ":""
r="Instance of '"+A.br(a)+"'"
if(s==="")return r
return r+" ("+s+"length: "+a.length+")"}}
J.bT.prototype={}
J.a4.prototype={
gn(){var t=this.d
return t==null?this.$ti.c.a(t):t},
m(){var t,s=this,r=s.a,q=r.length
if(s.b!==q){r=A.b2(r)
throw A.a(r)}t=s.c
if(t>=q){s.d=null
return!1}s.d=r[t]
s.c=t+1
return!0},
$iB:1}
J.an.prototype={
E(a,b){var t
A.ck(b)
if(a<b)return-1
else if(a>b)return 1
else if(a===b){if(a===0){t=this.gS(b)
if(this.gS(a)===t)return 0
if(this.gS(a))return-1
return 1}return 0}else if(isNaN(a)){if(isNaN(b))return 0
return 1}else return-1},
gS(a){return a===0?1/a<0:a<0},
aL(a,b){var t
if(b>20)throw A.a(A.a_(b,0,20,"fractionDigits",null))
t=a.toFixed(b)
if(a===0&&this.gS(a))return"-"+t
return t},
aJ(a,b){var t,s,r,q,p
if(b<2||b>36)throw A.a(A.a_(b,2,36,"radix",null))
t=a.toString(b)
s=t.length
r=s-1
if(!(r>=0))return A.b(t,r)
if(t.charCodeAt(r)!==41)return t
q=/^([\da-z]+)(?:\.([\da-z]+))?\(e\+(\d+)\)$/.exec(t)
if(q==null)A.J(A.df("Unexpected toString result: "+t))
s=q.length
if(1>=s)return A.b(q,1)
t=q[1]
if(3>=s)return A.b(q,3)
p=+q[3]
s=q[2]
if(s!=null){t+=s
p-=s.length}return t+B.c.a3("0",p)},
h(a){if(a===0&&1/a<0)return"-0.0"
else return""+a},
gt(a){var t,s,r,q,p=a|0
if(a===p)return p&536870911
t=Math.abs(a)
s=Math.log(t)/0.6931471805599453|0
r=Math.pow(2,s)
q=t<1?t/r:r/t
return((q*9007199254740992|0)+(q*3542243181176521|0))*599197+s*1259&536870911},
ae(a,b){var t=a%b
if(t===0)return 0
if(t>0)return t
return t+b},
N(a,b){return(a|0)===a?a/b|0:this.ar(a,b)},
ar(a,b){var t=a/b
if(t>=-2147483648&&t<=2147483647)return t|0
if(t>0){if(t!==1/0)return Math.floor(t)}else if(t>-1/0)return Math.ceil(t)
throw A.a(A.df("Result of truncating division is "+A.h(t)+": "+A.h(a)+" ~/ "+b))},
a8(a,b){var t
if(a>0)t=this.aq(a,b)
else{t=b>31?31:b
t=a>>t>>>0}return t},
aq(a,b){return b>31?0:a>>>b},
gI(a){return A.af(u.H)},
$iv:1,
$iI:1,
$iu:1}
J.ay.prototype={
gI(a){return A.af(u.S)},
$iS:1,
$it:1}
J.bj.prototype={
gI(a){return A.af(u.i)},
$iS:1}
J.a7.prototype={
aC(a,b){var t=b.length,s=a.length
if(t>s)return!1
return b===this.ah(a,s-t)},
ag(a,b){var t=b.length
if(t>a.length)return!1
return b===a.substring(0,t)},
F(a,b,c){return a.substring(b,A.eE(b,c,a.length))},
ah(a,b){return this.F(a,b,null)},
aM(a){var t,s,r,q=a.trim(),p=q.length
if(p===0)return q
if(0>=p)return A.b(q,0)
if(q.charCodeAt(0)===133){t=J.er(q,1)
if(t===p)return""}else t=0
s=p-1
if(!(s>=0))return A.b(q,s)
r=q.charCodeAt(s)===133?J.es(q,s):p
if(t===0&&r===p)return q
return q.substring(t,r)},
a3(a,b){var t,s
if(0>=b)return""
if(b===1||a.length===0)return a
if(b!==b>>>0)throw A.a(B.o)
for(t=a,s="";;){if((b&1)===1)s=t+s
b=b>>>1
if(b===0)break
t+=t}return s},
ab(a,b,c){var t=b-a.length
if(t<=0)return a
return this.a3(c,t)+a},
u(a,b){return A.fX(a,b,0)},
E(a,b){var t
A.F(b)
if(a===b)t=0
else t=a<b?-1:1
return t},
h(a){return a},
gt(a){var t,s,r
for(t=a.length,s=0,r=0;r<t;++r){s=s+a.charCodeAt(r)&536870911
s=s+((s&524287)<<10)&536870911
s^=s>>6}s=s+((s&67108863)<<3)&536870911
s^=s>>11
return s+((s&16383)<<15)&536870911},
gI(a){return A.af(u.N)},
gk(a){return a.length},
$iS:1,
$iv:1,
$ic1:1,
$ic:1}
A.a2.prototype={
gp(a){return new A.aw(J.b3(this.gG()),A.l(this).j("aw<1,2>"))},
gk(a){return J.b4(this.gG())},
gq(a){return J.cO(this.gG())},
gC(a){return J.e1(this.gG())},
v(a,b){return A.l(this).y[1].a(J.cN(this.gG(),b))},
h(a){return J.aj(this.gG())}}
A.aw.prototype={
m(){return this.a.m()},
gn(){return this.$ti.y[1].a(this.a.gn())},
$iB:1}
A.a5.prototype={
gG(){return this.a}}
A.aU.prototype={$ij:1}
A.aT.prototype={
l(a,b){return this.$ti.y[1].a(J.e_(this.a,b))},
$ij:1,
$iO:1}
A.L.prototype={
O(a,b){return new A.L(this.a,this.$ti.j("@<1>").D(b).j("L<1,2>"))},
gG(){return this.a}}
A.bn.prototype={
h(a){return"LateInitializationError: "+this.a}}
A.c7.prototype={}
A.j.prototype={}
A.P.prototype={
gp(a){var t=this
return new A.Q(t,t.gk(t),A.l(t).j("Q<P.E>"))},
gq(a){return this.gk(this)===0},
L(a,b){var t,s,r,q=this,p=q.gk(q)
if(b.length!==0){if(p===0)return""
t=A.h(q.v(0,0))
if(p!==q.gk(q))throw A.a(A.w(q))
for(s=t,r=1;r<p;++r){s=s+b+A.h(q.v(0,r))
if(p!==q.gk(q))throw A.a(A.w(q))}return s.charCodeAt(0)==0?s:s}else{for(r=0,s="";r<p;++r){s+=A.h(q.v(0,r))
if(p!==q.gk(q))throw A.a(A.w(q))}return s.charCodeAt(0)==0?s:s}}}
A.Q.prototype={
gn(){var t=this.d
return t==null?this.$ti.c.a(t):t},
m(){var t,s=this,r=s.a,q=r.gk(r)
if(s.b!==q)throw A.a(A.w(r))
t=s.c
if(t>=q){s.d=null
return!1}s.d=r.v(0,t);++s.c
return!0},
$iB:1}
A.aI.prototype={
gk(a){return J.b4(this.a)},
v(a,b){return this.b.$1(J.cN(this.a,b))}}
A.b0.prototype={}
A.ab.prototype={
gn(){var t=this.d
return t==null?this.$ti.c.a(t):t},
m(){var t=this,s=t.c
if(s>=t.b){t.d=null
return!1}t.d=t.a[s]
t.c=s+1
return!0},
$iB:1}
A.al.prototype={}
A.W.prototype={
gk(a){return this.b},
gq(a){return this.b===0},
gC(a){return this.b!==0},
gp(a){var t,s=this,r=s.$keys
if(r==null){r=Object.keys(s.a)
s.$keys=r}t=r
return new A.ab(t,t.length,s.$ti.j("ab<1>"))},
u(a,b){if(typeof b!="string")return!1
if("__proto__"===b)return!1
return this.a.hasOwnProperty(b)}}
A.ax.prototype={
gk(a){return this.a.length},
gq(a){return this.a.length===0},
gC(a){return this.a.length!==0},
gp(a){var t=this.a
return new A.ab(t,t.length,this.$ti.j("ab<1>"))},
an(){var t,s,r,q,p=this,o=p.$map
if(o==null){o=new A.aB(p.$ti.j("aB<1,1>"))
for(t=p.a,s=t.length,r=0;r<t.length;t.length===s||(0,A.b2)(t),++r){q=t[r]
o.A(0,q,q)}p.$map=o}return o},
u(a,b){return this.an().aw(b)}}
A.aP.prototype={}
A.c9.prototype={
B(a){var t,s,r=this,q=new RegExp(r.a).exec(a)
if(q==null)return null
t=Object.create(null)
s=r.b
if(s!==-1)t.arguments=q[s+1]
s=r.c
if(s!==-1)t.argumentsExpr=q[s+1]
s=r.d
if(s!==-1)t.expr=q[s+1]
s=r.e
if(s!==-1)t.method=q[s+1]
s=r.f
if(s!==-1)t.receiver=q[s+1]
return t}}
A.aK.prototype={
h(a){return"Null check operator used on a null value"}}
A.bl.prototype={
h(a){var t,s=this,r="NoSuchMethodError: method not found: '",q=s.b
if(q==null)return"NoSuchMethodError: "+s.a
t=s.c
if(t==null)return r+q+"' ("+s.a+")"
return r+q+"' on '"+t+"' ("+s.a+")"}}
A.by.prototype={
h(a){var t=this.a
return t.length===0?"Error":"Error: "+t}}
A.c0.prototype={
h(a){return"Throw of null ('"+(this.a===null?"null":"undefined")+"' from JavaScript)"}}
A.V.prototype={
h(a){var t=this.constructor,s=t==null?null:t.name
return"Closure '"+A.dH(s==null?"unknown":s)+"'"},
$iam:1,
gaQ(){return this},
$C:"$1",
$R:1,
$D:null}
A.b7.prototype={$C:"$2",$R:2}
A.bx.prototype={}
A.bw.prototype={
h(a){var t=this.$static_name
if(t==null)return"Closure of unknown static method"
return"Closure '"+A.dH(t)+"'"}}
A.ak.prototype={
J(a,b){if(b==null)return!1
if(this===b)return!0
if(!(b instanceof A.ak))return!1
return this.$_target===b.$_target&&this.a===b.a},
gt(a){return(A.cJ(this.a)^A.aL(this.$_target))>>>0},
h(a){return"Closure '"+this.$_name+"' of "+("Instance of '"+A.br(this.a)+"'")}}
A.bt.prototype={
h(a){return"RuntimeError: "+this.a}}
A.N.prototype={
gk(a){return this.a},
gq(a){return this.a===0},
gH(){return new A.a8(this,A.l(this).j("a8<1>"))},
aw(a){var t,s
if(typeof a=="string"){t=this.b
if(t==null)return!1
return t[a]!=null}else if(typeof a=="number"&&(a&0x3fffffff)===a){s=this.c
if(s==null)return!1
return s[a]!=null}else return this.aF(a)},
aF(a){var t=this.d
if(t==null)return!1
return this.R(this.a6(t,a),a)>=0},
l(a,b){var t,s,r,q,p=null
if(typeof b=="string"){t=this.b
if(t==null)return p
s=t[b]
r=s==null?p:s.b
return r}else if(typeof b=="number"&&(b&0x3fffffff)===b){q=this.c
if(q==null)return p
s=q[b]
r=s==null?p:s.b
return r}else return this.aG(b)},
aG(a){var t,s,r=this.d
if(r==null)return null
t=this.a6(r,a)
s=this.R(t,a)
if(s<0)return null
return t[s].b},
A(a,b,c){var t,s,r,q,p,o,n=this,m=A.l(n)
m.c.a(b)
m.y[1].a(c)
if(typeof b=="string"){t=n.b
n.a4(t==null?n.b=n.Z():t,b,c)}else if(typeof b=="number"&&(b&0x3fffffff)===b){s=n.c
n.a4(s==null?n.c=n.Z():s,b,c)}else{r=n.d
if(r==null)r=n.d=n.Z()
q=n.a1(b)
p=r[q]
if(p==null)r[q]=[n.a_(b,c)]
else{o=n.R(p,b)
if(o>=0)p[o].b=c
else p.push(n.a_(b,c))}}},
K(a,b){var t,s,r=this
A.l(r).j("~(1,2)").a(b)
t=r.e
s=r.r
while(t!=null){b.$2(t.a,t.b)
if(s!==r.r)throw A.a(A.w(r))
t=t.c}},
a4(a,b,c){var t,s=A.l(this)
s.c.a(b)
s.y[1].a(c)
t=a[b]
if(t==null)a[b]=this.a_(b,c)
else t.b=c},
a_(a,b){var t=this,s=A.l(t),r=new A.bX(s.c.a(a),s.y[1].a(b))
if(t.e==null)t.e=t.f=r
else t.f=t.f.c=r;++t.a
t.r=t.r+1&1073741823
return r},
a1(a){return J.bK(a)&1073741823},
a6(a,b){return a[this.a1(b)]},
R(a,b){var t,s
if(a==null)return-1
t=a.length
for(s=0;s<t;++s)if(J.av(a[s].a,b))return s
return-1},
h(a){return A.d2(this)},
Z(){var t=Object.create(null)
t["<non-identifier-key>"]=t
delete t["<non-identifier-key>"]
return t},
$icw:1}
A.bX.prototype={}
A.a8.prototype={
gk(a){return this.a.a},
gq(a){return this.a.a===0},
gp(a){var t=this.a
return new A.aG(t,t.r,t.e,this.$ti.j("aG<1>"))}}
A.aG.prototype={
gn(){return this.d},
m(){var t,s=this,r=s.a
if(s.b!==r.r)throw A.a(A.w(r))
t=s.c
if(t==null){s.d=null
return!1}else{s.d=t.a
s.c=t.c
return!0}},
$iB:1}
A.aE.prototype={
gk(a){return this.a.a},
gq(a){return this.a.a===0},
gp(a){var t=this.a
return new A.aF(t,t.r,t.e,this.$ti.j("aF<1,2>"))}}
A.aF.prototype={
gn(){var t=this.d
t.toString
return t},
m(){var t,s=this,r=s.a
if(s.b!==r.r)throw A.a(A.w(r))
t=s.c
if(t==null){s.d=null
return!1}else{s.d=new A.Z(t.a,t.b,s.$ti.j("Z<1,2>"))
s.c=t.c
return!0}},
$iB:1}
A.aB.prototype={
a1(a){return A.fK(a)&1073741823},
R(a,b){var t,s
if(a==null)return-1
t=a.length
for(s=0;s<t;++s)if(J.av(a[s].a,b))return s
return-1}}
A.bk.prototype={
h(a){return"RegExp/"+this.a+"/"+this.b.flags},
aE(a){var t=this.b.exec(a)
if(t==null)return null
return new A.cg(t)},
$ic1:1,
$ieF:1}
A.cg.prototype={}
A.G.prototype={
j(a){return A.ci(v.typeUniverse,this,a)},
D(a){return A.f1(v.typeUniverse,this,a)}}
A.bB.prototype={}
A.bG.prototype={
h(a){return A.y(this.a,null)}}
A.bA.prototype={
h(a){return this.a}}
A.aX.prototype={}
A.ac.prototype={
gp(a){var t=this,s=new A.aV(t,t.r,A.l(t).j("aV<1>"))
s.c=t.e
return s},
gk(a){return this.a},
gq(a){return this.a===0},
gC(a){return this.a!==0},
i(a,b){var t,s,r=this
A.l(r).c.a(b)
if(typeof b=="string"&&b!=="__proto__"){t=r.b
return r.a5(t==null?r.b=A.cz():t,b)}else if(typeof b=="number"&&(b&1073741823)===b){s=r.c
return r.a5(s==null?r.c=A.cz():s,b)}else return r.aj(b)},
aj(a){var t,s,r,q=this
A.l(q).c.a(a)
t=q.d
if(t==null)t=q.d=A.cz()
s=q.al(a)
r=t[s]
if(r==null)t[s]=[q.V(a)]
else{if(q.am(r,a)>=0)return!1
r.push(q.V(a))}return!0},
a5(a,b){A.l(this).c.a(b)
if(u.q.a(a[b])!=null)return!1
a[b]=this.V(b)
return!0},
V(a){var t=this,s=new A.bF(A.l(t).c.a(a))
if(t.e==null)t.e=t.f=s
else t.f=t.f.b=s;++t.a
t.r=t.r+1&1073741823
return s},
al(a){return J.bK(a)&1073741823},
am(a,b){var t,s
if(a==null)return-1
t=a.length
for(s=0;s<t;++s)if(J.av(a[s].a,b))return s
return-1}}
A.bF.prototype={}
A.aV.prototype={
gn(){var t=this.d
return t==null?this.$ti.c.a(t):t},
m(){var t=this,s=t.c,r=t.a
if(t.b!==r.r)throw A.a(A.w(r))
else if(s==null){t.d=null
return!1}else{t.d=t.$ti.j("1?").a(s.a)
t.c=s.b
return!0}},
$iB:1}
A.C.prototype={
gp(a){var t=this
return new A.Q(t,t.gk(t),A.l(t).j("Q<C.E>"))},
v(a,b){return this.l(0,b)},
gq(a){return this.gk(this)===0},
gC(a){return!this.gq(this)},
P(a,b){var t,s,r=this
A.l(r).j("A(C.E)").a(b)
t=r.gk(r)
for(s=0;s<t;++s){if(!b.$1(r.l(0,s)))return!1
if(t!==r.gk(r))throw A.a(A.w(r))}return!0},
aK(a){var t,s=this,r=A.d0(A.l(s).j("C.E"))
for(t=0;t<s.gk(s);++t)r.i(0,s.l(0,t))
return r},
O(a,b){return new A.L(this,A.l(this).j("@<C.E>").D(b).j("L<1,2>"))},
h(a){return A.ct(this,"[","]")}}
A.q.prototype={
K(a,b){var t,s,r,q=A.l(this)
q.j("~(q.K,q.V)").a(b)
for(t=this.gH(),t=t.gp(t),q=q.j("q.V");t.m();){s=t.gn()
r=this.l(0,s)
b.$2(s,r==null?q.a(r):r)}},
gk(a){var t=this.gH()
return t.gk(t)},
gq(a){var t=this.gH()
return t.gq(t)},
h(a){return A.d2(this)},
$ia9:1}
A.c_.prototype={
$2(a,b){var t,s=this.a
if(!s.a)this.b.a+=", "
s.a=!1
s=this.b
t=A.h(a)
s.a=(s.a+=t)+": "
t=A.h(b)
s.a+=t},
$S:0}
A.R.prototype={
gq(a){return this.gk(this)===0},
gC(a){return this.gk(this)!==0},
h(a){return A.ct(this,"{","}")},
L(a,b){var t,s,r=this.gp(this)
if(!r.m())return""
t=J.aj(r.gn())
if(!r.m())return t
if(b.length===0){s=t
do s+=A.h(r.gn())
while(r.m())}else{s=t
do s=s+b+A.h(r.gn())
while(r.m())}return s.charCodeAt(0)==0?s:s},
v(a,b){var t,s
A.da(b,"index")
t=this.gp(this)
for(s=b;t.m();){if(s===0)return t.gn();--s}throw A.a(A.cs(b,b-s,this,"index"))},
$ij:1,
$id:1}
A.aW.prototype={}
A.bC.prototype={
l(a,b){var t,s=this.b
if(s==null)return this.c.l(0,b)
else if(typeof b!="string")return null
else{t=s[b]
return typeof t=="undefined"?this.ao(b):t}},
gk(a){return this.b==null?this.c.a:this.M().length},
gq(a){return this.gk(0)===0},
gH(){if(this.b==null){var t=this.c
return new A.a8(t,A.l(t).j("a8<1>"))}return new A.bD(this)},
K(a,b){var t,s,r,q,p=this
u.F.a(b)
if(p.b==null)return p.c.K(0,b)
t=p.M()
for(s=0;s<t.length;++s){r=t[s]
q=p.b[r]
if(typeof q=="undefined"){q=A.cl(p.a[r])
p.b[r]=q}b.$2(r,q)
if(t!==p.c)throw A.a(A.w(p))}},
M(){var t=u.p.a(this.c)
if(t==null)t=this.c=A.n(Object.keys(this.a),u.s)
return t},
ao(a){var t
if(!Object.prototype.hasOwnProperty.call(this.a,a))return null
t=A.cl(this.a[a])
return this.b[a]=t}}
A.bD.prototype={
gk(a){return this.a.gk(0)},
v(a,b){var t=this.a
if(t.b==null)t=t.gH().v(0,b)
else{t=t.M()
if(!(b>=0&&b<t.length))return A.b(t,b)
t=t[b]}return t},
gp(a){var t=this.a
if(t.b==null){t=t.gH()
t=t.gp(t)}else{t=t.M()
t=new J.a4(t,t.length,A.H(t).j("a4<1>"))}return t}}
A.b8.prototype={}
A.ba.prototype={}
A.aC.prototype={
h(a){var t=A.bc(this.a)
return(this.b!=null?"Converting object to an encodable object failed:":"Converting object did not return an encodable object:")+" "+t}}
A.bm.prototype={
h(a){return"Cyclic error in JSON stringify"}}
A.bU.prototype={
a9(a,b){var t=A.fA(a,this.gaA().a)
return t},
aa(a,b){var t=A.eM(a,this.gaB().b,null)
return t},
gaB(){return B.H},
gaA(){return B.G}}
A.bW.prototype={}
A.bV.prototype={}
A.ce.prototype={
ad(a){var t,s,r,q,p,o,n=a.length
for(t=this.c,s=0,r=0;r<n;++r){q=a.charCodeAt(r)
if(q>92){if(q>=55296){p=q&64512
if(p===55296){o=r+1
o=!(o<n&&(a.charCodeAt(o)&64512)===56320)}else o=!1
if(!o)if(p===56320){p=r-1
p=!(p>=0&&(a.charCodeAt(p)&64512)===55296)}else p=!1
else p=!0
if(p){if(r>s)t.a+=B.c.F(a,s,r)
s=r+1
p=A.o(92)
t.a+=p
p=A.o(117)
t.a+=p
p=A.o(100)
t.a+=p
p=q>>>8&15
p=A.o(p<10?48+p:87+p)
t.a+=p
p=q>>>4&15
p=A.o(p<10?48+p:87+p)
t.a+=p
p=q&15
p=A.o(p<10?48+p:87+p)
t.a+=p}}continue}if(q<32){if(r>s)t.a+=B.c.F(a,s,r)
s=r+1
p=A.o(92)
t.a+=p
switch(q){case 8:p=A.o(98)
t.a+=p
break
case 9:p=A.o(116)
t.a+=p
break
case 10:p=A.o(110)
t.a+=p
break
case 12:p=A.o(102)
t.a+=p
break
case 13:p=A.o(114)
t.a+=p
break
default:p=A.o(117)
t.a+=p
p=A.o(48)
t.a=(t.a+=p)+p
p=q>>>4&15
p=A.o(p<10?48+p:87+p)
t.a+=p
p=q&15
p=A.o(p<10?48+p:87+p)
t.a+=p
break}}else if(q===34||q===92){if(r>s)t.a+=B.c.F(a,s,r)
s=r+1
p=A.o(92)
t.a+=p
p=A.o(q)
t.a+=p}}if(s===0)t.a+=a
else if(s<n)t.a+=B.c.F(a,s,n)},
U(a){var t,s,r,q
for(t=this.a,s=t.length,r=0;r<s;++r){q=t[r]
if(a==null?q==null:a===q)throw A.a(new A.bm(a,null))}B.a.i(t,a)},
T(a){var t,s,r,q,p=this
if(p.ac(a))return
p.U(a)
try{t=p.b.$1(a)
if(!p.ac(t)){r=A.d_(a,null,p.ga7())
throw A.a(r)}r=p.a
if(0>=r.length)return A.b(r,-1)
r.pop()}catch(q){s=A.co(q)
r=A.d_(a,s,p.ga7())
throw A.a(r)}},
ac(a){var t,s,r=this
if(typeof a=="number"){if(!isFinite(a))return!1
r.c.a+=B.e.h(a)
return!0}else if(a===!0){r.c.a+="true"
return!0}else if(a===!1){r.c.a+="false"
return!0}else if(a==null){r.c.a+="null"
return!0}else if(typeof a=="string"){t=r.c
t.a+='"'
r.ad(a)
t.a+='"'
return!0}else if(u.j.b(a)){r.U(a)
r.aO(a)
t=r.a
if(0>=t.length)return A.b(t,-1)
t.pop()
return!0}else if(a instanceof A.q){r.U(a)
s=r.aP(a)
t=r.a
if(0>=t.length)return A.b(t,-1)
t.pop()
return s}else return!1},
aO(a){var t,s,r=this.c
r.a+="["
t=J.at(a)
if(t.gC(a)){this.T(t.l(a,0))
for(s=1;s<t.gk(a);++s){r.a+=","
this.T(t.l(a,s))}}r.a+="]"},
aP(a){var t,s,r,q,p,o,n=this,m={}
if(a.gq(a)){n.c.a+="{}"
return!0}t=a.gk(a)*2
s=A.d1(t,null,u.X)
r=m.a=0
m.b=!0
a.K(0,new A.cf(m,s))
if(!m.b)return!1
q=n.c
q.a+="{"
for(p='"';r<t;r+=2,p=',"'){q.a+=p
n.ad(A.F(s[r]))
q.a+='":'
o=r+1
if(!(o<t))return A.b(s,o)
n.T(s[o])}q.a+="}"
return!0}}
A.cf.prototype={
$2(a,b){var t,s
if(typeof a!="string")this.a.b=!1
t=this.b
s=this.a
B.a.A(t,s.a++,a)
B.a.A(t,s.a++,b)},
$S:0}
A.cd.prototype={
ga7(){var t=this.c.a
return t.charCodeAt(0)==0?t:t}}
A.a6.prototype={
J(a,b){if(b==null)return!1
return b instanceof A.a6&&this.a===b.a&&this.b===b.b&&this.c===b.c},
gt(a){return A.ez(this.a,this.b)},
E(a,b){var t
u.k.a(b)
t=B.b.E(this.a,b.a)
if(t!==0)return t
return B.b.E(this.b,b.b)},
h(a){var t=this,s=A.cW(A.bq(t)),r=A.M(A.d8(t)),q=A.M(A.d4(t)),p=A.M(A.d5(t)),o=A.M(A.d7(t)),n=A.M(A.d9(t)),m=A.bP(A.d6(t)),l=t.b,k=l===0?"":A.bP(l)
l=s+"-"+r
if(t.c)return l+"-"+q+" "+p+":"+o+":"+n+"."+m+k+"Z"
else return l+"-"+q+" "+p+":"+o+":"+n+"."+m+k},
aI(){var t=this,s=A.bq(t)>=-9999&&A.bq(t)<=9999?A.cW(A.bq(t)):A.el(A.bq(t)),r=A.M(A.d8(t)),q=A.M(A.d4(t)),p=A.M(A.d5(t)),o=A.M(A.d7(t)),n=A.M(A.d9(t)),m=A.bP(A.d6(t)),l=t.b,k=l===0?"":A.bP(l)
l=s+"-"+r
if(t.c)return l+"-"+q+"T"+p+":"+o+":"+n+"."+m+k+"Z"
else return l+"-"+q+"T"+p+":"+o+":"+n+"."+m+k},
$iv:1}
A.bQ.prototype={
$1(a){if(a==null)return 0
return A.bJ(a)},
$S:1}
A.bR.prototype={
$1(a){var t,s,r
if(a==null)return 0
for(t=a.length,s=0,r=0;r<6;++r){s*=10
if(r<t){if(!(r<t))return A.b(a,r)
s+=a.charCodeAt(r)^48}}return s},
$S:1}
A.X.prototype={
J(a,b){if(b==null)return!1
return b instanceof A.X&&this.a===b.a},
gt(a){return B.b.gt(this.a)},
E(a,b){return B.b.E(this.a,u.w.a(b).a)},
h(a){var t,s,r,q=this.a,p=q%36e8,o=B.b.N(p,6e7)
p%=6e7
t=o<10?"0":""
s=B.b.N(p,1e6)
r=s<10?"0":""
return""+(q/36e8|0)+":"+t+o+":"+r+s+"."+B.c.ab(B.b.h(p%1e6),6,"0")},
$iv:1}
A.cb.prototype={
h(a){return this.W()}}
A.k.prototype={}
A.b5.prototype={
h(a){var t=this.a
if(t!=null)return"Assertion failed: "+A.bc(t)
return"Assertion failed"}}
A.aR.prototype={}
A.U.prototype={
gY(){return"Invalid argument"+(!this.a?"(s)":"")},
gX(){return""},
h(a){var t=this,s=t.c,r=s==null?"":" ("+s+")",q=t.d,p=q==null?"":": "+q,o=t.gY()+r+p
if(!t.a)return o
return o+t.gX()+": "+A.bc(t.ga2())},
ga2(){return this.b}}
A.aM.prototype={
ga2(){return A.dt(this.b)},
gY(){return"RangeError"},
gX(){var t,s=this.e,r=this.f
if(s==null)t=r!=null?": Not less than or equal to "+A.h(r):""
else if(r==null)t=": Not greater than or equal to "+A.h(s)
else if(r>s)t=": Not in inclusive range "+A.h(s)+".."+A.h(r)
else t=r<s?": Valid value range is empty":": Only valid value is "+A.h(s)
return t}}
A.bf.prototype={
ga2(){return A.ar(this.b)},
gY(){return"RangeError"},
gX(){if(A.ar(this.b)<0)return": index must not be negative"
var t=this.f
if(t===0)return": no indices are valid"
return": index should be less than "+t},
gk(a){return this.f}}
A.aS.prototype={
h(a){return"Unsupported operation: "+this.a}}
A.bv.prototype={
h(a){return"Bad state: "+this.a}}
A.b9.prototype={
h(a){var t=this.a
if(t==null)return"Concurrent modification during iteration."
return"Concurrent modification during iteration: "+A.bc(t)+"."}}
A.bp.prototype={
h(a){return"Out of Memory"},
$ik:1}
A.aQ.prototype={
h(a){return"Stack Overflow"},
$ik:1}
A.cc.prototype={
h(a){return"Exception: "+this.a}}
A.bd.prototype={
h(a){var t=this.a,s=""!==t?"FormatException: "+t:"FormatException",r=this.b
if(typeof r=="string"){if(r.length>78)r=B.c.F(r,0,75)+"..."
return s+"\n"+r}else return s}}
A.d.prototype={
O(a,b){return A.e9(this,A.l(this).j("d.E"),b)},
P(a,b){var t
A.l(this).j("A(d.E)").a(b)
for(t=this.gp(this);t.m();)if(!b.$1(t.gn()))return!1
return!0},
gk(a){var t,s=this.gp(this)
for(t=0;s.m();)++t
return t},
gq(a){return!this.gp(this).m()},
gC(a){return!this.gq(this)},
v(a,b){var t,s
A.da(b,"index")
t=this.gp(this)
for(s=b;t.m();){if(s===0)return t.gn();--s}throw A.a(A.cs(b,b-s,this,"index"))},
h(a){return A.ep(this,"(",")")}}
A.Z.prototype={
h(a){return"MapEntry("+A.h(this.a)+": "+A.h(this.b)+")"}}
A.aJ.prototype={
gt(a){return A.f.prototype.gt.call(this,0)},
h(a){return"null"}}
A.f.prototype={$if:1,
J(a,b){return this===b},
gt(a){return A.aL(this)},
h(a){return"Instance of '"+A.br(this)+"'"},
gI(a){return A.fR(this)},
toString(){return this.h(this)}}
A.aq.prototype={
gk(a){return this.a.length},
h(a){var t=this.a
return t.charCodeAt(0)==0?t:t},
$ieJ:1}
A.K.prototype={
h(a){return"at "+this.a+": "+this.b}}
A.bE.prototype={}
A.e.prototype={
h(a){return this.a+": "+this.b}}
A.bz.prototype={}
A.bO.prototype={
$1(a){return u.G.a(a).b},
$S:2}
A.bN.prototype={
$1(a){return typeof a=="string"},
$S:3}
A.bM.prototype={
h(a){var t=this.a
return"ContentPackException: "+t.length+" issue(s)\n"+B.a.L(t,"\n")}}
A.bo.prototype={$icy:1}
A.p.prototype={
W(){return"Category."+this.b}}
A.aO.prototype={
W(){return"ReviewStatus."+this.b}}
A.c3.prototype={}
A.aD.prototype={}
A.bs.prototype={
a0(a,b){var t
if(B.f.u(0,a))return null
t=this.a.l(0,a)
if(t==null||b<t.w)return null
return t},
$icy:1}
A.D.prototype={
h(a){return this.a+" "+B.e.aL(this.b,2)}}
A.aa.prototype={
W(){return"RetryReason."+this.b}}
A.bS.prototype={}
A.bu.prototype={}
A.a0.prototype={}
A.c4.prototype={
az(a){var t,s,r,q,p,o,n,m,l,k
u.L.a(a)
if(a.length===0)return B.W
if(B.a.av(a,new A.c5()))return B.X
t=A.ex(a,u.c)
B.a.af(t,new A.c6())
s=B.a.gaD(t)
r=s.b
q=this.b
if(r<q.b)return B.Y
if(t.length>1){p=t[1]
t=this.a
o=q.a
n=t.a0(s.a,o)
m=n==null?null:n.a
t=t.a0(p.a,o)
l=t==null?null:t.a
if(!(m!=null&&m===l)&&r-p.b<0.15)return B.Z}k=this.a.a0(s.a,q.a)
if(k==null)return B.a_
return new A.bu(k,r)}}
A.c5.prototype={
$1(a){u.c.a(a)
return a.b>=0.2&&B.f.u(0,a.a)},
$S:4}
A.c6.prototype={
$2(a,b){var t=u.c
t.a(a)
return B.e.E(t.a(b).b,a.b)},
$S:5}
A.c8.prototype={}
A.bL.prototype={}
A.bb.prototype={}
A.cm.prototype={
$1(a){return A.ck(this.a.l(0,a))},
$S:6};(function aliases(){var t=J.Y.prototype
t.ai=t.h})();(function installTearOffs(){var t=hunkHelpers._static_2,s=hunkHelpers._static_1,r=hunkHelpers.installStaticTearOff
t(J,"fn","eq",7)
s(A,"fN","fd",8)
s(A,"fJ","e6",9)
r(A,"cG",4,null,["$4"],["fc"],10,0)})();(function inheritance(){var t=hunkHelpers.mixin,s=hunkHelpers.inherit,r=hunkHelpers.inheritMany
s(A.f,null)
r(A.f,[A.cu,J.bg,A.aP,J.a4,A.d,A.aw,A.k,A.c7,A.Q,A.ab,A.R,A.c9,A.c0,A.V,A.q,A.bX,A.aG,A.aF,A.bk,A.cg,A.G,A.bB,A.bG,A.bF,A.aV,A.C,A.b8,A.ba,A.ce,A.a6,A.X,A.cb,A.bp,A.aQ,A.cc,A.bd,A.Z,A.aJ,A.aq,A.K,A.bE,A.e,A.bz,A.bM,A.bo,A.c3,A.aD,A.bs,A.D,A.bS,A.c4,A.c8,A.bL,A.bb])
r(J.bg,[J.bi,J.az,J.ap,J.an,J.a7])
r(J.ap,[J.Y,J.i])
r(J.Y,[J.c2,J.a1,J.aA])
s(J.bh,A.aP)
s(J.bT,J.i)
r(J.an,[J.ay,J.bj])
r(A.d,[A.a2,A.j])
r(A.a2,[A.a5,A.b0])
s(A.aU,A.a5)
s(A.aT,A.b0)
s(A.L,A.aT)
r(A.k,[A.bn,A.aR,A.bl,A.by,A.bt,A.bA,A.aC,A.b5,A.U,A.aS,A.bv,A.b9])
r(A.j,[A.P,A.a8,A.aE])
r(A.P,[A.aI,A.bD])
r(A.R,[A.al,A.aW])
r(A.al,[A.W,A.ax])
s(A.aK,A.aR)
r(A.V,[A.b7,A.bx,A.bQ,A.bR,A.bO,A.bN,A.c5,A.cm])
r(A.bx,[A.bw,A.ak])
r(A.q,[A.N,A.bC])
s(A.aB,A.N)
s(A.aX,A.bA)
s(A.ac,A.aW)
r(A.b7,[A.c_,A.cf,A.c6])
s(A.bm,A.aC)
s(A.bU,A.b8)
r(A.ba,[A.bW,A.bV])
s(A.cd,A.ce)
r(A.U,[A.aM,A.bf])
r(A.cb,[A.p,A.aO,A.aa])
r(A.bS,[A.bu,A.a0])
t(A.b0,A.C)})()
var v={G:typeof self!="undefined"?self:globalThis,typeUniverse:{eC:new Map(),tR:{},eT:{},tPV:{},sEA:[]},mangledGlobalNames:{t:"int",I:"double",u:"num",c:"String",A:"bool",aJ:"Null",O:"List",f:"Object",a9:"Map",ao:"JSObject"},mangledNames:{},types:["~(f?,f?)","t(c?)","c(p)","A(f?)","A(D)","t(D,D)","I(c)","t(@,@)","@(@)","A(c)","c(c,c,t,I)"],arrayRti:Symbol("$ti")}
A.f0(v.typeUniverse,JSON.parse('{"aA":"Y","c2":"Y","a1":"Y","bi":{"A":[],"S":[]},"az":{"S":[]},"ap":{"ao":[]},"Y":{"ao":[]},"i":{"O":["1"],"j":["1"],"ao":[],"d":["1"]},"bh":{"aP":[]},"bT":{"i":["1"],"O":["1"],"j":["1"],"ao":[],"d":["1"]},"a4":{"B":["1"]},"an":{"I":[],"u":[],"v":["u"]},"ay":{"I":[],"t":[],"u":[],"v":["u"],"S":[]},"bj":{"I":[],"u":[],"v":["u"],"S":[]},"a7":{"c":[],"v":["c"],"c1":[],"S":[]},"a2":{"d":["2"]},"aw":{"B":["2"]},"a5":{"a2":["1","2"],"d":["2"],"d.E":"2"},"aU":{"a5":["1","2"],"a2":["1","2"],"j":["2"],"d":["2"],"d.E":"2"},"aT":{"C":["2"],"O":["2"],"a2":["1","2"],"j":["2"],"d":["2"]},"L":{"aT":["1","2"],"C":["2"],"O":["2"],"a2":["1","2"],"j":["2"],"d":["2"],"C.E":"2","d.E":"2"},"bn":{"k":[]},"j":{"d":["1"]},"P":{"j":["1"],"d":["1"]},"Q":{"B":["1"]},"aI":{"P":["2"],"j":["2"],"d":["2"],"P.E":"2","d.E":"2"},"ab":{"B":["1"]},"al":{"R":["1"],"j":["1"],"d":["1"]},"W":{"al":["1"],"R":["1"],"j":["1"],"d":["1"]},"ax":{"al":["1"],"R":["1"],"j":["1"],"d":["1"]},"aK":{"k":[]},"bl":{"k":[]},"by":{"k":[]},"V":{"am":[]},"b7":{"am":[]},"bx":{"am":[]},"bw":{"am":[]},"ak":{"am":[]},"bt":{"k":[]},"N":{"q":["1","2"],"cw":["1","2"],"a9":["1","2"],"q.K":"1","q.V":"2"},"a8":{"j":["1"],"d":["1"],"d.E":"1"},"aG":{"B":["1"]},"aE":{"j":["Z<1,2>"],"d":["Z<1,2>"],"d.E":"Z<1,2>"},"aF":{"B":["Z<1,2>"]},"aB":{"N":["1","2"],"q":["1","2"],"cw":["1","2"],"a9":["1","2"],"q.K":"1","q.V":"2"},"bk":{"eF":[],"c1":[]},"bA":{"k":[]},"aX":{"k":[]},"ac":{"R":["1"],"j":["1"],"d":["1"]},"aV":{"B":["1"]},"q":{"a9":["1","2"]},"R":{"j":["1"],"d":["1"]},"aW":{"R":["1"],"j":["1"],"d":["1"]},"bC":{"q":["c","@"],"a9":["c","@"],"q.K":"c","q.V":"@"},"bD":{"P":["c"],"j":["c"],"d":["c"],"P.E":"c","d.E":"c"},"aC":{"k":[]},"bm":{"k":[]},"a6":{"v":["a6"]},"I":{"u":[],"v":["u"]},"X":{"v":["X"]},"t":{"u":[],"v":["u"]},"u":{"v":["u"]},"c":{"v":["c"],"c1":[]},"b5":{"k":[]},"aR":{"k":[]},"U":{"k":[]},"aM":{"k":[]},"bf":{"k":[]},"aS":{"k":[]},"bv":{"k":[]},"b9":{"k":[]},"bp":{"k":[]},"aQ":{"k":[]},"aq":{"eJ":[]},"bo":{"cy":[]},"bs":{"cy":[]}}'))
A.f_(v.typeUniverse,JSON.parse('{"b0":2,"aW":1,"b8":2,"ba":2}'))
var u=(function rtii(){var t=A.b1
return{G:t("p"),V:t("v<@>"),M:t("W<c>"),e:t("e"),k:t("a6"),w:t("X"),O:t("j<@>"),C:t("k"),Z:t("am"),W:t("d<@>"),U:t("i<K>"),n:t("i<e>"),D:t("i<bb>"),a:t("i<aD>"),J:t("i<a9<c,f>>"),x:t("i<D>"),s:t("i<c>"),h:t("i<bE>"),b:t("i<@>"),t:t("i<t>"),T:t("az"),m:t("ao"),g:t("aA"),z:t("aD"),L:t("O<D>"),j:t("O<@>"),d:t("a9<c,@>"),f:t("a9<c,f?>"),Q:t("aI<p,c>"),P:t("aJ"),K:t("f"),c:t("D"),Y:t("h8"),N:t("c"),_:t("c(p)"),R:t("S"),o:t("a1"),y:t("A"),i:t("I"),S:t("t"),l:t("cX<aJ>?"),A:t("ao?"),p:t("O<@>?"),X:t("f?"),v:t("c?"),q:t("bF?"),u:t("A?"),I:t("I?"),B:t("t?"),E:t("u?"),H:t("u"),F:t("~(c,@)")}})();(function constants(){var t=hunkHelpers.makeConstList
B.E=J.bg.prototype
B.a=J.i.prototype
B.b=J.ay.prototype
B.e=J.an.prototype
B.c=J.a7.prototype
B.F=J.ap.prototype
B.m=new A.K(0,"words must be separated by single spaces, no padding")
B.n=function getTagFallback(o) {
  var s = Object.prototype.toString.call(o);
  return s.substring(8, s.length - 1);
}
B.d=new A.bU()
B.o=new A.bp()
B.a4=new A.c7()
B.z=new A.e("entries","must be a non-empty list")
B.A=new A.e("schemaVersion","must be 1")
B.B=new A.e("language",'must be "ar"')
B.C=new A.e("packId","must be a lowercase slug")
B.a5=new A.X(4e6)
B.a6=new A.X(9e8)
B.G=new A.bV(null)
B.H=new A.bW(null)
B.p=new A.p(0,"animal")
B.q=new A.p(1,"food")
B.r=new A.p(2,"household")
B.t=new A.p(3,"furniture")
B.u=new A.p(4,"toy")
B.v=new A.p(5,"vehicle")
B.w=new A.p(6,"nature")
B.x=new A.p(7,"school")
B.y=new A.p(8,"clothing")
B.i=t([B.p,B.q,B.r,B.t,B.u,B.v,B.w,B.x,B.y],A.b1("i<p>"))
B.V=new A.aO(0,"draft")
B.h=new A.aO(1,"approved")
B.I=t([B.V,B.h],A.b1("i<aO>"))
B.D=new A.e("$","pack must be a JSON object")
B.J=t([B.D],u.n)
B.K=t([],u.a)
B.j=t([],u.s)
B.l=new A.K(0,"empty text")
B.L=t([B.l],u.U)
B.Q=new A.aa(0,"nothingSeen")
B.W=new A.a0(B.Q)
B.R=new A.aa(1,"blockedInView")
B.X=new A.a0(B.R)
B.S=new A.aa(2,"lowConfidence")
B.Y=new A.a0(B.S)
B.T=new A.aa(3,"ambiguous")
B.Z=new A.a0(B.T)
B.U=new A.aa(4,"notInLexicon")
B.a_=new A.a0(B.U)
B.P={status:0,reviewer:1,date:2}
B.a0=new A.W(B.P,3,u.M)
B.O={person:0,knife:1,scissors:2,"wine glass":3,gun:4,pistol:5,rifle:6,cigarette:7,syringe:8,pill:9,medicine:10,lighter:11,razor:12}
B.f=new A.W(B.O,13,u.M)
B.N={id:0,visionLabels:1,arabic:2,root:3,relatedWords:4,english:5,category:6,minAge:7,audio:8,review:9}
B.a1=new A.W(B.N,10,u.M)
B.k=new A.ax([3,6],A.b1("ax<t>"))
B.M={schemaVersion:0,packId:1,language:2,entries:3}
B.a2=new A.W(B.M,4,u.M)
B.a3=A.h_("f")})();(function staticFields(){$.z=A.n([],A.b1("i<f>"))
$.d3=null
$.cS=null
$.cR=null
$.dB=null
$.dD=null})();(function lazyInitializers(){var t=hunkHelpers.lazyFinal
t($,"h6","dM",()=>A.dF("_$dart_dartClosure"))
t($,"h5","cL",()=>A.dF("_$dart_dartClosure_dartJSInterop"))
t($,"hk","dZ",()=>A.n([new J.bh()],A.b1("i<aP>")))
t($,"h9","dO",()=>A.T(A.ca({
toString:function(){return"$receiver$"}})))
t($,"ha","dP",()=>A.T(A.ca({$method$:null,
toString:function(){return"$receiver$"}})))
t($,"hb","dQ",()=>A.T(A.ca(null)))
t($,"hc","dR",()=>A.T(function(){var $argumentsExpr$="$arguments$"
try{null.$method$($argumentsExpr$)}catch(s){return s.message}}()))
t($,"hf","dU",()=>A.T(A.ca(void 0)))
t($,"hg","dV",()=>A.T(function(){var $argumentsExpr$="$arguments$"
try{(void 0).$method$($argumentsExpr$)}catch(s){return s.message}}()))
t($,"he","dT",()=>A.T(A.de(null)))
t($,"hd","dS",()=>A.T(function(){try{null.$method$}catch(s){return s.message}}()))
t($,"hi","dX",()=>A.T(A.de(void 0)))
t($,"hh","dW",()=>A.T(function(){try{(void 0).$method$}catch(s){return s.message}}()))
t($,"h7","dN",()=>A.aN("^([+-]?\\d{4,6})-?(\\d\\d)-?(\\d\\d)(?:[ T](\\d\\d)(?::?(\\d\\d)(?::?(\\d\\d)(?:[.,](\\d+))?)?)?( ?[zZ]| ?([-+])(\\d\\d)(?::?(\\d\\d))?)?)?$"))
t($,"hj","dY",()=>A.cJ(B.a3))
t($,"h3","cK",()=>A.aN("^[a-z][a-z0-9_]{0,47}$"))
t($,"h4","dL",()=>A.aN("^[a-z][a-z0-9 ]{0,47}$"))
t($,"h1","dJ",()=>A.aN("^[A-Za-z][A-Za-z '\\-]{0,47}$"))
t($,"h0","dI",()=>A.aN("^audio/ar/[a-z0-9_]+\\.opus$"))
t($,"h2","dK",()=>A.aN("^\\d{4}-\\d{2}-\\d{2}$"))})();(function nativeSupport(){!function(){var t=function(a){var n={}
n[a]=1
return Object.keys(hunkHelpers.convertToFastObject(n))[0]}
v.getIsolateTag=function(a){return t("___dart_"+a+v.isolateTag)}
var s="___dart_isolate_tags_"
var r=Object[s]||(Object[s]=Object.create(null))
var q="_ZxYxX"
for(var p=0;;p++){var o=t(q+"_"+p+"_")
if(!(o in r)){r[o]=1
v.isolateTag=o
break}}}()
hunkHelpers.setOrUpdateInterceptorsByTag({})
hunkHelpers.setOrUpdateLeafTags({})})()
Function.prototype.$0=function(){return this()}
Function.prototype.$1=function(a){return this(a)}
Function.prototype.$2=function(a,b){return this(a,b)}
Function.prototype.$3=function(a,b,c){return this(a,b,c)}
Function.prototype.$4=function(a,b,c,d){return this(a,b,c,d)}
Function.prototype.$1$0=function(){return this()}
convertAllToFastObject(w)
convertToFastObject($);(function(a){if(typeof document==="undefined"){a(null)
return}if(typeof document.currentScript!="undefined"){a(document.currentScript)
return}var t=document.scripts
function onLoad(b){for(var r=0;r<t.length;++r){t[r].removeEventListener("load",onLoad,false)}a(b.target)}for(var s=0;s<t.length;++s){t[s].addEventListener("load",onLoad,false)}})(function(a){v.currentScript=a
var t=A.fV
if(typeof dartMainRunner==="function"){dartMainRunner(t,[])}else{t([])}})})()