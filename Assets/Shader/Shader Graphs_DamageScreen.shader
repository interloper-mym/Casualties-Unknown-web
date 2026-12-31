Shader "Shader Graphs/DamageScreen" {
	Properties {
		[NoScaleOffset] _BlitTexture ("_BlitTexture", 2D) = "white" {}
		_DirectionMult ("DirectionMult", Float) = 1
		_Pos ("Pos", Vector) = (4.05,85,0,0)
		_EyeDamage ("EyeDamage", Float) = 0
		_BrainDamage ("BrainDamage", Float) = 0
		[NoScaleOffset] _BrainTex ("BrainTex", 2D) = "white" {}
		_RadAmount ("RadAmount", Float) = 0
		[NoScaleOffset] _RadTex ("RadTex", 2D) = "white" {}
		_Bloodloss ("Bloodloss", Float) = 0
		[HideInInspector] [NoScaleOffset] unity_Lightmaps ("unity_Lightmaps", 2DArray) = "" {}
		[HideInInspector] [NoScaleOffset] unity_LightmapsInd ("unity_LightmapsInd", 2DArray) = "" {}
		[HideInInspector] [NoScaleOffset] unity_ShadowMasks ("unity_ShadowMasks", 2DArray) = "" {}
	}
	SubShader {
		Tags { "RenderPipeline" = "UniversalPipeline" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalFullscreenSubTarget" }
		Pass {
			Name "DrawProcedural"
			Tags { "RenderPipeline" = "UniversalPipeline" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalFullscreenSubTarget" }
			ZWrite Off
			Cull Off
			HLSLPROGRAM
			#pragma target 3.5
			#pragma vertex vert
			#pragma fragment frag
			float _Bloodloss;
			float _BrainDamage;
			float _DirectionMult;
			float _EyeDamage;
			float _FlipY;
			float2 _GlobalMipBias;
			float2 _Pos;
			float _RadAmount;
			float4 _ScreenParams;
			float4 _TimeParameters;
			float3 _WorldSpaceCameraPos;
			float4x4 unity_MatrixInvVP;
			float4x4 unity_MatrixV;
			float4 unity_OrthoParams;
			Texture2D _BlitTexture; SamplerState sampler_BlitTexture;
			Texture2D _BrainTex; SamplerState sampler_BrainTex;
			Texture2D _RadTex; SamplerState sampler_RadTex;
			struct A {
			  uint v0 : SV_VertexID;
			};
			struct V {
			  float4 pos : SV_POSITION;
			  float4 i1 : TEXCOORD0;
			  float4 i2 : TEXCOORD1;
			};
			V vert(A a) {
			  uint4 v0 = a.v0.xxxx;
			  float4 o1 = 0;
			  float4 o2 = 0;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  r0.x = v0.x << 1u;
			  r0.x = r0.x & 2u;
			  r0.z = v0.x & 2u;
			  r0.xy = asuint(float2(r0.xz));
			  r0.xy = asuint(asfloat(r0.xy) * float2(2.0, 2.0) + float2(-1.0, -1.0));
			  o0.xy = asfloat(r0.xy);
			  o0.zw = float2(1.0, 1.0);
			  r1.xy = asuint(asfloat(r0.xy) * float2(0.5, 0.5));
			  r1.z = 1056964608u;
			  r1.xyz = asuint(asfloat(r1.xyz) + float3(0.5, 0.5, 0.5));
			  r0.z = asuint((-asfloat(r1.y)) + 1.0);
			  r0.w = (_FlipY < 0.5) ? 0xffffffffu : 0u;
			  r1.w = (r0.w != 0u) ? r0.z : r1.y;
			  o1.xyzw = asfloat(r1.xwzz);
			  r1.xyzw = asuint(asfloat(r0.yyyy) * unity_MatrixInvVP._m01_m11_m21_m31);
			  r0.xyzw = asuint(unity_MatrixInvVP._m00_m10_m20_m30 * asfloat(r0.xxxx) + asfloat(r1.xyzw));
			  r0.xyzw = asuint(asfloat(r0.xyzw) + unity_MatrixInvVP._m02_m12_m22_m32);
			  r0.xyzw = asuint(asfloat(r0.xyzw) + unity_MatrixInvVP._m03_m13_m23_m33);
			  r0.xyz = asuint(asfloat(r0.xyz) / asfloat(r0.www));
			  r0.xyz = asuint((-asfloat(r0.xyz)) + _WorldSpaceCameraPos.xyz);
			  r0.w = (unity_OrthoParams.w == 0.0) ? 0xffffffffu : 0u;
			  o2.x = (r0.w != 0u) ? asfloat(r0.x) : unity_MatrixV._m20;
			  o2.y = (r0.w != 0u) ? asfloat(r0.y) : unity_MatrixV._m21;
			  o2.z = (r0.w != 0u) ? asfloat(r0.z) : unity_MatrixV._m22;
			  o2.w = 0.0;
			#if !UNITY_UV_STARTS_AT_TOP
			  o1.y = o0.y * 0.5 + 0.5;
			  o0.z = -1.0;
			#endif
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
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  r0.xy = asuint(_ScreenParams.xy * float2(0.25, 0.25));
			  r0.zw = asuint(v1.xy + float2(0.5, 0.5));
			  r1.xy = asuint(asfloat(r0.zw) * asfloat(r0.xy) + float2(0.25, 0.25));
			  r0.xy = asuint(asfloat(r0.xy) * asfloat(r0.zw));
			  r0.zw = asuint(frac(asfloat(r1.xy)));
			  r0.zw = asuint(asfloat(r0.zw) + float2(-0.5, -0.5));
			  r0.zw = asuint(abs(asfloat(r0.zw)) * float2(4.0, 4.0) + float2(-1.0, -1.0));
			  r1.xy = asuint(ddx(asfloat(r0.xy)));
			  r1.zw = asuint(ddy(asfloat(r0.xy)));
			  r0.x = asuint(dot(asfloat(r1.xz), asfloat(r1.xz)));
			  r0.y = asuint(dot(asfloat(r1.yw), asfloat(r1.yw)));
			  r1.xy = asuint(sqrt(asfloat(r0.xy)));
			  r0.xy = asuint(float2(0.349999994, 0.349999994) / asfloat(r1.xy));
			  r1.x = asuint(max(asfloat(r1.y), asfloat(r1.x)));
			  r1.x = asuint(saturate((-asfloat(r1.x)) + 1.10000002));
			  r1.x = asuint(sqrt(asfloat(r1.x)));
			  r0.xy = asuint(asfloat(r0.xy) * asfloat(r0.zw));
			  r0.xy = asuint(max(asfloat(r0.xy), float2(-1.0, -1.0)));
			  r0.xy = asuint(min(asfloat(r0.xy), float2(1.0, 1.0)));
			  r0.x = asuint(asfloat(r0.x) * asfloat(r0.y));
			  r0.x = asuint(asfloat(r1.x) * asfloat(r0.x));
			  r0.x = asuint(asfloat(r0.x) * 0.5 + 0.5);
			  r0.x = asuint(asfloat(r0.x) * _BrainDamage);
			  r0.x = asuint(asfloat(r0.x) * 2.5 + 1.0);
			  r1.yw = uint2(2147483648u, 0u);
			  r0.y = asuint(_BrainDamage + _Bloodloss);
			  r1.xz = asuint(asfloat(r0.yy) * float2(-0.00286380015, 0.00286380015));
			  r2.xz = asuint(asfloat(r0.yy) * float2(0.00860000029, -0.00860000029));
			  r1.xyzw = asuint(asfloat(r1.xyzw) + v1.xyxy);
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, asfloat(r1.zw), _GlobalMipBias.x).xyzw);
			  r0.yzw = asuint(asfloat(r3.xyz) * float3(0.300000012, 0.300000012, 0.300000012));
			  r2.yw = uint2(0u, 2147483648u);
			  r2.xyzw = asuint(asfloat(r2.zwxy) + v1.xyxy);
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, asfloat(r2.xy), _GlobalMipBias.x).xyzw);
			  r2.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, asfloat(r2.zw), _GlobalMipBias.x).xyzw);
			  r2.xyz = asuint(asfloat(r2.xyz) * float3(0.200000003, 0.200000003, 0.200000003));
			  r1.xyz = asuint(asfloat(r1.xyz) * float3(0.300000012, 0.300000012, 0.300000012) + asfloat(r2.xyz));
			  r0.yzw = asuint(asfloat(r3.xyz) * float3(0.200000003, 0.200000003, 0.200000003) + asfloat(r0.yzw));
			  r0.yzw = asuint(asfloat(r1.xyz) + asfloat(r0.yzw));
			  r1.x = asuint(dot(asfloat(r0.yzw), float3(0.212672904, 0.715152204, 0.0721750036)));
			  r0.yzw = asuint(asfloat(r0.yzw) + (-asfloat(r1.xxx)));
			  r0.xyz = asuint(asfloat(r0.xxx) * asfloat(r0.yzw) + asfloat(r1.xxx));
			  r0.xyz = asuint(asfloat(r0.xyz) + float3(-0.217637643, -0.217637643, -0.217637643));
			  r1.xy = asuint(v1.xy * float2(0.5, 0.5));
			  r1.xyzw = asuint(_TimeParameters.xxxx * float4(0.00999999978, 0.00999999978, -0.00700000022, -0.00700000022) + asfloat(r1.xyxy));
			  r2.xyzw = asuint(_BrainTex.SampleBias(sampler_BrainTex, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.xyzw = asuint(_BrainTex.SampleBias(sampler_BrainTex, asfloat(r1.zw), _GlobalMipBias.x).xyzw);
			  r0.w = asuint(asfloat(r1.x) + asfloat(r2.x));
			  r0.w = asuint(asfloat(r0.w) * 0.5 + -0.0250000004);
			  r0.w = asuint(asfloat(r0.w) * _BrainDamage);
			  r0.w = asuint(asfloat(r0.w) * 3.0 + 1.0);
			  r0.xyw = asuint(asfloat(r0.yzx) * asfloat(r0.www) + float3(0.217637643, 0.217637643, 0.217637643));
			  r1.x = (asfloat(r0.x) >= asfloat(r0.y)) ? 0xffffffffu : 0u;
			  r1.x = r1.x & 1065353216u;
			  r2.xy = r0.yx;
			  r3.xy = asuint(asfloat(r0.xy) + (-asfloat(r2.xy)));
			  r2.zw = uint2(3212836864u, 1059760811u);
			  r3.zw = uint2(1065353216u, 3212836864u);
			  r1.xyzw = asuint(asfloat(r1.xxxx) * asfloat(r3.xyzw) + asfloat(r2.xyzw));
			  r2.x = (asfloat(r0.w) >= asfloat(r1.x)) ? 0xffffffffu : 0u;
			  r2.x = r2.x & 1065353216u;
			  r0.xyz = r1.xyw;
			  r1.xyw = r0.wyx;
			  r1.xyzw = asuint((-asfloat(r0.xyzw)) + asfloat(r1.xyzw));
			  r0.xyzw = asuint(asfloat(r2.xxxx) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  r1.x = asuint((-asfloat(r0.y)) + asfloat(r0.w));
			  r0.y = asuint(min(asfloat(r0.y), asfloat(r0.w)));
			  r0.y = asuint((-asfloat(r0.y)) + asfloat(r0.x));
			  r0.w = asuint(asfloat(r0.y) * 6.0 + 1.00000001e-10);
			  r0.w = asuint(asfloat(r1.x) / asfloat(r0.w));
			  r0.z = asuint(asfloat(r0.w) + asfloat(r0.z));
			  r0.z = asuint(_BrainDamage * 0.25 + abs(asfloat(r0.z)));
			  r0.w = (1.0 < asfloat(r0.z)) ? 0xffffffffu : 0u;
			  r1.xy = asuint(asfloat(r0.zz) + float2(1.0, -1.0));
			  r0.w = (r0.w != 0u) ? r1.y : r0.z;
			  r0.z = (asfloat(r0.z) < 0.0) ? 0xffffffffu : 0u;
			  r0.z = (r0.z != 0u) ? r1.x : r0.w;
			  r1.xyz = asuint(asfloat(r0.zzz) + float3(1.0, 0.666666687, 0.333333343));
			  r1.xyz = asuint(frac(asfloat(r1.xyz)));
			  r1.xyz = asuint(asfloat(r1.xyz) * float3(6.0, 6.0, 6.0) + float3(-3.0, -3.0, -3.0));
			  r1.xyz = asuint(saturate(abs(asfloat(r1.xyz)) + float3(-1.0, -1.0, -1.0)));
			  r1.xyz = asuint(asfloat(r1.xyz) + float3(-1.0, -1.0, -1.0));
			  r0.z = asuint(asfloat(r0.x) + 1.00000001e-10);
			  r0.w = asuint(asfloat(r0.y) / asfloat(r0.z));
			  r0.y = (asfloat(r0.y) == 0.0) ? 0xffffffffu : 0u;
			  r0.x = (r0.y != 0u) ? r0.x : r0.z;
			  r0.yzw = asuint(asfloat(r0.www) * asfloat(r1.xyz) + float3(1.0, 1.0, 1.0));
			  r1.xyz = asuint(asfloat(r0.yzw) * asfloat(r0.xxx));
			  r1.w = asuint(dot(asfloat(r1.xyz), float3(0.212672904, 0.715152204, 0.0721750036)));
			  r0.xyz = asuint(asfloat(r0.xxx) * asfloat(r0.yzw) + (-asfloat(r1.www)));
			  r2.xy = asuint(v1.xy * float2(2.0, 2.0) + float2(-1.0, -1.0));
			  r2.yzw = asuint((-asfloat(r2.yyy)) * unity_MatrixInvVP._m01_m11_m31);
			  r2.xyz = asuint(unity_MatrixInvVP._m00_m10_m30 * asfloat(r2.xxx) + asfloat(r2.yzw));
			  r2.xyz = asuint(asfloat(r2.xyz) + unity_MatrixInvVP._m03_m13_m33);
			  r2.xyz = asuint(asfloat(r2.yxy) / asfloat(r2.zzz));
			  r0.w = asuint((-_DirectionMult) * 8.0 + _Pos.x);
			  r0.w = asuint((-asfloat(r0.w)) + asfloat(r2.y));
			  r2.xyz = asuint(asfloat(r2.xyz) + (-_Pos.yxy));
			  r0.w = asuint(asfloat(r0.w) * _DirectionMult);
			  r0.w = asuint(asfloat(r0.w) * 0.100000001);
			  r0.w = asuint(abs(asfloat(r2.x)) * 0.0500000007 + asfloat(r0.w));
			  r2.x = asuint(dot(asfloat(r2.yz), asfloat(r2.yz)));
			  r2.x = asuint(sqrt(asfloat(r2.x)));
			  r2.x = asuint((-asfloat(r2.x)) * 0.0670000017 + 1.0);
			  r0.w = asuint(asfloat(r0.w) + -1.0);
			  r2.y = asuint(saturate(_EyeDamage));
			  r0.w = asuint(asfloat(r2.y) * asfloat(r0.w) + 1.0);
			  r2.x = asuint((-asfloat(r0.w)) + asfloat(r2.x));
			  r2.y = asuint(saturate(_EyeDamage + -1.0));
			  r0.w = asuint(saturate(asfloat(r2.y) * asfloat(r2.x) + asfloat(r0.w)));
			  r2.x = asuint(asfloat(r0.w) + -0.5);
			  r2.x = asuint(saturate(asfloat(r2.x) * 2.04081631));
			  r2.y = asuint(asfloat(r2.x) * -2.0 + 3.0);
			  r2.x = asuint(asfloat(r2.x) * asfloat(r2.x));
			  r2.x = asuint(asfloat(r2.x) * asfloat(r2.y));
			  r0.xyz = asuint(asfloat(r2.xxx) * asfloat(r0.xyz) + asfloat(r1.www));
			  r0.xyz = asuint(asfloat(r0.xyz) * asfloat(r0.www));
			  r0.w = (0.0 < _EyeDamage) ? 0xffffffffu : 0u;
			  r0.xyz = (r0.www != 0u) ? r0.xyz : r1.xyz;
			  r0.w = asuint(dot(_TimeParameters.xx, float2(12.9898005, 78.2330017)));
			  r0.w = asuint(sin(asfloat(r0.w)));
			  r0.w = asuint(asfloat(r0.w) * 43758.5469);
			  r0.w = asuint(frac(asfloat(r0.w)));
			  r1.x = asuint(asfloat(r0.w) * 1000.0);
			  r0.w = asuint(dot(_TimeParameters.yy, float2(12.9898005, 78.2330017)));
			  r0.w = asuint(sin(asfloat(r0.w)));
			  r0.w = asuint(asfloat(r0.w) * 43758.5469);
			  r0.w = asuint(frac(asfloat(r0.w)));
			  r1.y = asuint(asfloat(r0.w) * 800.0);
			  r1.xy = asuint(v1.xy * float2(0.5, 0.349999994) + asfloat(r1.xy));
			  r1.xyzw = asuint(_RadTex.SampleBias(sampler_RadTex, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r0.w = asuint((-_RadAmount) + 1.04999995);
			  r1.xyz = (asfloat(r1.xyz) >= asfloat(r0.www)) ? uint3(0xffffffffu,0xffffffffu,0xffffffffu) : uint3(0u,0u,0u);
			  r1.xyz = r1.xyz & uint3(1065353216u, 1065353216u, 1065353216u);
			  o0.xyz = max(asfloat(r0.xyz), asfloat(r1.xyz));
			  o0.w = 1.0;
			  return o0;
			}
			ENDHLSL
		}
		Pass {
			Name "Blit"
			Tags { "RenderPipeline" = "UniversalPipeline" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalFullscreenSubTarget" }
			ZWrite Off
			Cull Off
			HLSLPROGRAM
			#pragma target 3.5
			#pragma vertex vert
			#pragma fragment frag
			float _Bloodloss;
			float _BrainDamage;
			float _DirectionMult;
			float _EyeDamage;
			float _FlipY;
			float2 _GlobalMipBias;
			float2 _Pos;
			float _RadAmount;
			float4 _ScreenParams;
			float4 _TimeParameters;
			float3 _WorldSpaceCameraPos;
			float4x4 unity_MatrixInvVP;
			float4x4 unity_MatrixV;
			float4 unity_OrthoParams;
			Texture2D _BlitTexture; SamplerState sampler_BlitTexture;
			Texture2D _BrainTex; SamplerState sampler_BrainTex;
			Texture2D _RadTex; SamplerState sampler_RadTex;
			struct A {
			  uint v0 : SV_VertexID;
			  float4 v1 : POSITION0;
			};
			struct V {
			  float4 pos : SV_POSITION;
			  float4 i1 : TEXCOORD0;
			  float4 i2 : TEXCOORD1;
			};
			V vert(A a) {
			  uint4 v0 = a.v0.xxxx;
			  float4 v1 = a.v1;
			  float4 o1 = 0;
			  float4 o2 = 0;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  r0.x = v0.x & 1u;
			  r0.y = v0.x >> 1u;
			  r0.x = (0u-r0.x) + (0u-r0.y);
			  r0.x = r0.x + 1u;
			  r0.x = r0.x & 1u;
			  r1.xy = asuint(float2(r0.yx));
			  r0.xy = asuint(asfloat(r1.xy) * float2(2.0, 2.0) + float2(-1.0, -1.0));
			  o0.xy = asfloat(r0.xy);
			  o0.zw = float2(1.0, 1.0);
			  r1.xy = asuint(asfloat(r0.xy) * float2(0.5, 0.5));
			  r1.z = 1056964608u;
			  r1.xyz = asuint(asfloat(r1.xyz) + float3(0.5, 0.5, 0.5));
			  r0.z = asuint((-asfloat(r1.y)) + 1.0);
			  r0.w = (_FlipY < 0.5) ? 0xffffffffu : 0u;
			  r1.w = (r0.w != 0u) ? r0.z : r1.y;
			  o1.xyzw = asfloat(r1.xwzz);
			  r1.xyzw = asuint(asfloat(r0.yyyy) * unity_MatrixInvVP._m01_m11_m21_m31);
			  r0.xyzw = asuint(unity_MatrixInvVP._m00_m10_m20_m30 * asfloat(r0.xxxx) + asfloat(r1.xyzw));
			  r0.xyzw = asuint(asfloat(r0.xyzw) + unity_MatrixInvVP._m02_m12_m22_m32);
			  r0.xyzw = asuint(asfloat(r0.xyzw) + unity_MatrixInvVP._m03_m13_m23_m33);
			  r0.xyz = asuint(asfloat(r0.xyz) / asfloat(r0.www));
			  r0.xyz = asuint((-asfloat(r0.xyz)) + _WorldSpaceCameraPos.xyz);
			  r0.w = (unity_OrthoParams.w == 0.0) ? 0xffffffffu : 0u;
			  o2.x = (r0.w != 0u) ? asfloat(r0.x) : unity_MatrixV._m20;
			  o2.y = (r0.w != 0u) ? asfloat(r0.y) : unity_MatrixV._m21;
			  o2.z = (r0.w != 0u) ? asfloat(r0.z) : unity_MatrixV._m22;
			  o2.w = 0.0;
			#if !UNITY_UV_STARTS_AT_TOP
			  o1.y = o0.y * 0.5 + 0.5;
			  o0.z = -1.0;
			#endif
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
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  r0.xy = asuint(_ScreenParams.xy * float2(0.25, 0.25));
			  r0.zw = asuint(v1.xy + float2(0.5, 0.5));
			  r1.xy = asuint(asfloat(r0.zw) * asfloat(r0.xy) + float2(0.25, 0.25));
			  r0.xy = asuint(asfloat(r0.xy) * asfloat(r0.zw));
			  r0.zw = asuint(frac(asfloat(r1.xy)));
			  r0.zw = asuint(asfloat(r0.zw) + float2(-0.5, -0.5));
			  r0.zw = asuint(abs(asfloat(r0.zw)) * float2(4.0, 4.0) + float2(-1.0, -1.0));
			  r1.xy = asuint(ddx(asfloat(r0.xy)));
			  r1.zw = asuint(ddy(asfloat(r0.xy)));
			  r0.x = asuint(dot(asfloat(r1.xz), asfloat(r1.xz)));
			  r0.y = asuint(dot(asfloat(r1.yw), asfloat(r1.yw)));
			  r1.xy = asuint(sqrt(asfloat(r0.xy)));
			  r0.xy = asuint(float2(0.349999994, 0.349999994) / asfloat(r1.xy));
			  r1.x = asuint(max(asfloat(r1.y), asfloat(r1.x)));
			  r1.x = asuint(saturate((-asfloat(r1.x)) + 1.10000002));
			  r1.x = asuint(sqrt(asfloat(r1.x)));
			  r0.xy = asuint(asfloat(r0.xy) * asfloat(r0.zw));
			  r0.xy = asuint(max(asfloat(r0.xy), float2(-1.0, -1.0)));
			  r0.xy = asuint(min(asfloat(r0.xy), float2(1.0, 1.0)));
			  r0.x = asuint(asfloat(r0.x) * asfloat(r0.y));
			  r0.x = asuint(asfloat(r1.x) * asfloat(r0.x));
			  r0.x = asuint(asfloat(r0.x) * 0.5 + 0.5);
			  r0.x = asuint(asfloat(r0.x) * _BrainDamage);
			  r0.x = asuint(asfloat(r0.x) * 2.5 + 1.0);
			  r1.yw = uint2(2147483648u, 0u);
			  r0.y = asuint(_BrainDamage + _Bloodloss);
			  r1.xz = asuint(asfloat(r0.yy) * float2(-0.00286380015, 0.00286380015));
			  r2.xz = asuint(asfloat(r0.yy) * float2(0.00860000029, -0.00860000029));
			  r1.xyzw = asuint(asfloat(r1.xyzw) + v1.xyxy);
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, asfloat(r1.zw), _GlobalMipBias.x).xyzw);
			  r0.yzw = asuint(asfloat(r3.xyz) * float3(0.300000012, 0.300000012, 0.300000012));
			  r2.yw = uint2(0u, 2147483648u);
			  r2.xyzw = asuint(asfloat(r2.zwxy) + v1.xyxy);
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, asfloat(r2.xy), _GlobalMipBias.x).xyzw);
			  r2.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, asfloat(r2.zw), _GlobalMipBias.x).xyzw);
			  r2.xyz = asuint(asfloat(r2.xyz) * float3(0.200000003, 0.200000003, 0.200000003));
			  r1.xyz = asuint(asfloat(r1.xyz) * float3(0.300000012, 0.300000012, 0.300000012) + asfloat(r2.xyz));
			  r0.yzw = asuint(asfloat(r3.xyz) * float3(0.200000003, 0.200000003, 0.200000003) + asfloat(r0.yzw));
			  r0.yzw = asuint(asfloat(r1.xyz) + asfloat(r0.yzw));
			  r1.x = asuint(dot(asfloat(r0.yzw), float3(0.212672904, 0.715152204, 0.0721750036)));
			  r0.yzw = asuint(asfloat(r0.yzw) + (-asfloat(r1.xxx)));
			  r0.xyz = asuint(asfloat(r0.xxx) * asfloat(r0.yzw) + asfloat(r1.xxx));
			  r0.xyz = asuint(asfloat(r0.xyz) + float3(-0.217637643, -0.217637643, -0.217637643));
			  r1.xy = asuint(v1.xy * float2(0.5, 0.5));
			  r1.xyzw = asuint(_TimeParameters.xxxx * float4(0.00999999978, 0.00999999978, -0.00700000022, -0.00700000022) + asfloat(r1.xyxy));
			  r2.xyzw = asuint(_BrainTex.SampleBias(sampler_BrainTex, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.xyzw = asuint(_BrainTex.SampleBias(sampler_BrainTex, asfloat(r1.zw), _GlobalMipBias.x).xyzw);
			  r0.w = asuint(asfloat(r1.x) + asfloat(r2.x));
			  r0.w = asuint(asfloat(r0.w) * 0.5 + -0.0250000004);
			  r0.w = asuint(asfloat(r0.w) * _BrainDamage);
			  r0.w = asuint(asfloat(r0.w) * 3.0 + 1.0);
			  r0.xyw = asuint(asfloat(r0.yzx) * asfloat(r0.www) + float3(0.217637643, 0.217637643, 0.217637643));
			  r1.x = (asfloat(r0.x) >= asfloat(r0.y)) ? 0xffffffffu : 0u;
			  r1.x = r1.x & 1065353216u;
			  r2.xy = r0.yx;
			  r3.xy = asuint(asfloat(r0.xy) + (-asfloat(r2.xy)));
			  r2.zw = uint2(3212836864u, 1059760811u);
			  r3.zw = uint2(1065353216u, 3212836864u);
			  r1.xyzw = asuint(asfloat(r1.xxxx) * asfloat(r3.xyzw) + asfloat(r2.xyzw));
			  r2.x = (asfloat(r0.w) >= asfloat(r1.x)) ? 0xffffffffu : 0u;
			  r2.x = r2.x & 1065353216u;
			  r0.xyz = r1.xyw;
			  r1.xyw = r0.wyx;
			  r1.xyzw = asuint((-asfloat(r0.xyzw)) + asfloat(r1.xyzw));
			  r0.xyzw = asuint(asfloat(r2.xxxx) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  r1.x = asuint((-asfloat(r0.y)) + asfloat(r0.w));
			  r0.y = asuint(min(asfloat(r0.y), asfloat(r0.w)));
			  r0.y = asuint((-asfloat(r0.y)) + asfloat(r0.x));
			  r0.w = asuint(asfloat(r0.y) * 6.0 + 1.00000001e-10);
			  r0.w = asuint(asfloat(r1.x) / asfloat(r0.w));
			  r0.z = asuint(asfloat(r0.w) + asfloat(r0.z));
			  r0.z = asuint(_BrainDamage * 0.25 + abs(asfloat(r0.z)));
			  r0.w = (1.0 < asfloat(r0.z)) ? 0xffffffffu : 0u;
			  r1.xy = asuint(asfloat(r0.zz) + float2(1.0, -1.0));
			  r0.w = (r0.w != 0u) ? r1.y : r0.z;
			  r0.z = (asfloat(r0.z) < 0.0) ? 0xffffffffu : 0u;
			  r0.z = (r0.z != 0u) ? r1.x : r0.w;
			  r1.xyz = asuint(asfloat(r0.zzz) + float3(1.0, 0.666666687, 0.333333343));
			  r1.xyz = asuint(frac(asfloat(r1.xyz)));
			  r1.xyz = asuint(asfloat(r1.xyz) * float3(6.0, 6.0, 6.0) + float3(-3.0, -3.0, -3.0));
			  r1.xyz = asuint(saturate(abs(asfloat(r1.xyz)) + float3(-1.0, -1.0, -1.0)));
			  r1.xyz = asuint(asfloat(r1.xyz) + float3(-1.0, -1.0, -1.0));
			  r0.z = asuint(asfloat(r0.x) + 1.00000001e-10);
			  r0.w = asuint(asfloat(r0.y) / asfloat(r0.z));
			  r0.y = (asfloat(r0.y) == 0.0) ? 0xffffffffu : 0u;
			  r0.x = (r0.y != 0u) ? r0.x : r0.z;
			  r0.yzw = asuint(asfloat(r0.www) * asfloat(r1.xyz) + float3(1.0, 1.0, 1.0));
			  r1.xyz = asuint(asfloat(r0.yzw) * asfloat(r0.xxx));
			  r1.w = asuint(dot(asfloat(r1.xyz), float3(0.212672904, 0.715152204, 0.0721750036)));
			  r0.xyz = asuint(asfloat(r0.xxx) * asfloat(r0.yzw) + (-asfloat(r1.www)));
			  r2.xy = asuint(v1.xy * float2(2.0, 2.0) + float2(-1.0, -1.0));
			  r2.yzw = asuint((-asfloat(r2.yyy)) * unity_MatrixInvVP._m01_m11_m31);
			  r2.xyz = asuint(unity_MatrixInvVP._m00_m10_m30 * asfloat(r2.xxx) + asfloat(r2.yzw));
			  r2.xyz = asuint(asfloat(r2.xyz) + unity_MatrixInvVP._m03_m13_m33);
			  r2.xyz = asuint(asfloat(r2.yxy) / asfloat(r2.zzz));
			  r0.w = asuint((-_DirectionMult) * 8.0 + _Pos.x);
			  r0.w = asuint((-asfloat(r0.w)) + asfloat(r2.y));
			  r2.xyz = asuint(asfloat(r2.xyz) + (-_Pos.yxy));
			  r0.w = asuint(asfloat(r0.w) * _DirectionMult);
			  r0.w = asuint(asfloat(r0.w) * 0.100000001);
			  r0.w = asuint(abs(asfloat(r2.x)) * 0.0500000007 + asfloat(r0.w));
			  r2.x = asuint(dot(asfloat(r2.yz), asfloat(r2.yz)));
			  r2.x = asuint(sqrt(asfloat(r2.x)));
			  r2.x = asuint((-asfloat(r2.x)) * 0.0670000017 + 1.0);
			  r0.w = asuint(asfloat(r0.w) + -1.0);
			  r2.y = asuint(saturate(_EyeDamage));
			  r0.w = asuint(asfloat(r2.y) * asfloat(r0.w) + 1.0);
			  r2.x = asuint((-asfloat(r0.w)) + asfloat(r2.x));
			  r2.y = asuint(saturate(_EyeDamage + -1.0));
			  r0.w = asuint(saturate(asfloat(r2.y) * asfloat(r2.x) + asfloat(r0.w)));
			  r2.x = asuint(asfloat(r0.w) + -0.5);
			  r2.x = asuint(saturate(asfloat(r2.x) * 2.04081631));
			  r2.y = asuint(asfloat(r2.x) * -2.0 + 3.0);
			  r2.x = asuint(asfloat(r2.x) * asfloat(r2.x));
			  r2.x = asuint(asfloat(r2.x) * asfloat(r2.y));
			  r0.xyz = asuint(asfloat(r2.xxx) * asfloat(r0.xyz) + asfloat(r1.www));
			  r0.xyz = asuint(asfloat(r0.xyz) * asfloat(r0.www));
			  r0.w = (0.0 < _EyeDamage) ? 0xffffffffu : 0u;
			  r0.xyz = (r0.www != 0u) ? r0.xyz : r1.xyz;
			  r0.w = asuint(dot(_TimeParameters.xx, float2(12.9898005, 78.2330017)));
			  r0.w = asuint(sin(asfloat(r0.w)));
			  r0.w = asuint(asfloat(r0.w) * 43758.5469);
			  r0.w = asuint(frac(asfloat(r0.w)));
			  r1.x = asuint(asfloat(r0.w) * 1000.0);
			  r0.w = asuint(dot(_TimeParameters.yy, float2(12.9898005, 78.2330017)));
			  r0.w = asuint(sin(asfloat(r0.w)));
			  r0.w = asuint(asfloat(r0.w) * 43758.5469);
			  r0.w = asuint(frac(asfloat(r0.w)));
			  r1.y = asuint(asfloat(r0.w) * 800.0);
			  r1.xy = asuint(v1.xy * float2(0.5, 0.349999994) + asfloat(r1.xy));
			  r1.xyzw = asuint(_RadTex.SampleBias(sampler_RadTex, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r0.w = asuint((-_RadAmount) + 1.04999995);
			  r1.xyz = (asfloat(r1.xyz) >= asfloat(r0.www)) ? uint3(0xffffffffu,0xffffffffu,0xffffffffu) : uint3(0u,0u,0u);
			  r1.xyz = r1.xyz & uint3(1065353216u, 1065353216u, 1065353216u);
			  o0.xyz = max(asfloat(r0.xyz), asfloat(r1.xyz));
			  o0.w = 1.0;
			  return o0;
			}
			ENDHLSL
		}
	}
	Fallback "Hidden/Shader Graph/FallbackError"
}