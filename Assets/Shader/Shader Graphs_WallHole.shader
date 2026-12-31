Shader "Shader Graphs/WallHole" {
	Properties {
		[NoScaleOffset] _MainTex ("_MainTex", 2D) = "white" {}
		_TopColor ("TopColor", Color) = (0.3301412,0.5943396,0.3167942,0)
		_GroundColor ("GroundColor", Color) = (0.1132075,0.09665359,0.09665359,0)
		[NoScaleOffset] _RainTex ("RainTex", 2D) = "white" {}
		_RainIntensity ("RainIntensity", Float) = 1
		_Float ("Float", Float) = 0
		[NoScaleOffset] _Ground ("Ground", 2D) = "white" {}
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
			float4 _GroundColor;
			float4 _ProjectionParams;
			float _RainIntensity;
			float4 _RendererColor;
			float4 _ScaledScreenParams;
			float4 _ScreenParams;
			float4 _TimeParameters;
			float4 _TopColor;
			float4x4 unity_MatrixVP;
			float4x4 unity_ObjectToWorld;
			Texture2D _Ground; SamplerState sampler_Ground;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _RainTex; SamplerState sampler_RainTex;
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
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  uint4 r4 = 0;
			  uint4 r5 = 0;
			  uint4 r6 = 0;
			  uint4 r7 = 0;
			  uint4 r8 = 0;
			  r0.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.x = (_ProjectionParams.x < 0.0) ? 0xffffffffu : 0u;
			  r1.y = asuint((-v0.y) + _ScaledScreenParams.y);
			  r1.y = (r1.x != 0u) ? r1.y : asuint(v0.y);
			  r1.x = asuint(v0.x);
			  r1.xy = asuint(asfloat(r1.xy) / _ScaledScreenParams.xy);
			  r2.x = asuint((-asfloat(r1.y)) + 1.0);
			  r2.x = asuint(asfloat(r2.x) * asfloat(r2.x));
			  r2.yzw = asuint(_TopColor.xyz + (-_GroundColor.xyz));
			  r2.yzw = asuint(asfloat(r2.xxx) * asfloat(r2.yzw) + _GroundColor.xyz);
			  r1.z = asuint((-asfloat(r1.y)));
			  r3.xyz = asuint(_TimeParameters.xxx * float3(0.0, 5.0, 0.00999999978));
			  r3.w = 1065353216u;
			  r3.zw = asuint(asfloat(r1.xz) + asfloat(r3.zw));
			  r4.xyzw = asuint(asfloat(r3.zwzw) * float4(37.5, 37.5, 18.75, 18.75));
			  r5.xyzw = asuint(floor(asfloat(r4.xyzw)));
			  r4.xyzw = asuint(frac(asfloat(r4.xyzw)));
			  r6.xyzw = asuint(asfloat(r4.xyzw) * asfloat(r4.xyzw));
			  r4.xyzw = asuint((-asfloat(r4.xyzw)) * float4(2.0, 2.0, 2.0, 2.0) + float4(3.0, 3.0, 3.0, 3.0));
			  r4.xyzw = asuint(asfloat(r4.xyzw) * asfloat(r6.xyzw));
			  r6.xyzw = asuint(asfloat(r5.xyxy) + float4(1.0, 0.0, 0.0, 1.0));
			  r7.xyzw = asuint(asfloat(r5.xyzw) + float4(1.0, 1.0, 1.0, 0.0));
			  r8.xyzw = asuint(int4(asfloat(r5.xyzw)));
			  r5.xy = r8.yw ^ uint2(1103515245u, 1103515245u);
			  r8.xy = r5.xy + r8.xz;
			  r5.xy = r5.xy * r8.xy;
			  r8.xy = r5.xy >> uint2(5u, 5u);
			  r5.xy = r5.xy ^ r8.xy;
			  r5.xy = r5.xy * uint2(668265261u, 668265261u);
			  r5.xy = r5.xy >> uint2(8u, 8u);
			  r5.xy = asuint(float2(r5.xy));
			  r5.xy = asuint(asfloat(r5.xy) * float2(5.96046519e-08, 5.96046519e-08));
			  r6.xyzw = asuint(int4(asfloat(r6.xyzw)));
			  r6.yw = r6.yw ^ uint2(1103515245u, 1103515245u);
			  r6.xz = r6.yw + r6.xz;
			  r6.xy = r6.yw * r6.xz;
			  r6.zw = r6.xy >> uint2(5u, 5u);
			  r6.xy = r6.zw ^ r6.xy;
			  r6.xy = r6.xy * uint2(668265261u, 668265261u);
			  r6.xy = r6.xy >> uint2(8u, 8u);
			  r6.xy = asuint(float2(r6.xy));
			  r1.z = asuint(asfloat(r6.y) * 5.96046519e-08);
			  r7.xyzw = asuint(int4(asfloat(r7.xyzw)));
			  r6.yz = r7.yw ^ uint2(1103515245u, 1103515245u);
			  r7.xy = r6.yz + r7.xz;
			  r6.yz = r6.yz * r7.xy;
			  r7.xy = r6.yz >> uint2(5u, 5u);
			  r6.yz = r6.yz ^ r7.xy;
			  r6.yz = r6.yz * uint2(668265261u, 668265261u);
			  r6.yz = r6.yz >> uint2(8u, 8u);
			  r6.yz = asuint(float2(r6.yz));
			  r6.x = asuint(asfloat(r6.x) * 5.96046519e-08 + (-asfloat(r5.x)));
			  r5.x = asuint(asfloat(r4.x) * asfloat(r6.x) + asfloat(r5.x));
			  r6.x = asuint(asfloat(r6.y) * 5.96046519e-08 + (-asfloat(r1.z)));
			  r1.z = asuint(asfloat(r4.x) * asfloat(r6.x) + asfloat(r1.z));
			  r1.z = asuint((-asfloat(r5.x)) + asfloat(r1.z));
			  r1.z = asuint(asfloat(r4.y) * asfloat(r1.z) + asfloat(r5.x));
			  r7.xyzw = asuint(asfloat(r5.zwzw) + float4(0.0, 1.0, 1.0, 1.0));
			  r7.xyzw = asuint(int4(asfloat(r7.xyzw)));
			  r4.xy = r7.yw ^ uint2(1103515245u, 1103515245u);
			  r5.xz = r4.xy + r7.xz;
			  r4.xy = r4.xy * r5.xz;
			  r5.xz = r4.xy >> uint2(5u, 5u);
			  r4.xy = r4.xy ^ r5.xz;
			  r4.xy = r4.xy * uint2(668265261u, 668265261u);
			  r4.xy = r4.xy >> uint2(8u, 8u);
			  r4.xy = asuint(float2(r4.xy));
			  r4.x = asuint(asfloat(r4.x) * 5.96046519e-08);
			  r5.x = asuint(asfloat(r6.z) * 5.96046519e-08 + (-asfloat(r5.y)));
			  r5.x = asuint(asfloat(r4.z) * asfloat(r5.x) + asfloat(r5.y));
			  r4.y = asuint(asfloat(r4.y) * 5.96046519e-08 + (-asfloat(r4.x)));
			  r4.x = asuint(asfloat(r4.z) * asfloat(r4.y) + asfloat(r4.x));
			  r4.x = asuint((-asfloat(r5.x)) + asfloat(r4.x));
			  r4.x = asuint(asfloat(r4.w) * asfloat(r4.x) + asfloat(r5.x));
			  r4.x = asuint(asfloat(r4.x) * 0.25);
			  r1.z = asuint(asfloat(r1.z) * 0.125 + asfloat(r4.x));
			  r3.zw = asuint(asfloat(r3.zw) * float2(9.375, 9.375));
			  r4.xy = asuint(floor(asfloat(r3.zw)));
			  r3.zw = asuint(frac(asfloat(r3.zw)));
			  r4.zw = asuint(asfloat(r3.zw) * asfloat(r3.zw));
			  r3.zw = asuint((-asfloat(r3.zw)) * float2(2.0, 2.0) + float2(3.0, 3.0));
			  r3.zw = asuint(asfloat(r3.zw) * asfloat(r4.zw));
			  r5.xyzw = asuint(asfloat(r4.xyxy) + float4(1.0, 0.0, 0.0, 1.0));
			  r4.zw = asuint(asfloat(r4.xy) + float2(1.0, 1.0));
			  r4.xyzw = asuint(int4(asfloat(r4.xyzw)));
			  r4.yw = r4.yw ^ uint2(1103515245u, 1103515245u);
			  r4.xz = r4.yw + r4.xz;
			  r4.xz = r4.yw * r4.xz;
			  r4.y = r4.x >> 5u;
			  r4.x = r4.y ^ r4.x;
			  r4.x = r4.x * 668265261u;
			  r4.x = r4.x >> 8u;
			  r4.x = asuint(float(r4.x));
			  r4.x = asuint(asfloat(r4.x) * 5.96046519e-08);
			  r5.xyzw = asuint(int4(asfloat(r5.xyzw)));
			  r5.yw = r5.yw ^ uint2(1103515245u, 1103515245u);
			  r5.xz = r5.yw + r5.xz;
			  r5.xy = r5.yw * r5.xz;
			  r5.zw = r5.xy >> uint2(5u, 5u);
			  r5.xy = r5.zw ^ r5.xy;
			  r5.xy = r5.xy * uint2(668265261u, 668265261u);
			  r5.xy = r5.xy >> uint2(8u, 8u);
			  r5.xy = asuint(float2(r5.xy));
			  r4.y = asuint(asfloat(r5.y) * 5.96046519e-08);
			  r4.w = r4.z >> 5u;
			  r4.z = r4.w ^ r4.z;
			  r4.z = r4.z * 668265261u;
			  r4.z = r4.z >> 8u;
			  r4.z = asuint(float(r4.z));
			  r4.w = asuint(asfloat(r5.x) * 5.96046519e-08 + (-asfloat(r4.x)));
			  r4.x = asuint(asfloat(r3.z) * asfloat(r4.w) + asfloat(r4.x));
			  r4.z = asuint(asfloat(r4.z) * 5.96046519e-08 + (-asfloat(r4.y)));
			  r3.z = asuint(asfloat(r3.z) * asfloat(r4.z) + asfloat(r4.y));
			  r3.z = asuint((-asfloat(r4.x)) + asfloat(r3.z));
			  r3.z = asuint(asfloat(r3.w) * asfloat(r3.z) + asfloat(r4.x));
			  r1.z = asuint(asfloat(r3.z) * 0.5 + asfloat(r1.z));
			  r1.z = asuint(asfloat(r1.z) * 0.639999986 + -0.217637643);
			  r1.z = asuint(asfloat(r1.z) * 1.25 + 0.217637643);
			  r2.xyz = asuint(asfloat(r1.zzz) * asfloat(r2.xxx) + asfloat(r2.yzw));
			  r1.w = asuint((-asfloat(r1.y)) + 1.0);
			  r4.xyzw = asuint(_Ground.SampleBias(sampler_Ground, asfloat(r1.xw), _GlobalMipBias.x).xyzw);
			  r4.xyz = asuint((-asfloat(r2.xyz)) + asfloat(r4.xyz));
			  r2.xyz = asuint(asfloat(r4.www) * asfloat(r4.xyz) + asfloat(r2.xyz));
			  r1.yz = asuint(asfloat(r1.xw) * float2(4.0, 4.0) + asfloat(r3.xy));
			  r3.xyzw = asuint(_RainTex.SampleBias(sampler_RainTex, asfloat(r1.yz), _GlobalMipBias.x).xyzw);
			  r1.y = asuint(max(asfloat(r3.w), 9.99999997e-07));
			  r1.y = asuint(min(asfloat(r1.y), 0.999998987));
			  r1.y = asuint((-asfloat(r1.y)) + 1.0);
			  r3.xyz = asuint(asfloat(r2.xyz) / asfloat(r1.yyy));
			  r3.xyz = asuint((-asfloat(r2.xyz)) + asfloat(r3.xyz));
			  r2.xyz = asuint(float3(_RainIntensity, _RainIntensity, _RainIntensity) * asfloat(r3.xyz) + asfloat(r2.xyz));
			  r3.x = asuint(_ScreenParams.x / _ScreenParams.y);
			  r1.xy = asuint(asfloat(r1.xw) * float2(2.0, 2.0) + float2(-1.0, -1.0));
			  r3.y = 1065353216u;
			  r1.xy = asuint(asfloat(r3.xy) * asfloat(r1.xy) + float2(0.699999988, -0.5));
			  r1.x = asuint(dot(asfloat(r1.xy), asfloat(r1.xy)));
			  r1.x = asuint(sqrt(asfloat(r1.x)));
			  r1.x = asuint(asfloat(r1.x) + -0.0500000007);
			  r1.x = asuint(saturate(asfloat(r1.x) * 20.0));
			  r1.y = asuint(asfloat(r1.x) * -2.0 + 3.0);
			  r1.x = asuint(asfloat(r1.x) * asfloat(r1.x));
			  r1.x = asuint(asfloat(r1.x) * asfloat(r1.y));
			  r1.yzw = asuint(asfloat(r2.xyz) + float3(-1.0, -1.0, -1.0));
			  r0.xyz = asuint(asfloat(r1.xxx) * asfloat(r1.yzw) + float3(1.0, 1.0, 1.0));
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
			float4 _GroundColor;
			float4 _ProjectionParams;
			float _RainIntensity;
			float4 _RendererColor;
			float4 _ScaledScreenParams;
			float4 _ScreenParams;
			float4 _TimeParameters;
			float4 _TopColor;
			float4x4 unity_MatrixVP;
			float4x4 unity_ObjectToWorld;
			Texture2D _Ground; SamplerState sampler_Ground;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _RainTex; SamplerState sampler_RainTex;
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
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  uint4 r4 = 0;
			  uint4 r5 = 0;
			  uint4 r6 = 0;
			  uint4 r7 = 0;
			  uint4 r8 = 0;
			  r0.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.x = (_ProjectionParams.x < 0.0) ? 0xffffffffu : 0u;
			  r1.y = asuint((-v0.y) + _ScaledScreenParams.y);
			  r1.y = (r1.x != 0u) ? r1.y : asuint(v0.y);
			  r1.x = asuint(v0.x);
			  r1.xy = asuint(asfloat(r1.xy) / _ScaledScreenParams.xy);
			  r2.x = asuint((-asfloat(r1.y)) + 1.0);
			  r2.x = asuint(asfloat(r2.x) * asfloat(r2.x));
			  r2.yzw = asuint(_TopColor.xyz + (-_GroundColor.xyz));
			  r2.yzw = asuint(asfloat(r2.xxx) * asfloat(r2.yzw) + _GroundColor.xyz);
			  r1.z = asuint((-asfloat(r1.y)));
			  r3.xyz = asuint(_TimeParameters.xxx * float3(0.0, 5.0, 0.00999999978));
			  r3.w = 1065353216u;
			  r3.zw = asuint(asfloat(r1.xz) + asfloat(r3.zw));
			  r4.xyzw = asuint(asfloat(r3.zwzw) * float4(37.5, 37.5, 18.75, 18.75));
			  r5.xyzw = asuint(floor(asfloat(r4.xyzw)));
			  r4.xyzw = asuint(frac(asfloat(r4.xyzw)));
			  r6.xyzw = asuint(asfloat(r4.xyzw) * asfloat(r4.xyzw));
			  r4.xyzw = asuint((-asfloat(r4.xyzw)) * float4(2.0, 2.0, 2.0, 2.0) + float4(3.0, 3.0, 3.0, 3.0));
			  r4.xyzw = asuint(asfloat(r4.xyzw) * asfloat(r6.xyzw));
			  r6.xyzw = asuint(asfloat(r5.xyxy) + float4(1.0, 0.0, 0.0, 1.0));
			  r7.xyzw = asuint(asfloat(r5.xyzw) + float4(1.0, 1.0, 1.0, 0.0));
			  r8.xyzw = asuint(int4(asfloat(r5.xyzw)));
			  r5.xy = r8.yw ^ uint2(1103515245u, 1103515245u);
			  r8.xy = r5.xy + r8.xz;
			  r5.xy = r5.xy * r8.xy;
			  r8.xy = r5.xy >> uint2(5u, 5u);
			  r5.xy = r5.xy ^ r8.xy;
			  r5.xy = r5.xy * uint2(668265261u, 668265261u);
			  r5.xy = r5.xy >> uint2(8u, 8u);
			  r5.xy = asuint(float2(r5.xy));
			  r5.xy = asuint(asfloat(r5.xy) * float2(5.96046519e-08, 5.96046519e-08));
			  r6.xyzw = asuint(int4(asfloat(r6.xyzw)));
			  r6.yw = r6.yw ^ uint2(1103515245u, 1103515245u);
			  r6.xz = r6.yw + r6.xz;
			  r6.xy = r6.yw * r6.xz;
			  r6.zw = r6.xy >> uint2(5u, 5u);
			  r6.xy = r6.zw ^ r6.xy;
			  r6.xy = r6.xy * uint2(668265261u, 668265261u);
			  r6.xy = r6.xy >> uint2(8u, 8u);
			  r6.xy = asuint(float2(r6.xy));
			  r1.z = asuint(asfloat(r6.y) * 5.96046519e-08);
			  r7.xyzw = asuint(int4(asfloat(r7.xyzw)));
			  r6.yz = r7.yw ^ uint2(1103515245u, 1103515245u);
			  r7.xy = r6.yz + r7.xz;
			  r6.yz = r6.yz * r7.xy;
			  r7.xy = r6.yz >> uint2(5u, 5u);
			  r6.yz = r6.yz ^ r7.xy;
			  r6.yz = r6.yz * uint2(668265261u, 668265261u);
			  r6.yz = r6.yz >> uint2(8u, 8u);
			  r6.yz = asuint(float2(r6.yz));
			  r6.x = asuint(asfloat(r6.x) * 5.96046519e-08 + (-asfloat(r5.x)));
			  r5.x = asuint(asfloat(r4.x) * asfloat(r6.x) + asfloat(r5.x));
			  r6.x = asuint(asfloat(r6.y) * 5.96046519e-08 + (-asfloat(r1.z)));
			  r1.z = asuint(asfloat(r4.x) * asfloat(r6.x) + asfloat(r1.z));
			  r1.z = asuint((-asfloat(r5.x)) + asfloat(r1.z));
			  r1.z = asuint(asfloat(r4.y) * asfloat(r1.z) + asfloat(r5.x));
			  r7.xyzw = asuint(asfloat(r5.zwzw) + float4(0.0, 1.0, 1.0, 1.0));
			  r7.xyzw = asuint(int4(asfloat(r7.xyzw)));
			  r4.xy = r7.yw ^ uint2(1103515245u, 1103515245u);
			  r5.xz = r4.xy + r7.xz;
			  r4.xy = r4.xy * r5.xz;
			  r5.xz = r4.xy >> uint2(5u, 5u);
			  r4.xy = r4.xy ^ r5.xz;
			  r4.xy = r4.xy * uint2(668265261u, 668265261u);
			  r4.xy = r4.xy >> uint2(8u, 8u);
			  r4.xy = asuint(float2(r4.xy));
			  r4.x = asuint(asfloat(r4.x) * 5.96046519e-08);
			  r5.x = asuint(asfloat(r6.z) * 5.96046519e-08 + (-asfloat(r5.y)));
			  r5.x = asuint(asfloat(r4.z) * asfloat(r5.x) + asfloat(r5.y));
			  r4.y = asuint(asfloat(r4.y) * 5.96046519e-08 + (-asfloat(r4.x)));
			  r4.x = asuint(asfloat(r4.z) * asfloat(r4.y) + asfloat(r4.x));
			  r4.x = asuint((-asfloat(r5.x)) + asfloat(r4.x));
			  r4.x = asuint(asfloat(r4.w) * asfloat(r4.x) + asfloat(r5.x));
			  r4.x = asuint(asfloat(r4.x) * 0.25);
			  r1.z = asuint(asfloat(r1.z) * 0.125 + asfloat(r4.x));
			  r3.zw = asuint(asfloat(r3.zw) * float2(9.375, 9.375));
			  r4.xy = asuint(floor(asfloat(r3.zw)));
			  r3.zw = asuint(frac(asfloat(r3.zw)));
			  r4.zw = asuint(asfloat(r3.zw) * asfloat(r3.zw));
			  r3.zw = asuint((-asfloat(r3.zw)) * float2(2.0, 2.0) + float2(3.0, 3.0));
			  r3.zw = asuint(asfloat(r3.zw) * asfloat(r4.zw));
			  r5.xyzw = asuint(asfloat(r4.xyxy) + float4(1.0, 0.0, 0.0, 1.0));
			  r4.zw = asuint(asfloat(r4.xy) + float2(1.0, 1.0));
			  r4.xyzw = asuint(int4(asfloat(r4.xyzw)));
			  r4.yw = r4.yw ^ uint2(1103515245u, 1103515245u);
			  r4.xz = r4.yw + r4.xz;
			  r4.xz = r4.yw * r4.xz;
			  r4.y = r4.x >> 5u;
			  r4.x = r4.y ^ r4.x;
			  r4.x = r4.x * 668265261u;
			  r4.x = r4.x >> 8u;
			  r4.x = asuint(float(r4.x));
			  r4.x = asuint(asfloat(r4.x) * 5.96046519e-08);
			  r5.xyzw = asuint(int4(asfloat(r5.xyzw)));
			  r5.yw = r5.yw ^ uint2(1103515245u, 1103515245u);
			  r5.xz = r5.yw + r5.xz;
			  r5.xy = r5.yw * r5.xz;
			  r5.zw = r5.xy >> uint2(5u, 5u);
			  r5.xy = r5.zw ^ r5.xy;
			  r5.xy = r5.xy * uint2(668265261u, 668265261u);
			  r5.xy = r5.xy >> uint2(8u, 8u);
			  r5.xy = asuint(float2(r5.xy));
			  r4.y = asuint(asfloat(r5.y) * 5.96046519e-08);
			  r4.w = r4.z >> 5u;
			  r4.z = r4.w ^ r4.z;
			  r4.z = r4.z * 668265261u;
			  r4.z = r4.z >> 8u;
			  r4.z = asuint(float(r4.z));
			  r4.w = asuint(asfloat(r5.x) * 5.96046519e-08 + (-asfloat(r4.x)));
			  r4.x = asuint(asfloat(r3.z) * asfloat(r4.w) + asfloat(r4.x));
			  r4.z = asuint(asfloat(r4.z) * 5.96046519e-08 + (-asfloat(r4.y)));
			  r3.z = asuint(asfloat(r3.z) * asfloat(r4.z) + asfloat(r4.y));
			  r3.z = asuint((-asfloat(r4.x)) + asfloat(r3.z));
			  r3.z = asuint(asfloat(r3.w) * asfloat(r3.z) + asfloat(r4.x));
			  r1.z = asuint(asfloat(r3.z) * 0.5 + asfloat(r1.z));
			  r1.z = asuint(asfloat(r1.z) * 0.639999986 + -0.217637643);
			  r1.z = asuint(asfloat(r1.z) * 1.25 + 0.217637643);
			  r2.xyz = asuint(asfloat(r1.zzz) * asfloat(r2.xxx) + asfloat(r2.yzw));
			  r1.w = asuint((-asfloat(r1.y)) + 1.0);
			  r4.xyzw = asuint(_Ground.SampleBias(sampler_Ground, asfloat(r1.xw), _GlobalMipBias.x).xyzw);
			  r4.xyz = asuint((-asfloat(r2.xyz)) + asfloat(r4.xyz));
			  r2.xyz = asuint(asfloat(r4.www) * asfloat(r4.xyz) + asfloat(r2.xyz));
			  r1.yz = asuint(asfloat(r1.xw) * float2(4.0, 4.0) + asfloat(r3.xy));
			  r3.xyzw = asuint(_RainTex.SampleBias(sampler_RainTex, asfloat(r1.yz), _GlobalMipBias.x).xyzw);
			  r1.y = asuint(max(asfloat(r3.w), 9.99999997e-07));
			  r1.y = asuint(min(asfloat(r1.y), 0.999998987));
			  r1.y = asuint((-asfloat(r1.y)) + 1.0);
			  r3.xyz = asuint(asfloat(r2.xyz) / asfloat(r1.yyy));
			  r3.xyz = asuint((-asfloat(r2.xyz)) + asfloat(r3.xyz));
			  r2.xyz = asuint(float3(_RainIntensity, _RainIntensity, _RainIntensity) * asfloat(r3.xyz) + asfloat(r2.xyz));
			  r3.x = asuint(_ScreenParams.x / _ScreenParams.y);
			  r1.xy = asuint(asfloat(r1.xw) * float2(2.0, 2.0) + float2(-1.0, -1.0));
			  r3.y = 1065353216u;
			  r1.xy = asuint(asfloat(r3.xy) * asfloat(r1.xy) + float2(0.699999988, -0.5));
			  r1.x = asuint(dot(asfloat(r1.xy), asfloat(r1.xy)));
			  r1.x = asuint(sqrt(asfloat(r1.x)));
			  r1.x = asuint(asfloat(r1.x) + -0.0500000007);
			  r1.x = asuint(saturate(asfloat(r1.x) * 20.0));
			  r1.y = asuint(asfloat(r1.x) * -2.0 + 3.0);
			  r1.x = asuint(asfloat(r1.x) * asfloat(r1.x));
			  r1.x = asuint(asfloat(r1.x) * asfloat(r1.y));
			  r1.yzw = asuint(asfloat(r2.xyz) + float3(-1.0, -1.0, -1.0));
			  r0.xyz = asuint(asfloat(r1.xxx) * asfloat(r1.yzw) + float3(1.0, 1.0, 1.0));
			  o0.xyzw = asfloat(r0.xyzw) * v2.xyzw;
			  return o0;
			}
			ENDHLSL
		}
	}
	Fallback "Hidden/Shader Graph/FallbackError"
}