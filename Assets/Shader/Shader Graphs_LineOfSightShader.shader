Shader "Shader Graphs/LineOfSightShader" {
	Properties {
		[NoScaleOffset] _SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D ("Texture2D", 2D) = "white" {}
		[HideInInspector] _QueueOffset ("_QueueOffset", Float) = 0
		[HideInInspector] _QueueControl ("_QueueControl", Float) = -1
		[HideInInspector] [NoScaleOffset] unity_Lightmaps ("unity_Lightmaps", 2DArray) = "" {}
		[HideInInspector] [NoScaleOffset] unity_LightmapsInd ("unity_LightmapsInd", 2DArray) = "" {}
		[HideInInspector] [NoScaleOffset] unity_ShadowMasks ("unity_ShadowMasks", 2DArray) = "" {}
	}
	SubShader {
		Tags { "DisableBatching" = "False" "QUEUE" = "AlphaTest" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
		Pass {
			Name "Universal Forward"
			Tags { "DisableBatching" = "False" "QUEUE" = "AlphaTest" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
			AlphaToMask On
			Cull Front
			HLSLPROGRAM
			#pragma target 3.5
			#pragma vertex vert
			#pragma fragment frag
			float _AlphaToMaskAvailable;
			float2 _GlobalMipBias;
			float4x4 unity_MatrixVP;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			Texture2D _SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D; SamplerState sampler_SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D;
			float4 _SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D_TexelSize;
			#define _TS__SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D _SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D_TexelSize
			float2 InlineUV(float2 u, int wrap, int filt, float4 ts) {
			  if (wrap == 0) u = frac(u); else if (wrap == 1) u = saturate(u); else u = abs(frac(u * 0.5 + 0.5) * 2.0 - 1.0);
			  if (filt == 0 && ts.z > 0) u = (floor(u * ts.zw) + 0.5) * ts.xy;
			  return u;
			}
			struct A {
			  float4 v0 : POSITION0;
			  float4 v1 : NORMAL0;
			  float4 v2 : TANGENT0;
			  float4 v3 : TEXCOORD0;
			};
			struct V {
			  float4 pos : SV_POSITION;
			  float4 i1 : TEXCOORD0;
			  float4 i2 : TEXCOORD1;
			  float4 i3 : TEXCOORD2;
			};
			V vert(A a) {
			  float4 v0 = a.v0;
			  float4 v1 = a.v1;
			  float4 v2 = a.v2;
			  float4 v3 = a.v3;
			  float4 o1 = 0;
			  float4 o2 = 0;
			  float4 o3 = 0;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  r0.xyz = asuint(v0.yyy * unity_ObjectToWorld._m01_m11_m21);
			  r0.xyz = asuint(unity_ObjectToWorld._m00_m10_m20 * v0.xxx + asfloat(r0.xyz));
			  r0.xyz = asuint(unity_ObjectToWorld._m02_m12_m22 * v0.zzz + asfloat(r0.xyz));
			  r0.xyz = asuint(asfloat(r0.xyz) + unity_ObjectToWorld._m03_m13_m23);
			  r1.xyzw = asuint(asfloat(r0.yyyy) * unity_MatrixVP._m01_m11_m21_m31);
			  r1.xyzw = asuint(unity_MatrixVP._m00_m10_m20_m30 * asfloat(r0.xxxx) + asfloat(r1.xyzw));
			  r1.xyzw = asuint(unity_MatrixVP._m02_m12_m22_m32 * asfloat(r0.zzzz) + asfloat(r1.xyzw));
			  o2.xyz = asfloat(r0.xyz);
			  o0.xyzw = asfloat(r1.xyzw) + unity_MatrixVP._m03_m13_m23_m33;
			  o1.xyzw = v3.xyzw;
			  r0.x = asuint(dot(v1.xyz, unity_WorldToObject._m00_m10_m20));
			  r0.y = asuint(dot(v1.xyz, unity_WorldToObject._m01_m11_m21));
			  r0.z = asuint(dot(v1.xyz, unity_WorldToObject._m02_m12_m22));
			  r0.w = asuint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
			  r0.w = asuint(max(asfloat(r0.w), 1.17549435e-38));
			  r0.w = asuint(rsqrt(asfloat(r0.w)));
			  o3.xyz = asfloat(r0.www) * asfloat(r0.xyz);
			  V o; o.pos = o0;
			 o.i1 = o1;
			 o.i2 = o2;
			 o.i3 = o3;
			  return o;
			}
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  r0.xy = asuint(v2.xy * float2(0.0500000007, 0.0500000007));
			  r0.xyzw = asuint(_SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D.SampleBias(sampler_SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D, InlineUV(asfloat(r0.xy), 0, 1, _TS__SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D), _GlobalMipBias.x).xyzw);
			  r0.yz = asuint(v1.yy * float2(55.0, 18.1500015));
			  r0.x = asuint(asfloat(r0.y) * asfloat(r0.x) + asfloat(r0.z));
			  r0.y = asuint(ddx(asfloat(r0.x)));
			  r0.z = asuint(ddy(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) + -0.5);
			  r0.y = asuint(abs(asfloat(r0.z)) + abs(asfloat(r0.y)));
			  r0.z = asuint((-asfloat(r0.y)) * 0.5 + asfloat(r0.x));
			  r0.y = asuint(max(asfloat(r0.y), 9.99999975e-05));
			  r0.y = asuint(asfloat(r0.z) / asfloat(r0.y));
			  r0.y = asuint(saturate(asfloat(r0.y) + 1.0));
			  r0.z = asuint(asfloat(r0.y) + -9.99999975e-05);
			  r0.w = (_AlphaToMaskAvailable != 0.0) ? 0xffffffffu : 0u;
			  r0.x = (r0.w != 0u) ? r0.z : r0.x;
			  o0.w = (r0.w != 0u) ? asfloat(r0.y) : 1.0;
			  r0.x = (asfloat(r0.x) < 0.0) ? 0xffffffffu : 0u;
			  if (r0.x != 0u) discard;
			  o0.xyz = float3(0.0, 0.0, 0.0);
			  return o0;
			}
			ENDHLSL
		}
		Pass {
			Name "DepthOnly"
			Tags { "DisableBatching" = "False" "LIGHTMODE" = "DepthOnly" "QUEUE" = "AlphaTest" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
			ColorMask B
			Cull Front
			HLSLPROGRAM
			#pragma target 3.5
			#pragma vertex vert
			#pragma fragment frag
			float2 _GlobalMipBias;
			float4x4 unity_MatrixVP;
			float4x4 unity_ObjectToWorld;
			Texture2D _SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D; SamplerState sampler_SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D;
			float4 _SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D_TexelSize;
			#define _TS__SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D _SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D_TexelSize
			float2 InlineUV(float2 u, int wrap, int filt, float4 ts) {
			  if (wrap == 0) u = frac(u); else if (wrap == 1) u = saturate(u); else u = abs(frac(u * 0.5 + 0.5) * 2.0 - 1.0);
			  if (filt == 0 && ts.z > 0) u = (floor(u * ts.zw) + 0.5) * ts.xy;
			  return u;
			}
			struct A {
			  float4 v0 : POSITION0;
			  float4 v1 : NORMAL0;
			  float4 v2 : TANGENT0;
			  float4 v3 : TEXCOORD0;
			};
			struct V {
			  float4 pos : SV_POSITION;
			  float4 i1 : TEXCOORD0;
			  float4 i2 : TEXCOORD1;
			};
			V vert(A a) {
			  float4 v0 = a.v0;
			  float4 v1 = a.v1;
			  float4 v2 = a.v2;
			  float4 v3 = a.v3;
			  float4 o1 = 0;
			  float4 o2 = 0;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  r0.xyz = asuint(v0.yyy * unity_ObjectToWorld._m01_m11_m21);
			  r0.xyz = asuint(unity_ObjectToWorld._m00_m10_m20 * v0.xxx + asfloat(r0.xyz));
			  r0.xyz = asuint(unity_ObjectToWorld._m02_m12_m22 * v0.zzz + asfloat(r0.xyz));
			  r0.xyz = asuint(asfloat(r0.xyz) + unity_ObjectToWorld._m03_m13_m23);
			  r1.xyzw = asuint(asfloat(r0.yyyy) * unity_MatrixVP._m01_m11_m21_m31);
			  r1.xyzw = asuint(unity_MatrixVP._m00_m10_m20_m30 * asfloat(r0.xxxx) + asfloat(r1.xyzw));
			  r1.xyzw = asuint(unity_MatrixVP._m02_m12_m22_m32 * asfloat(r0.zzzz) + asfloat(r1.xyzw));
			  o2.xyz = asfloat(r0.xyz);
			  o0.xyzw = asfloat(r1.xyzw) + unity_MatrixVP._m03_m13_m23_m33;
			  o1.xyzw = v3.xyzw;
			  V o; o.pos = o0;
			 o.i1 = o1;
			 o.i2 = o2;
			  return o;
			}
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  r0.xy = asuint(v2.xy * float2(0.0500000007, 0.0500000007));
			  r0.xyzw = asuint(_SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D.SampleBias(sampler_SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D, InlineUV(asfloat(r0.xy), 0, 1, _TS__SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D), _GlobalMipBias.x).xyzw);
			  r0.yz = asuint(v1.yy * float2(55.0, 18.1500015));
			  r0.x = asuint(asfloat(r0.y) * asfloat(r0.x) + asfloat(r0.z));
			  r0.x = asuint(asfloat(r0.x) + -0.5);
			  r0.x = (asfloat(r0.x) < 0.0) ? 0xffffffffu : 0u;
			  if (r0.x != 0u) discard;
			  o0.xyzw = v0.zzzz;
			  return o0;
			}
			ENDHLSL
		}
		Pass {
			Name "DepthNormalsOnly"
			Tags { "DisableBatching" = "False" "LIGHTMODE" = "DepthNormalsOnly" "QUEUE" = "AlphaTest" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
			Cull Front
			HLSLPROGRAM
			#pragma target 3.5
			#pragma vertex vert
			#pragma fragment frag
			float2 _GlobalMipBias;
			float4x4 unity_MatrixVP;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			Texture2D _SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D; SamplerState sampler_SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D;
			float4 _SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D_TexelSize;
			#define _TS__SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D _SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D_TexelSize
			float2 InlineUV(float2 u, int wrap, int filt, float4 ts) {
			  if (wrap == 0) u = frac(u); else if (wrap == 1) u = saturate(u); else u = abs(frac(u * 0.5 + 0.5) * 2.0 - 1.0);
			  if (filt == 0 && ts.z > 0) u = (floor(u * ts.zw) + 0.5) * ts.xy;
			  return u;
			}
			struct A {
			  float4 v0 : POSITION0;
			  float4 v1 : NORMAL0;
			  float4 v2 : TANGENT0;
			  float4 v3 : TEXCOORD0;
			};
			struct V {
			  float4 pos : SV_POSITION;
			  float4 i1 : TEXCOORD0;
			  float4 i2 : TEXCOORD1;
			  float4 i3 : TEXCOORD2;
			};
			V vert(A a) {
			  float4 v0 = a.v0;
			  float4 v1 = a.v1;
			  float4 v2 = a.v2;
			  float4 v3 = a.v3;
			  float4 o1 = 0;
			  float4 o2 = 0;
			  float4 o3 = 0;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  r0.xyz = asuint(v0.yyy * unity_ObjectToWorld._m01_m11_m21);
			  r0.xyz = asuint(unity_ObjectToWorld._m00_m10_m20 * v0.xxx + asfloat(r0.xyz));
			  r0.xyz = asuint(unity_ObjectToWorld._m02_m12_m22 * v0.zzz + asfloat(r0.xyz));
			  r0.xyz = asuint(asfloat(r0.xyz) + unity_ObjectToWorld._m03_m13_m23);
			  r1.xyzw = asuint(asfloat(r0.yyyy) * unity_MatrixVP._m01_m11_m21_m31);
			  r1.xyzw = asuint(unity_MatrixVP._m00_m10_m20_m30 * asfloat(r0.xxxx) + asfloat(r1.xyzw));
			  r1.xyzw = asuint(unity_MatrixVP._m02_m12_m22_m32 * asfloat(r0.zzzz) + asfloat(r1.xyzw));
			  o2.xyz = asfloat(r0.xyz);
			  o0.xyzw = asfloat(r1.xyzw) + unity_MatrixVP._m03_m13_m23_m33;
			  o1.xyzw = v3.xyzw;
			  r0.x = asuint(dot(v1.xyz, unity_WorldToObject._m00_m10_m20));
			  r0.y = asuint(dot(v1.xyz, unity_WorldToObject._m01_m11_m21));
			  r0.z = asuint(dot(v1.xyz, unity_WorldToObject._m02_m12_m22));
			  r0.w = asuint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
			  r0.w = asuint(max(asfloat(r0.w), 1.17549435e-38));
			  r0.w = asuint(rsqrt(asfloat(r0.w)));
			  o3.xyz = asfloat(r0.www) * asfloat(r0.xyz);
			  V o; o.pos = o0;
			 o.i1 = o1;
			 o.i2 = o2;
			 o.i3 = o3;
			  return o;
			}
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  r0.xy = asuint(v2.xy * float2(0.0500000007, 0.0500000007));
			  r0.xyzw = asuint(_SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D.SampleBias(sampler_SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D, InlineUV(asfloat(r0.xy), 0, 1, _TS__SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D), _GlobalMipBias.x).xyzw);
			  r0.yz = asuint(v1.yy * float2(55.0, 18.1500015));
			  r0.x = asuint(asfloat(r0.y) * asfloat(r0.x) + asfloat(r0.z));
			  r0.x = asuint(asfloat(r0.x) + -0.5);
			  r0.x = (asfloat(r0.x) < 0.0) ? 0xffffffffu : 0u;
			  if (r0.x != 0u) discard;
			  r0.x = asuint(dot(v3.xyz, v3.xyz));
			  r0.x = asuint(rsqrt(asfloat(r0.x)));
			  o0.xyz = asfloat(r0.xxx) * v3.xyz;
			  o0.w = 0.0;
			  return o0;
			}
			ENDHLSL
		}
		Pass {
			Name "ShadowCaster"
			Tags { "DisableBatching" = "False" "LIGHTMODE" = "SHADOWCASTER" "QUEUE" = "AlphaTest" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
			ColorMask 0
			Cull Front
			HLSLPROGRAM
			#pragma target 3.5
			#pragma vertex vert
			#pragma fragment frag
			float2 _GlobalMipBias;
			float3 _LightDirection;
			float4 _ShadowBias;
			float4x4 unity_MatrixVP;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			Texture2D _SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D; SamplerState sampler_SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D;
			float4 _SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D_TexelSize;
			#define _TS__SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D _SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D_TexelSize
			float2 InlineUV(float2 u, int wrap, int filt, float4 ts) {
			  if (wrap == 0) u = frac(u); else if (wrap == 1) u = saturate(u); else u = abs(frac(u * 0.5 + 0.5) * 2.0 - 1.0);
			  if (filt == 0 && ts.z > 0) u = (floor(u * ts.zw) + 0.5) * ts.xy;
			  return u;
			}
			struct A {
			  float4 v0 : POSITION0;
			  float4 v1 : NORMAL0;
			  float4 v2 : TANGENT0;
			  float4 v3 : TEXCOORD0;
			};
			struct V {
			  float4 pos : SV_POSITION;
			  float4 i1 : TEXCOORD0;
			  float4 i2 : TEXCOORD1;
			  float4 i3 : TEXCOORD2;
			};
			V vert(A a) {
			  float4 v0 = a.v0;
			  float4 v1 = a.v1;
			  float4 v2 = a.v2;
			  float4 v3 = a.v3;
			  float4 o1 = 0;
			  float4 o2 = 0;
			  float4 o3 = 0;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  r0.x = asuint(dot(v1.xyz, unity_WorldToObject._m00_m10_m20));
			  r0.y = asuint(dot(v1.xyz, unity_WorldToObject._m01_m11_m21));
			  r0.z = asuint(dot(v1.xyz, unity_WorldToObject._m02_m12_m22));
			  r0.w = asuint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
			  r0.w = asuint(max(asfloat(r0.w), 1.17549435e-38));
			  r0.w = asuint(rsqrt(asfloat(r0.w)));
			  r0.xyz = asuint(asfloat(r0.www) * asfloat(r0.xyz));
			  r0.w = asuint(saturate(dot(_LightDirection.xyz, asfloat(r0.xyz))));
			  r0.w = asuint((-asfloat(r0.w)) + 1.0);
			  r0.w = asuint(asfloat(r0.w) * _ShadowBias.y);
			  r1.xyz = asuint(v0.yyy * unity_ObjectToWorld._m01_m11_m21);
			  r1.xyz = asuint(unity_ObjectToWorld._m00_m10_m20 * v0.xxx + asfloat(r1.xyz));
			  r1.xyz = asuint(unity_ObjectToWorld._m02_m12_m22 * v0.zzz + asfloat(r1.xyz));
			  r1.xyz = asuint(asfloat(r1.xyz) + unity_ObjectToWorld._m03_m13_m23);
			  r2.xyz = asuint(_LightDirection.xyz * _ShadowBias.xxx + asfloat(r1.xyz));
			  o2.xyz = asfloat(r1.xyz);
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r0.www) + asfloat(r2.xyz));
			  o3.xyz = asfloat(r0.xyz);
			  r0.xyzw = asuint(asfloat(r1.yyyy) * unity_MatrixVP._m01_m11_m21_m31);
			  r0.xyzw = asuint(unity_MatrixVP._m00_m10_m20_m30 * asfloat(r1.xxxx) + asfloat(r0.xyzw));
			  r0.xyzw = asuint(unity_MatrixVP._m02_m12_m22_m32 * asfloat(r1.zzzz) + asfloat(r0.xyzw));
			  r0.xyzw = asuint(asfloat(r0.xyzw) + unity_MatrixVP._m03_m13_m23_m33);
			  o0.z = min(asfloat(r0.z), 1.0);
			  o0.xyw = asfloat(r0.xyw);
			  o1.xyzw = v3.xyzw;
			  V o; o.pos = o0;
			 o.i1 = o1;
			 o.i2 = o2;
			 o.i3 = o3;
			  return o;
			}
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  r0.xy = asuint(v2.xy * float2(0.0500000007, 0.0500000007));
			  r0.xyzw = asuint(_SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D.SampleBias(sampler_SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D, InlineUV(asfloat(r0.xy), 0, 1, _TS__SampleTexture2D_87318c262f0540259020219678b8cc71_Texture_1_Texture2D), _GlobalMipBias.x).xyzw);
			  r0.yz = asuint(v1.yy * float2(55.0, 18.1500015));
			  r0.x = asuint(asfloat(r0.y) * asfloat(r0.x) + asfloat(r0.z));
			  r0.x = asuint(asfloat(r0.x) + -0.5);
			  r0.x = (asfloat(r0.x) < 0.0) ? 0xffffffffu : 0u;
			  if (r0.x != 0u) discard;
			  o0.xyzw = float4(0.0, 0.0, 0.0, 0.0);
			  return o0;
			}
			ENDHLSL
		}
	}
	Fallback "Hidden/Shader Graph/FallbackError"
}