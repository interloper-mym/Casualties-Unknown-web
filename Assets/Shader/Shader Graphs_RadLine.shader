Shader "Shader Graphs/RadLine" {
	Properties {
		[NoScaleOffset] _MainTex ("_MainTex", 2D) = "white" {}
		[NoScaleOffset] _NoiseTex ("NoiseTex", 2D) = "white" {}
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
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _NoiseTex; SamplerState sampler_NoiseTex;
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
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  uint4 r4 = 0;
			  r0.xy = asuint(v3.xy + _TimeParameters.xx);
			  r1.xyzw = asuint(asfloat(r0.xyxy) * float4(500.0, 500.0, 250.0, 250.0));
			  r2.xyzw = asuint(floor(asfloat(r1.xyzw)));
			  r1.xyzw = asuint(frac(asfloat(r1.xyzw)));
			  r3.xyzw = asuint(asfloat(r2.xyzw) + float4(1.0, 1.0, 1.0, 0.0));
			  r3.xyzw = asuint(int4(asfloat(r3.xyzw)));
			  r0.zw = r3.yw ^ uint2(1103515245u, 1103515245u);
			  r3.xy = r0.zw + r3.xz;
			  r0.zw = r0.zw * r3.xy;
			  r3.xy = r0.zw >> uint2(5u, 5u);
			  r0.zw = r0.zw ^ r3.xy;
			  r0.zw = r0.zw * uint2(668265261u, 668265261u);
			  r0.zw = r0.zw >> uint2(8u, 8u);
			  r0.zw = asuint(float2(r0.zw));
			  r3.xyzw = asuint(int4(asfloat(r2.xyzw)));
			  r3.yw = r3.yw ^ uint2(1103515245u, 1103515245u);
			  r3.xz = r3.yw + r3.xz;
			  r3.xy = r3.yw * r3.xz;
			  r3.zw = r3.xy >> uint2(5u, 5u);
			  r3.xy = r3.zw ^ r3.xy;
			  r3.xy = r3.xy * uint2(668265261u, 668265261u);
			  r3.xy = r3.xy >> uint2(8u, 8u);
			  r3.xy = asuint(float2(r3.xy));
			  r3.xy = asuint(asfloat(r3.xy) * float2(5.96046519e-08, 5.96046519e-08));
			  r0.w = asuint(asfloat(r0.w) * 5.96046519e-08 + (-asfloat(r3.y)));
			  r4.xyzw = asuint(asfloat(r1.xyzw) * asfloat(r1.xyzw));
			  r1.xyzw = asuint((-asfloat(r1.xyzw)) * float4(2.0, 2.0, 2.0, 2.0) + float4(3.0, 3.0, 3.0, 3.0));
			  r1.xyzw = asuint(asfloat(r1.xyzw) * asfloat(r4.xyzw));
			  r0.w = asuint(asfloat(r1.z) * asfloat(r0.w) + asfloat(r3.y));
			  r4.xyzw = asuint(asfloat(r2.zwzw) + float4(0.0, 1.0, 1.0, 1.0));
			  r2.xyzw = asuint(asfloat(r2.xyxy) + float4(1.0, 0.0, 0.0, 1.0));
			  r2.xyzw = asuint(int4(asfloat(r2.xyzw)));
			  r4.xyzw = asuint(int4(asfloat(r4.xyzw)));
			  r3.yz = r4.yw ^ uint2(1103515245u, 1103515245u);
			  r4.xy = r3.yz + r4.xz;
			  r3.yz = r3.yz * r4.xy;
			  r4.xy = r3.yz >> uint2(5u, 5u);
			  r3.yz = r3.yz ^ r4.xy;
			  r3.yz = r3.yz * uint2(668265261u, 668265261u);
			  r3.yz = r3.yz >> uint2(8u, 8u);
			  r3.yz = asuint(float2(r3.yz));
			  r3.y = asuint(asfloat(r3.y) * 5.96046519e-08);
			  r3.z = asuint(asfloat(r3.z) * 5.96046519e-08 + (-asfloat(r3.y)));
			  r1.z = asuint(asfloat(r1.z) * asfloat(r3.z) + asfloat(r3.y));
			  r1.z = asuint((-asfloat(r0.w)) + asfloat(r1.z));
			  r0.w = asuint(asfloat(r1.w) * asfloat(r1.z) + asfloat(r0.w));
			  r0.xyw = asuint(asfloat(r0.xyw) * float3(125.0, 125.0, 0.25));
			  r1.zw = r2.yw ^ uint2(1103515245u, 1103515245u);
			  r2.xy = r1.zw + r2.xz;
			  r1.zw = r1.zw * r2.xy;
			  r2.xy = r1.zw >> uint2(5u, 5u);
			  r1.zw = r1.zw ^ r2.xy;
			  r1.zw = r1.zw * uint2(668265261u, 668265261u);
			  r1.zw = r1.zw >> uint2(8u, 8u);
			  r1.zw = asuint(float2(r1.zw));
			  r1.z = asuint(asfloat(r1.z) * 5.96046519e-08 + (-asfloat(r3.x)));
			  r1.w = asuint(asfloat(r1.w) * 5.96046519e-08);
			  r1.z = asuint(asfloat(r1.x) * asfloat(r1.z) + asfloat(r3.x));
			  r0.z = asuint(asfloat(r0.z) * 5.96046519e-08 + (-asfloat(r1.w)));
			  r0.z = asuint(asfloat(r1.x) * asfloat(r0.z) + asfloat(r1.w));
			  r0.z = asuint((-asfloat(r1.z)) + asfloat(r0.z));
			  r0.z = asuint(asfloat(r1.y) * asfloat(r0.z) + asfloat(r1.z));
			  r0.z = asuint(asfloat(r0.z) * 0.125 + asfloat(r0.w));
			  r1.xy = asuint(floor(asfloat(r0.xy)));
			  r0.xy = asuint(frac(asfloat(r0.xy)));
			  r1.zw = asuint(asfloat(r1.xy) + float2(1.0, 1.0));
			  r1.zw = asuint(int2(asfloat(r1.zw)));
			  r0.w = r1.w ^ 1103515245u;
			  r1.z = r0.w + r1.z;
			  r0.w = r0.w * r1.z;
			  r1.z = r0.w >> 5u;
			  r0.w = r0.w ^ r1.z;
			  r0.w = r0.w * 668265261u;
			  r0.w = r0.w >> 8u;
			  r0.w = asuint(float(r0.w));
			  r2.xyzw = asuint(asfloat(r1.xyxy) + float4(1.0, 0.0, 0.0, 1.0));
			  r1.xy = asuint(int2(asfloat(r1.xy)));
			  r2.xyzw = asuint(int4(asfloat(r2.xyzw)));
			  r1.zw = r2.yw ^ uint2(1103515245u, 1103515245u);
			  r2.xy = r1.zw + r2.xz;
			  r1.zw = r1.zw * r2.xy;
			  r2.xy = r1.zw >> uint2(5u, 5u);
			  r1.zw = r1.zw ^ r2.xy;
			  r1.zw = r1.zw * uint2(668265261u, 668265261u);
			  r1.zw = r1.zw >> uint2(8u, 8u);
			  r1.zw = asuint(float2(r1.zw));
			  r1.w = asuint(asfloat(r1.w) * 5.96046519e-08);
			  r0.w = asuint(asfloat(r0.w) * 5.96046519e-08 + (-asfloat(r1.w)));
			  r2.xy = asuint(asfloat(r0.xy) * asfloat(r0.xy));
			  r0.xy = asuint((-asfloat(r0.xy)) * float2(2.0, 2.0) + float2(3.0, 3.0));
			  r0.xy = asuint(asfloat(r0.xy) * asfloat(r2.xy));
			  r0.w = asuint(asfloat(r0.x) * asfloat(r0.w) + asfloat(r1.w));
			  r1.y = r1.y ^ 1103515245u;
			  r1.x = r1.y + r1.x;
			  r1.x = r1.y * r1.x;
			  r1.y = r1.x >> 5u;
			  r1.x = r1.y ^ r1.x;
			  r1.x = r1.x * 668265261u;
			  r1.x = r1.x >> 8u;
			  r1.x = asuint(float(r1.x));
			  r1.x = asuint(asfloat(r1.x) * 5.96046519e-08);
			  r1.y = asuint(asfloat(r1.z) * 5.96046519e-08 + (-asfloat(r1.x)));
			  r0.x = asuint(asfloat(r0.x) * asfloat(r1.y) + asfloat(r1.x));
			  r0.w = asuint((-asfloat(r0.x)) + asfloat(r0.w));
			  r0.x = asuint(asfloat(r0.y) * asfloat(r0.w) + asfloat(r0.x));
			  r0.x = asuint(asfloat(r0.x) * 0.5 + asfloat(r0.z));
			  r0.x = asuint(asfloat(r0.x) + -0.5);
			  r0.xyz = asuint(asfloat(r0.xxx) + v0.xyz);
			  r1.xyz = asuint(asfloat(r0.yyy) * unity_ObjectToWorld._m01_m11_m21);
			  r0.xyw = asuint(unity_ObjectToWorld._m00_m10_m20 * asfloat(r0.xxx) + asfloat(r1.xyz));
			  r0.xyz = asuint(unity_ObjectToWorld._m02_m12_m22 * asfloat(r0.zzz) + asfloat(r0.xyw));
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
			  r0.y = (r0.x != 0u) ? r0.y : asuint(v0.y);
			  r0.x = asuint(v0.x);
			  r0.xy = asuint(asfloat(r0.xy) / _ScaledScreenParams.xy);
			  r0.z = asuint((-asfloat(r0.y)) + _TimeParameters.x);
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r1.x = asuint(_TimeParameters.x);
			  r1.y = 1065353216u;
			  r0.xy = asuint(asfloat(r0.xz) + asfloat(r1.xy));
			  r0.xyzw = asuint(_NoiseTex.SampleBias(sampler_NoiseTex, asfloat(r0.xy), _GlobalMipBias.x).xyzw);
			  r0.y = asuint((-asfloat(r0.x)) + 1.0);
			  r0.x = asuint(asfloat(r1.w) * asfloat(r0.y) + asfloat(r0.x));
			  r0.w = asuint(asfloat(r0.x) * asfloat(r1.w));
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r0.xyz = uint3(1065353216u, 1045299495u, 1045299495u);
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
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _NoiseTex; SamplerState sampler_NoiseTex;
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
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  uint4 r4 = 0;
			  r0.xy = asuint(v3.xy + _TimeParameters.xx);
			  r1.xyzw = asuint(asfloat(r0.xyxy) * float4(500.0, 500.0, 250.0, 250.0));
			  r2.xyzw = asuint(floor(asfloat(r1.xyzw)));
			  r1.xyzw = asuint(frac(asfloat(r1.xyzw)));
			  r3.xyzw = asuint(asfloat(r2.xyzw) + float4(1.0, 1.0, 1.0, 0.0));
			  r3.xyzw = asuint(int4(asfloat(r3.xyzw)));
			  r0.zw = r3.yw ^ uint2(1103515245u, 1103515245u);
			  r3.xy = r0.zw + r3.xz;
			  r0.zw = r0.zw * r3.xy;
			  r3.xy = r0.zw >> uint2(5u, 5u);
			  r0.zw = r0.zw ^ r3.xy;
			  r0.zw = r0.zw * uint2(668265261u, 668265261u);
			  r0.zw = r0.zw >> uint2(8u, 8u);
			  r0.zw = asuint(float2(r0.zw));
			  r3.xyzw = asuint(int4(asfloat(r2.xyzw)));
			  r3.yw = r3.yw ^ uint2(1103515245u, 1103515245u);
			  r3.xz = r3.yw + r3.xz;
			  r3.xy = r3.yw * r3.xz;
			  r3.zw = r3.xy >> uint2(5u, 5u);
			  r3.xy = r3.zw ^ r3.xy;
			  r3.xy = r3.xy * uint2(668265261u, 668265261u);
			  r3.xy = r3.xy >> uint2(8u, 8u);
			  r3.xy = asuint(float2(r3.xy));
			  r3.xy = asuint(asfloat(r3.xy) * float2(5.96046519e-08, 5.96046519e-08));
			  r0.w = asuint(asfloat(r0.w) * 5.96046519e-08 + (-asfloat(r3.y)));
			  r4.xyzw = asuint(asfloat(r1.xyzw) * asfloat(r1.xyzw));
			  r1.xyzw = asuint((-asfloat(r1.xyzw)) * float4(2.0, 2.0, 2.0, 2.0) + float4(3.0, 3.0, 3.0, 3.0));
			  r1.xyzw = asuint(asfloat(r1.xyzw) * asfloat(r4.xyzw));
			  r0.w = asuint(asfloat(r1.z) * asfloat(r0.w) + asfloat(r3.y));
			  r4.xyzw = asuint(asfloat(r2.zwzw) + float4(0.0, 1.0, 1.0, 1.0));
			  r2.xyzw = asuint(asfloat(r2.xyxy) + float4(1.0, 0.0, 0.0, 1.0));
			  r2.xyzw = asuint(int4(asfloat(r2.xyzw)));
			  r4.xyzw = asuint(int4(asfloat(r4.xyzw)));
			  r3.yz = r4.yw ^ uint2(1103515245u, 1103515245u);
			  r4.xy = r3.yz + r4.xz;
			  r3.yz = r3.yz * r4.xy;
			  r4.xy = r3.yz >> uint2(5u, 5u);
			  r3.yz = r3.yz ^ r4.xy;
			  r3.yz = r3.yz * uint2(668265261u, 668265261u);
			  r3.yz = r3.yz >> uint2(8u, 8u);
			  r3.yz = asuint(float2(r3.yz));
			  r3.y = asuint(asfloat(r3.y) * 5.96046519e-08);
			  r3.z = asuint(asfloat(r3.z) * 5.96046519e-08 + (-asfloat(r3.y)));
			  r1.z = asuint(asfloat(r1.z) * asfloat(r3.z) + asfloat(r3.y));
			  r1.z = asuint((-asfloat(r0.w)) + asfloat(r1.z));
			  r0.w = asuint(asfloat(r1.w) * asfloat(r1.z) + asfloat(r0.w));
			  r0.xyw = asuint(asfloat(r0.xyw) * float3(125.0, 125.0, 0.25));
			  r1.zw = r2.yw ^ uint2(1103515245u, 1103515245u);
			  r2.xy = r1.zw + r2.xz;
			  r1.zw = r1.zw * r2.xy;
			  r2.xy = r1.zw >> uint2(5u, 5u);
			  r1.zw = r1.zw ^ r2.xy;
			  r1.zw = r1.zw * uint2(668265261u, 668265261u);
			  r1.zw = r1.zw >> uint2(8u, 8u);
			  r1.zw = asuint(float2(r1.zw));
			  r1.z = asuint(asfloat(r1.z) * 5.96046519e-08 + (-asfloat(r3.x)));
			  r1.w = asuint(asfloat(r1.w) * 5.96046519e-08);
			  r1.z = asuint(asfloat(r1.x) * asfloat(r1.z) + asfloat(r3.x));
			  r0.z = asuint(asfloat(r0.z) * 5.96046519e-08 + (-asfloat(r1.w)));
			  r0.z = asuint(asfloat(r1.x) * asfloat(r0.z) + asfloat(r1.w));
			  r0.z = asuint((-asfloat(r1.z)) + asfloat(r0.z));
			  r0.z = asuint(asfloat(r1.y) * asfloat(r0.z) + asfloat(r1.z));
			  r0.z = asuint(asfloat(r0.z) * 0.125 + asfloat(r0.w));
			  r1.xy = asuint(floor(asfloat(r0.xy)));
			  r0.xy = asuint(frac(asfloat(r0.xy)));
			  r1.zw = asuint(asfloat(r1.xy) + float2(1.0, 1.0));
			  r1.zw = asuint(int2(asfloat(r1.zw)));
			  r0.w = r1.w ^ 1103515245u;
			  r1.z = r0.w + r1.z;
			  r0.w = r0.w * r1.z;
			  r1.z = r0.w >> 5u;
			  r0.w = r0.w ^ r1.z;
			  r0.w = r0.w * 668265261u;
			  r0.w = r0.w >> 8u;
			  r0.w = asuint(float(r0.w));
			  r2.xyzw = asuint(asfloat(r1.xyxy) + float4(1.0, 0.0, 0.0, 1.0));
			  r1.xy = asuint(int2(asfloat(r1.xy)));
			  r2.xyzw = asuint(int4(asfloat(r2.xyzw)));
			  r1.zw = r2.yw ^ uint2(1103515245u, 1103515245u);
			  r2.xy = r1.zw + r2.xz;
			  r1.zw = r1.zw * r2.xy;
			  r2.xy = r1.zw >> uint2(5u, 5u);
			  r1.zw = r1.zw ^ r2.xy;
			  r1.zw = r1.zw * uint2(668265261u, 668265261u);
			  r1.zw = r1.zw >> uint2(8u, 8u);
			  r1.zw = asuint(float2(r1.zw));
			  r1.w = asuint(asfloat(r1.w) * 5.96046519e-08);
			  r0.w = asuint(asfloat(r0.w) * 5.96046519e-08 + (-asfloat(r1.w)));
			  r2.xy = asuint(asfloat(r0.xy) * asfloat(r0.xy));
			  r0.xy = asuint((-asfloat(r0.xy)) * float2(2.0, 2.0) + float2(3.0, 3.0));
			  r0.xy = asuint(asfloat(r0.xy) * asfloat(r2.xy));
			  r0.w = asuint(asfloat(r0.x) * asfloat(r0.w) + asfloat(r1.w));
			  r1.y = r1.y ^ 1103515245u;
			  r1.x = r1.y + r1.x;
			  r1.x = r1.y * r1.x;
			  r1.y = r1.x >> 5u;
			  r1.x = r1.y ^ r1.x;
			  r1.x = r1.x * 668265261u;
			  r1.x = r1.x >> 8u;
			  r1.x = asuint(float(r1.x));
			  r1.x = asuint(asfloat(r1.x) * 5.96046519e-08);
			  r1.y = asuint(asfloat(r1.z) * 5.96046519e-08 + (-asfloat(r1.x)));
			  r0.x = asuint(asfloat(r0.x) * asfloat(r1.y) + asfloat(r1.x));
			  r0.w = asuint((-asfloat(r0.x)) + asfloat(r0.w));
			  r0.x = asuint(asfloat(r0.y) * asfloat(r0.w) + asfloat(r0.x));
			  r0.x = asuint(asfloat(r0.x) * 0.5 + asfloat(r0.z));
			  r0.x = asuint(asfloat(r0.x) + -0.5);
			  r0.xyz = asuint(asfloat(r0.xxx) + v0.xyz);
			  r1.xyz = asuint(asfloat(r0.yyy) * unity_ObjectToWorld._m01_m11_m21);
			  r0.xyw = asuint(unity_ObjectToWorld._m00_m10_m20 * asfloat(r0.xxx) + asfloat(r1.xyz));
			  r0.xyz = asuint(unity_ObjectToWorld._m02_m12_m22 * asfloat(r0.zzz) + asfloat(r0.xyw));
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
			  r0.y = (r0.x != 0u) ? r0.y : asuint(v0.y);
			  r0.x = asuint(v0.x);
			  r0.xy = asuint(asfloat(r0.xy) / _ScaledScreenParams.xy);
			  r0.z = asuint((-asfloat(r0.y)) + _TimeParameters.x);
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r1.x = asuint(_TimeParameters.x);
			  r1.y = 1065353216u;
			  r0.xy = asuint(asfloat(r0.xz) + asfloat(r1.xy));
			  r0.xyzw = asuint(_NoiseTex.SampleBias(sampler_NoiseTex, asfloat(r0.xy), _GlobalMipBias.x).xyzw);
			  r0.y = asuint((-asfloat(r0.x)) + 1.0);
			  r0.x = asuint(asfloat(r1.w) * asfloat(r0.y) + asfloat(r0.x));
			  r0.w = asuint(asfloat(r0.x) * asfloat(r1.w));
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r0.xyz = uint3(1065353216u, 1045299495u, 1045299495u);
			  o0.xyzw = asfloat(r0.xyzw) * v2.xyzw;
			  return o0;
			}
			ENDHLSL
		}
	}
	Fallback "Hidden/Shader Graph/FallbackError"
}