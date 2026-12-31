Shader "Shader Graphs/ObserverShader" {
	Properties {
		[NoScaleOffset] _MainTex ("_MainTex", 2D) = "white" {}
		[HideInInspector] [NoScaleOffset] unity_Lightmaps ("unity_Lightmaps", 2DArray) = "" {}
		[HideInInspector] [NoScaleOffset] unity_LightmapsInd ("unity_LightmapsInd", 2DArray) = "" {}
		[HideInInspector] [NoScaleOffset] unity_ShadowMasks ("unity_ShadowMasks", 2DArray) = "" {}
	}
	SubShader {
		Tags { "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalSpriteUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
		Pass {
			Name "Sprite Unlit"
			Tags { "LIGHTMODE" = "Universal2D" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalSpriteUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
			Blend SrcAlpha OneMinusSrcAlpha, One OneMinusSrcAlpha
			ZWrite Off
			Cull Off
			HLSLPROGRAM
			#pragma target 3.5
			#pragma vertex vert
			#pragma fragment frag
			float2 _GlobalMipBias;
			float4 _ProjectionParams;
			float4 _RendererColor;
			float4 _ScaledScreenParams;
			float4 _TimeParameters;
			float4x4 unity_MatrixVP;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			struct A {
			  float4 v0 : POSITION0;
			  float4 v1 : NORMAL0;
			  float4 v2 : TANGENT0;
			  float4 v3 : TEXCOORD0;
			  float4 v4 : COLOR0;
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
			  float4 v4 = a.v4;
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
			  o3.xyz = asfloat(r0.xyz);
			  o0.xyzw = asfloat(r1.xyzw) + unity_MatrixVP._m03_m13_m23_m33;
			  o1.xyzw = v3.xyzw;
			  o2.xyzw = v4.xyzw * _RendererColor.xyzw;
			  V o; o.pos = o0;
			 o.i1 = o1;
			 o.i2 = o2;
			 o.i3 = o3;
			  return o;
			}
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			#if !UNITY_UV_STARTS_AT_TOP
			  v0.y = _ScaledScreenParams.y - v0.y;
			#endif
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  r0.x = (_ProjectionParams.x < 0.0) ? 0xffffffffu : 0u;
			  r0.y = asuint((-v0.y) + _ScaledScreenParams.y);
			  r0.x = (r0.x != 0u) ? r0.y : asuint(v0.y);
			  r0.x = asuint(asfloat(r0.x) / _ScaledScreenParams.y);
			  r0.x = asuint((-asfloat(r0.x)) + _TimeParameters.x);
			  r0.y = asuint(dot(unity_WorldToObject._m00_m10_m20, unity_WorldToObject._m00_m10_m20));
			  r0.y = asuint(rsqrt(asfloat(r0.y)));
			  r0.yz = asuint(asfloat(r0.yy) * unity_WorldToObject._m00_m10);
			  r0.x = asuint(asfloat(r0.x) + 1.0);
			  r0.x = asuint(dot(asfloat(r0.xx), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 0.100000001 + -0.0500000007);
			  r0.xy = asuint(asfloat(r0.yz) * asfloat(r0.xx) + v1.xy);
			  r0.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, asfloat(r0.xy), _GlobalMipBias.x).xyzw);
			  r1.x = asuint(dot(_TimeParameters.xx, float2(12.9898005, 78.2330017)));
			  r1.x = asuint(sin(asfloat(r1.x)));
			  r1.x = asuint(asfloat(r1.x) * 43758.5469);
			  r1.x = asuint(frac(asfloat(r1.x)));
			  r1.x = asuint(asfloat(r1.x) * 0.399999976 + 0.600000024);
			  r0.w = asuint(asfloat(r0.w) * asfloat(r1.x));
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  o0.xyzw = asfloat(r0.xyzw) * v2.xyzw;
			  return o0;
			}
			ENDHLSL
		}
		Pass {
			Name "Sprite Unlit"
			Tags { "LIGHTMODE" = "UniversalForward" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalSpriteUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
			Blend SrcAlpha OneMinusSrcAlpha, One OneMinusSrcAlpha
			ZWrite Off
			Cull Off
			HLSLPROGRAM
			#pragma target 3.5
			#pragma vertex vert
			#pragma fragment frag
			float2 _GlobalMipBias;
			float4 _ProjectionParams;
			float4 _RendererColor;
			float4 _ScaledScreenParams;
			float4 _TimeParameters;
			float4x4 unity_MatrixVP;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			struct A {
			  float4 v0 : POSITION0;
			  float4 v1 : NORMAL0;
			  float4 v2 : TANGENT0;
			  float4 v3 : TEXCOORD0;
			  float4 v4 : COLOR0;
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
			  float4 v4 = a.v4;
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
			  o3.xyz = asfloat(r0.xyz);
			  o0.xyzw = asfloat(r1.xyzw) + unity_MatrixVP._m03_m13_m23_m33;
			  o1.xyzw = v3.xyzw;
			  o2.xyzw = v4.xyzw * _RendererColor.xyzw;
			  V o; o.pos = o0;
			 o.i1 = o1;
			 o.i2 = o2;
			 o.i3 = o3;
			  return o;
			}
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			#if !UNITY_UV_STARTS_AT_TOP
			  v0.y = _ScaledScreenParams.y - v0.y;
			#endif
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  r0.x = (_ProjectionParams.x < 0.0) ? 0xffffffffu : 0u;
			  r0.y = asuint((-v0.y) + _ScaledScreenParams.y);
			  r0.x = (r0.x != 0u) ? r0.y : asuint(v0.y);
			  r0.x = asuint(asfloat(r0.x) / _ScaledScreenParams.y);
			  r0.x = asuint((-asfloat(r0.x)) + _TimeParameters.x);
			  r0.y = asuint(dot(unity_WorldToObject._m00_m10_m20, unity_WorldToObject._m00_m10_m20));
			  r0.y = asuint(rsqrt(asfloat(r0.y)));
			  r0.yz = asuint(asfloat(r0.yy) * unity_WorldToObject._m00_m10);
			  r0.x = asuint(asfloat(r0.x) + 1.0);
			  r0.x = asuint(dot(asfloat(r0.xx), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 0.100000001 + -0.0500000007);
			  r0.xy = asuint(asfloat(r0.yz) * asfloat(r0.xx) + v1.xy);
			  r0.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, asfloat(r0.xy), _GlobalMipBias.x).xyzw);
			  r1.x = asuint(dot(_TimeParameters.xx, float2(12.9898005, 78.2330017)));
			  r1.x = asuint(sin(asfloat(r1.x)));
			  r1.x = asuint(asfloat(r1.x) * 43758.5469);
			  r1.x = asuint(frac(asfloat(r1.x)));
			  r1.x = asuint(asfloat(r1.x) * 0.399999976 + 0.600000024);
			  r0.w = asuint(asfloat(r0.w) * asfloat(r1.x));
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  o0.xyzw = asfloat(r0.xyzw) * v2.xyzw;
			  return o0;
			}
			ENDHLSL
		}
	}
	Fallback "Hidden/Shader Graph/FallbackError"
}