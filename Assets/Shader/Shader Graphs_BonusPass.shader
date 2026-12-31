Shader "Shader Graphs/BonusPass" {
	Properties {
		[NoScaleOffset] _BlitTexture ("_BlitTexture", 2D) = "white" {}
		_BlurIntensity ("BlurIntensity", Float) = 1
		_HungerIntensity ("HungerIntensity", Float) = 0
		_WaterAmount ("WaterAmount", Float) = 0
		_DropletAmount ("DropletAmount", Float) = 1
		_DropletNoise ("DropletNoise", Float) = 0
		_DropletColor ("DropletColor", Color) = (1,1,1,0)
		_SicknessAmount ("SicknessAmount", Float) = 1
		_Insanity ("Insanity", Float) = 0
		[NoScaleOffset] _SampleTexture2D_9ff60a9ed66a4839992ec5a55556a386_Texture_1_Texture2D ("Texture2D", 2D) = "white" {}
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
			float _BlurIntensity;
			float _DropletAmount;
			float4 _DropletColor;
			float _DropletNoise;
			float _FlipY;
			float2 _GlobalMipBias;
			float _HungerIntensity;
			float _Insanity;
			float4 _ScreenParams;
			float _SicknessAmount;
			float4 _TimeParameters;
			float _WaterAmount;
			float3 _WorldSpaceCameraPos;
			float4x4 unity_MatrixInvVP;
			float4x4 unity_MatrixV;
			float4 unity_OrthoParams;
			Texture2D _BlitTexture; SamplerState sampler_BlitTexture;
			Texture2D _SampleTexture2D_9ff60a9ed66a4839992ec5a55556a386_Texture_1_Texture2D; SamplerState sampler_SampleTexture2D_9ff60a9ed66a4839992ec5a55556a386_Texture_1_Texture2D;
			float4 _BlitTexture_TexelSize;
			#define _TS__BlitTexture _BlitTexture_TexelSize
			float2 InlineUV(float2 u, int wrap, int filt, float4 ts) {
			  if (wrap == 0) u = frac(u); else if (wrap == 1) u = saturate(u); else u = abs(frac(u * 0.5 + 0.5) * 2.0 - 1.0);
			  if (filt == 0 && ts.z > 0) u = (floor(u * ts.zw) + 0.5) * ts.xy;
			  return u;
			}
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
			  uint4 r4 = 0;
			  uint4 r5 = 0;
			  uint4 r6 = 0;
			  r0.xy = asuint(v1.xy * float2(2.0, 2.0) + float2(-1.0, -1.0));
			  r0.x = asuint(dot(asfloat(r0.xy), asfloat(r0.xy)));
			  r0.x = asuint(sqrt(asfloat(r0.x)));
			  r0.y = asuint(saturate(_BlurIntensity * asfloat(r0.x) + -0.100000001));
			  r0.y = asuint(max(asfloat(r0.y), _WaterAmount));
			  r0.z = asuint((-_DropletAmount) * 0.300000012 + 1.0);
			  r1.xyzw = asuint(_SampleTexture2D_9ff60a9ed66a4839992ec5a55556a386_Texture_1_Texture2D.SampleBias(sampler_SampleTexture2D_9ff60a9ed66a4839992ec5a55556a386_Texture_1_Texture2D, v1.xy, _GlobalMipBias.x).xyzw);
			  r1.xy = asuint(asfloat(r1.xx) * float2(0.100000001, 0.100000001) + v1.xy);
			  r2.y = asuint(_ScreenParams.y / _ScreenParams.x);
			  r2.x = 1065353216u;
			  r1.xy = asuint(asfloat(r1.xy) * asfloat(r2.xy) + float2(_DropletNoise, _DropletNoise));
			  r1.xy = asuint(asfloat(r1.xy) * float2(10.0, 10.0));
			  r1.zw = asuint(floor(asfloat(r1.xy)));
			  r1.xy = asuint(frac(asfloat(r1.xy)));
			  r2.xy = uint2(0u, 1090519040u);
			  r0.w = 4294967295u;
			  [loop] while(true) {
			  r2.z = (asint(1u) < asint(r0.w)) ? 0xffffffffu : 0u;
			  if (r2.z != 0u) break;
			  r3.y = asuint(float(asint(r0.w)));
			  r2.zw = r2.xy;
			  r3.z = 4294967295u;
			  [loop] while(true) {
			  r3.w = (asint(1u) < asint(r3.z)) ? 0xffffffffu : 0u;
			  if (r3.w != 0u) break;
			  r3.x = asuint(float(asint(r3.z)));
			  r4.xy = asuint(asfloat(r1.zw) + asfloat(r3.xy));
			  r4.xy = asuint(int2(asfloat(r4.xy)));
			  r3.w = r4.y ^ 1103515245u;
			  r4.x = r3.w + r4.x;
			  r4.x = r3.w * r4.x;
			  r4.y = r4.x >> 5u;
			  r4.x = r4.y ^ r4.x;
			  r4.y = r4.x * 668265261u;
			  r4.z = r4.y << 3u;
			  r4.x = r3.w ^ r4.z;
			  r4.xy = r4.xy >> uint2(8u, 8u);
			  r4.xy = asuint(float2(r4.xy));
			  r4.xy = asuint(asfloat(r4.xy) * float2(5.96046539e-06, 5.96046539e-06));
			  r5.x = asuint(sin(asfloat(r4.x)));
			  r5.y = asuint(cos(asfloat(r4.y)));
			  r3.xw = asuint(asfloat(r5.xy) * float2(0.5, 0.5) + asfloat(r3.xy));
			  r3.xw = asuint((-asfloat(r1.xy)) + asfloat(r3.xw));
			  r3.xw = asuint(asfloat(r3.xw) + float2(0.5, 0.5));
			  r3.x = asuint(dot(asfloat(r3.xw), asfloat(r3.xw)));
			  r3.x = asuint(sqrt(asfloat(r3.x)));
			  r3.w = (asfloat(r3.x) < asfloat(r2.w)) ? 0xffffffffu : 0u;
			  r2.zw = (r3.ww != 0u) ? r3.xx : r2.zw;
			  r3.z = r3.z + 1u;
			  }
			  r2.xy = r2.zw;
			  r0.w = r0.w + 1u;
			  }
			  r0.w = asuint((-asfloat(r2.x)) + 1.0);
			  r0.z = asuint((-asfloat(r0.z)) + asfloat(r0.w));
			  r0.z = asuint(saturate(asfloat(r0.z) * 6.66666651));
			  r0.w = asuint(asfloat(r0.z) * -2.0 + 3.0);
			  r0.z = asuint(asfloat(r0.z) * asfloat(r0.z));
			  r0.z = asuint(asfloat(r0.z) * asfloat(r0.w));
			  r0.z = asuint(asfloat(r0.z) * 0.769999981);
			  r0.y = asuint(max(asfloat(r0.z), asfloat(r0.y)));
			  r1.xyzw = asuint(asfloat(r0.yyyy) * float4(0.0149999997, 0.0, 0.0212136004, 0.0212136004) + v1.xyxy);
			  r2.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r1.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r1.zw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r2.xyz));
			  r2.xyzw = asuint(asfloat(r0.yyyy) * float4(0.0, 0.0149999997, 0.0106068002, 0.0106068002) + v1.xyxy);
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r2.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r3.xyz));
			  r3.xyzw = asuint(asfloat(r0.yyyy) * float4(-0.0212136004, 0.0212136004, -0.0149999997, 0.0) + v1.xyxy);
			  r4.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r4.xyz));
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.zw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r3.xyz));
			  r3.xyzw = asuint(asfloat(r0.yyyy) * float4(-0.0212136004, -0.0212136004, 0.0, -0.0149999997) + v1.xyxy);
			  r4.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r4.xyz));
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.zw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r3.xyz));
			  r2.xy = asuint(asfloat(r0.yy) * float2(0.0212136004, -0.0212136004) + v1.xy);
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r2.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r3.xyz));
			  r3.xyzw = asuint(asfloat(r0.yyyy) * float4(0.00749999983, 0.0, 0.0, 0.00749999983) + v1.xyxy);
			  r4.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r4.xyz));
			  r2.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r2.zw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r2.xyz));
			  r2.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.zw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r2.xyz));
			  r2.xyzw = asuint(asfloat(r0.yyyy) * float4(-0.0106068002, 0.0106068002, -0.0106068002, -0.0106068002) + v1.xyxy);
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r2.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r3.xyz));
			  r3.xyzw = asuint(asfloat(r0.yyyy) * float4(-0.00749999983, 0.00749999983, 0.0, -0.00749999983) + v1.xyxy);
			  r4.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r4.xyz));
			  r2.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r2.zw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r2.xyz));
			  r2.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.zw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r2.xyz));
			  r0.yw = asuint(asfloat(r0.yy) * float2(0.0106068002, -0.0106068002) + v1.xy);
			  r2.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r0.yw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r2.xyz));
			  r2.xyz = asuint(asfloat(r1.xyz) * float3(0.0625, 0.0625, 0.0625));
			  r0.y = asuint(_TimeParameters.x * 4.0);
			  r3.x = asuint(sin(asfloat(r0.y)));
			  r0.y = asuint(_TimeParameters.x * 4.0 + 3.14159298);
			  r3.y = asuint(cos(asfloat(r0.y)));
			  r0.y = asuint(_Insanity * 0.0149999997);
			  r3.zw = asuint(asfloat(r3.xy) * asfloat(r0.yy) + v1.xy);
			  r4.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.zw), 2, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r0.yw = asuint((-asfloat(r3.xy)) * asfloat(r0.yy) + v1.xy);
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r0.yw), 2, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r3.xyz = asuint((-asfloat(r4.xyz)) + asfloat(r3.xyz));
			  r3.xyz = asuint(asfloat(r3.xyz) * float3(0.5, 0.5, 0.5) + asfloat(r4.xyz));
			  r0.y = asuint(asfloat(r0.x) + -0.400000006);
			  r0.y = asuint(saturate(asfloat(r0.y) * 1.35000002));
			  r1.xyz = asuint((-asfloat(r1.xyz)) * float3(0.0625, 0.0625, 0.0625) + asfloat(r3.xyz));
			  r1.xyz = asuint(asfloat(r0.yyy) * asfloat(r1.xyz) + asfloat(r2.xyz));
			  r0.x = asuint((-_TimeParameters.y) * 0.200000003 + asfloat(r0.x));
			  r0.x = asuint(asfloat(r0.x) * _HungerIntensity);
			  r2.xyz = asuint(asfloat(r0.xxx) * float3(-0.108429506, 0.00118490122, -0.0183652267) + float3(0.214041129, 0.0250862334, 0.0344135836));
			  r2.xyz = asuint(asfloat(r0.xxx) * asfloat(r2.xyz) + (-asfloat(r1.xyz)));
			  r0.xyw = asuint(asfloat(r0.xxx) * asfloat(r2.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(asfloat(r0.xyw) * _DropletColor.xyz + (-asfloat(r0.xyw)));
			  r0.xyz = asuint(asfloat(r0.zzz) * asfloat(r1.xyz) + asfloat(r0.xyw));
			  r1.xy = asuint(_TimeParameters.xx * float2(0.0299999993, 0.0299999993) + v1.xy);
			  r2.xyzw = asuint(asfloat(r1.xyxy) * float4(34.5999985, 34.5999985, 17.2999992, 17.2999992));
			  r3.xyzw = asuint(floor(asfloat(r2.xyzw)));
			  r2.xyzw = asuint(frac(asfloat(r2.xyzw)));
			  r4.xyzw = asuint(asfloat(r2.xyzw) * asfloat(r2.xyzw));
			  r2.xyzw = asuint((-asfloat(r2.xyzw)) * float4(2.0, 2.0, 2.0, 2.0) + float4(3.0, 3.0, 3.0, 3.0));
			  r2.xyzw = asuint(asfloat(r2.xyzw) * asfloat(r4.xyzw));
			  r4.xyzw = asuint(asfloat(r3.xyxy) + float4(1.0, 0.0, 0.0, 1.0));
			  r5.xyzw = asuint(asfloat(r3.xyzw) + float4(1.0, 1.0, 1.0, 0.0));
			  r6.xyzw = asuint(int4(asfloat(r3.xyzw)));
			  r1.zw = r6.yw ^ uint2(1103515245u, 1103515245u);
			  r3.xy = r1.zw + r6.xz;
			  r1.zw = r1.zw * r3.xy;
			  r3.xy = r1.zw >> uint2(5u, 5u);
			  r1.zw = r1.zw ^ r3.xy;
			  r1.zw = r1.zw * uint2(668265261u, 668265261u);
			  r1.zw = r1.zw >> uint2(8u, 8u);
			  r1.zw = asuint(float2(r1.zw));
			  r1.xyzw = asuint(asfloat(r1.xyzw) * float4(8.64999962, 8.64999962, 5.96046519e-08, 5.96046519e-08));
			  r4.xyzw = asuint(int4(asfloat(r4.xyzw)));
			  r3.xy = r4.yw ^ uint2(1103515245u, 1103515245u);
			  r4.xy = r3.xy + r4.xz;
			  r3.xy = r3.xy * r4.xy;
			  r4.xy = r3.xy >> uint2(5u, 5u);
			  r3.xy = r3.xy ^ r4.xy;
			  r3.xy = r3.xy * uint2(668265261u, 668265261u);
			  r3.xy = r3.xy >> uint2(8u, 8u);
			  r3.xy = asuint(float2(r3.xy));
			  r0.w = asuint(asfloat(r3.y) * 5.96046519e-08);
			  r4.xyzw = asuint(int4(asfloat(r5.xyzw)));
			  r4.yw = r4.yw ^ uint2(1103515245u, 1103515245u);
			  r4.xz = r4.yw + r4.xz;
			  r4.xy = r4.yw * r4.xz;
			  r4.zw = r4.xy >> uint2(5u, 5u);
			  r4.xy = r4.zw ^ r4.xy;
			  r4.xy = r4.xy * uint2(668265261u, 668265261u);
			  r4.xy = r4.xy >> uint2(8u, 8u);
			  r4.xy = asuint(float2(r4.xy));
			  r3.x = asuint(asfloat(r3.x) * 5.96046519e-08 + (-asfloat(r1.z)));
			  r1.z = asuint(asfloat(r2.x) * asfloat(r3.x) + asfloat(r1.z));
			  r3.x = asuint(asfloat(r4.x) * 5.96046519e-08 + (-asfloat(r0.w)));
			  r0.w = asuint(asfloat(r2.x) * asfloat(r3.x) + asfloat(r0.w));
			  r0.w = asuint((-asfloat(r1.z)) + asfloat(r0.w));
			  r0.w = asuint(asfloat(r2.y) * asfloat(r0.w) + asfloat(r1.z));
			  r3.xyzw = asuint(asfloat(r3.zwzw) + float4(0.0, 1.0, 1.0, 1.0));
			  r3.xyzw = asuint(int4(asfloat(r3.xyzw)));
			  r2.xy = r3.yw ^ uint2(1103515245u, 1103515245u);
			  r3.xy = r2.xy + r3.xz;
			  r2.xy = r2.xy * r3.xy;
			  r3.xy = r2.xy >> uint2(5u, 5u);
			  r2.xy = r2.xy ^ r3.xy;
			  r2.xy = r2.xy * uint2(668265261u, 668265261u);
			  r2.xy = r2.xy >> uint2(8u, 8u);
			  r2.xy = asuint(float2(r2.xy));
			  r1.z = asuint(asfloat(r2.x) * 5.96046519e-08);
			  r2.x = asuint(asfloat(r4.y) * 5.96046519e-08 + (-asfloat(r1.w)));
			  r1.w = asuint(asfloat(r2.z) * asfloat(r2.x) + asfloat(r1.w));
			  r2.x = asuint(asfloat(r2.y) * 5.96046519e-08 + (-asfloat(r1.z)));
			  r1.z = asuint(asfloat(r2.z) * asfloat(r2.x) + asfloat(r1.z));
			  r1.z = asuint((-asfloat(r1.w)) + asfloat(r1.z));
			  r1.z = asuint(asfloat(r2.w) * asfloat(r1.z) + asfloat(r1.w));
			  r1.z = asuint(asfloat(r1.z) * 0.25);
			  r0.w = asuint(asfloat(r0.w) * 0.125 + asfloat(r1.z));
			  r1.zw = asuint(floor(asfloat(r1.xy)));
			  r1.xy = asuint(frac(asfloat(r1.xy)));
			  r2.xy = asuint(asfloat(r1.xy) * asfloat(r1.xy));
			  r1.xy = asuint((-asfloat(r1.xy)) * float2(2.0, 2.0) + float2(3.0, 3.0));
			  r1.xy = asuint(asfloat(r1.xy) * asfloat(r2.xy));
			  r2.xyzw = asuint(asfloat(r1.zwzw) + float4(1.0, 0.0, 0.0, 1.0));
			  r3.xy = asuint(asfloat(r1.zw) + float2(1.0, 1.0));
			  r1.zw = asuint(int2(asfloat(r1.zw)));
			  r1.w = r1.w ^ 1103515245u;
			  r1.z = r1.w + r1.z;
			  r1.z = r1.w * r1.z;
			  r1.w = r1.z >> 5u;
			  r1.z = r1.w ^ r1.z;
			  r1.z = r1.z * 668265261u;
			  r1.z = r1.z >> 8u;
			  r1.z = asuint(float(r1.z));
			  r1.z = asuint(asfloat(r1.z) * 5.96046519e-08);
			  r2.xyzw = asuint(int4(asfloat(r2.xyzw)));
			  r2.yw = r2.yw ^ uint2(1103515245u, 1103515245u);
			  r2.xz = r2.yw + r2.xz;
			  r2.xy = r2.yw * r2.xz;
			  r2.zw = r2.xy >> uint2(5u, 5u);
			  r2.xy = r2.zw ^ r2.xy;
			  r2.xy = r2.xy * uint2(668265261u, 668265261u);
			  r2.xy = r2.xy >> uint2(8u, 8u);
			  r2.xy = asuint(float2(r2.xy));
			  r1.w = asuint(asfloat(r2.y) * 5.96046519e-08);
			  r2.yz = asuint(int2(asfloat(r3.xy)));
			  r2.z = r2.z ^ 1103515245u;
			  r2.y = r2.z + r2.y;
			  r2.y = r2.z * r2.y;
			  r2.z = r2.y >> 5u;
			  r2.y = r2.z ^ r2.y;
			  r2.y = r2.y * 668265261u;
			  r2.y = r2.y >> 8u;
			  r2.y = asuint(float(r2.y));
			  r2.x = asuint(asfloat(r2.x) * 5.96046519e-08 + (-asfloat(r1.z)));
			  r1.z = asuint(asfloat(r1.x) * asfloat(r2.x) + asfloat(r1.z));
			  r2.x = asuint(asfloat(r2.y) * 5.96046519e-08 + (-asfloat(r1.w)));
			  r1.x = asuint(asfloat(r1.x) * asfloat(r2.x) + asfloat(r1.w));
			  r1.x = asuint((-asfloat(r1.z)) + asfloat(r1.x));
			  r1.x = asuint(asfloat(r1.y) * asfloat(r1.x) + asfloat(r1.z));
			  r0.w = asuint(asfloat(r1.x) * 0.5 + asfloat(r0.w));
			  r0.w = asuint(asfloat(r0.w) + -0.5);
			  r1.xy = asuint(v1.xy * float2(2.0, 2.0) + float2(-1.0, -1.0));
			  r1.zw = uint2(0u, 0u);
			  r1.xyzw = asuint(asfloat(r1.xyzw) * float4(_SicknessAmount, _SicknessAmount, _SicknessAmount, _SicknessAmount));
			  r1.xyzw = asuint(asfloat(r0.wwww) * float4(0.800000012, 0.800000012, 0.800000012, 0.800000012) + asfloat(r1.xyzw));
			  r0.w = asuint(dot(asfloat(r1.xyzw), asfloat(r1.xyzw)));
			  r0.w = asuint(sqrt(asfloat(r0.w)));
			  r1.x = asuint(asfloat(r0.w) + -0.5);
			  r1.x = asuint(asfloat(r1.x) * _SicknessAmount);
			  r1.x = asuint(asfloat(r1.x) * 5.0);
			  r1.yzw = asuint(asfloat(r0.www) * float3(0.0429801978, 0.0196905173, 0.0695575327) + (-asfloat(r0.xyz)));
			  r1.yzw = asuint((-asfloat(r0.xyz)) + abs(asfloat(r1.yzw)));
			  o0.xyz = asfloat(r1.xxx) * asfloat(r1.yzw) + asfloat(r0.xyz);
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
			float _BlurIntensity;
			float _DropletAmount;
			float4 _DropletColor;
			float _DropletNoise;
			float _FlipY;
			float2 _GlobalMipBias;
			float _HungerIntensity;
			float _Insanity;
			float4 _ScreenParams;
			float _SicknessAmount;
			float4 _TimeParameters;
			float _WaterAmount;
			float3 _WorldSpaceCameraPos;
			float4x4 unity_MatrixInvVP;
			float4x4 unity_MatrixV;
			float4 unity_OrthoParams;
			Texture2D _BlitTexture; SamplerState sampler_BlitTexture;
			Texture2D _SampleTexture2D_9ff60a9ed66a4839992ec5a55556a386_Texture_1_Texture2D; SamplerState sampler_SampleTexture2D_9ff60a9ed66a4839992ec5a55556a386_Texture_1_Texture2D;
			float4 _BlitTexture_TexelSize;
			#define _TS__BlitTexture _BlitTexture_TexelSize
			float2 InlineUV(float2 u, int wrap, int filt, float4 ts) {
			  if (wrap == 0) u = frac(u); else if (wrap == 1) u = saturate(u); else u = abs(frac(u * 0.5 + 0.5) * 2.0 - 1.0);
			  if (filt == 0 && ts.z > 0) u = (floor(u * ts.zw) + 0.5) * ts.xy;
			  return u;
			}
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
			  uint4 r4 = 0;
			  uint4 r5 = 0;
			  uint4 r6 = 0;
			  r0.xy = asuint(v1.xy * float2(2.0, 2.0) + float2(-1.0, -1.0));
			  r0.x = asuint(dot(asfloat(r0.xy), asfloat(r0.xy)));
			  r0.x = asuint(sqrt(asfloat(r0.x)));
			  r0.y = asuint(saturate(_BlurIntensity * asfloat(r0.x) + -0.100000001));
			  r0.y = asuint(max(asfloat(r0.y), _WaterAmount));
			  r0.z = asuint((-_DropletAmount) * 0.300000012 + 1.0);
			  r1.xyzw = asuint(_SampleTexture2D_9ff60a9ed66a4839992ec5a55556a386_Texture_1_Texture2D.SampleBias(sampler_SampleTexture2D_9ff60a9ed66a4839992ec5a55556a386_Texture_1_Texture2D, v1.xy, _GlobalMipBias.x).xyzw);
			  r1.xy = asuint(asfloat(r1.xx) * float2(0.100000001, 0.100000001) + v1.xy);
			  r2.y = asuint(_ScreenParams.y / _ScreenParams.x);
			  r2.x = 1065353216u;
			  r1.xy = asuint(asfloat(r1.xy) * asfloat(r2.xy) + float2(_DropletNoise, _DropletNoise));
			  r1.xy = asuint(asfloat(r1.xy) * float2(10.0, 10.0));
			  r1.zw = asuint(floor(asfloat(r1.xy)));
			  r1.xy = asuint(frac(asfloat(r1.xy)));
			  r2.xy = uint2(0u, 1090519040u);
			  r0.w = 4294967295u;
			  [loop] while(true) {
			  r2.z = (asint(1u) < asint(r0.w)) ? 0xffffffffu : 0u;
			  if (r2.z != 0u) break;
			  r3.y = asuint(float(asint(r0.w)));
			  r2.zw = r2.xy;
			  r3.z = 4294967295u;
			  [loop] while(true) {
			  r3.w = (asint(1u) < asint(r3.z)) ? 0xffffffffu : 0u;
			  if (r3.w != 0u) break;
			  r3.x = asuint(float(asint(r3.z)));
			  r4.xy = asuint(asfloat(r1.zw) + asfloat(r3.xy));
			  r4.xy = asuint(int2(asfloat(r4.xy)));
			  r3.w = r4.y ^ 1103515245u;
			  r4.x = r3.w + r4.x;
			  r4.x = r3.w * r4.x;
			  r4.y = r4.x >> 5u;
			  r4.x = r4.y ^ r4.x;
			  r4.y = r4.x * 668265261u;
			  r4.z = r4.y << 3u;
			  r4.x = r3.w ^ r4.z;
			  r4.xy = r4.xy >> uint2(8u, 8u);
			  r4.xy = asuint(float2(r4.xy));
			  r4.xy = asuint(asfloat(r4.xy) * float2(5.96046539e-06, 5.96046539e-06));
			  r5.x = asuint(sin(asfloat(r4.x)));
			  r5.y = asuint(cos(asfloat(r4.y)));
			  r3.xw = asuint(asfloat(r5.xy) * float2(0.5, 0.5) + asfloat(r3.xy));
			  r3.xw = asuint((-asfloat(r1.xy)) + asfloat(r3.xw));
			  r3.xw = asuint(asfloat(r3.xw) + float2(0.5, 0.5));
			  r3.x = asuint(dot(asfloat(r3.xw), asfloat(r3.xw)));
			  r3.x = asuint(sqrt(asfloat(r3.x)));
			  r3.w = (asfloat(r3.x) < asfloat(r2.w)) ? 0xffffffffu : 0u;
			  r2.zw = (r3.ww != 0u) ? r3.xx : r2.zw;
			  r3.z = r3.z + 1u;
			  }
			  r2.xy = r2.zw;
			  r0.w = r0.w + 1u;
			  }
			  r0.w = asuint((-asfloat(r2.x)) + 1.0);
			  r0.z = asuint((-asfloat(r0.z)) + asfloat(r0.w));
			  r0.z = asuint(saturate(asfloat(r0.z) * 6.66666651));
			  r0.w = asuint(asfloat(r0.z) * -2.0 + 3.0);
			  r0.z = asuint(asfloat(r0.z) * asfloat(r0.z));
			  r0.z = asuint(asfloat(r0.z) * asfloat(r0.w));
			  r0.z = asuint(asfloat(r0.z) * 0.769999981);
			  r0.y = asuint(max(asfloat(r0.z), asfloat(r0.y)));
			  r1.xyzw = asuint(asfloat(r0.yyyy) * float4(0.0149999997, 0.0, 0.0212136004, 0.0212136004) + v1.xyxy);
			  r2.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r1.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r1.zw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r2.xyz));
			  r2.xyzw = asuint(asfloat(r0.yyyy) * float4(0.0, 0.0149999997, 0.0106068002, 0.0106068002) + v1.xyxy);
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r2.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r3.xyz));
			  r3.xyzw = asuint(asfloat(r0.yyyy) * float4(-0.0212136004, 0.0212136004, -0.0149999997, 0.0) + v1.xyxy);
			  r4.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r4.xyz));
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.zw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r3.xyz));
			  r3.xyzw = asuint(asfloat(r0.yyyy) * float4(-0.0212136004, -0.0212136004, 0.0, -0.0149999997) + v1.xyxy);
			  r4.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r4.xyz));
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.zw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r3.xyz));
			  r2.xy = asuint(asfloat(r0.yy) * float2(0.0212136004, -0.0212136004) + v1.xy);
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r2.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r3.xyz));
			  r3.xyzw = asuint(asfloat(r0.yyyy) * float4(0.00749999983, 0.0, 0.0, 0.00749999983) + v1.xyxy);
			  r4.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r4.xyz));
			  r2.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r2.zw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r2.xyz));
			  r2.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.zw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r2.xyz));
			  r2.xyzw = asuint(asfloat(r0.yyyy) * float4(-0.0106068002, 0.0106068002, -0.0106068002, -0.0106068002) + v1.xyxy);
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r2.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r3.xyz));
			  r3.xyzw = asuint(asfloat(r0.yyyy) * float4(-0.00749999983, 0.00749999983, 0.0, -0.00749999983) + v1.xyxy);
			  r4.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.xy), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r4.xyz));
			  r2.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r2.zw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r2.xyz));
			  r2.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.zw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r2.xyz));
			  r0.yw = asuint(asfloat(r0.yy) * float2(0.0106068002, -0.0106068002) + v1.xy);
			  r2.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r0.yw), 0, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r1.xyz = asuint(asfloat(r1.xyz) + asfloat(r2.xyz));
			  r2.xyz = asuint(asfloat(r1.xyz) * float3(0.0625, 0.0625, 0.0625));
			  r0.y = asuint(_TimeParameters.x * 4.0);
			  r3.x = asuint(sin(asfloat(r0.y)));
			  r0.y = asuint(_TimeParameters.x * 4.0 + 3.14159298);
			  r3.y = asuint(cos(asfloat(r0.y)));
			  r0.y = asuint(_Insanity * 0.0149999997);
			  r3.zw = asuint(asfloat(r3.xy) * asfloat(r0.yy) + v1.xy);
			  r4.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r3.zw), 2, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r0.yw = asuint((-asfloat(r3.xy)) * asfloat(r0.yy) + v1.xy);
			  r3.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r0.yw), 2, 0, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r3.xyz = asuint((-asfloat(r4.xyz)) + asfloat(r3.xyz));
			  r3.xyz = asuint(asfloat(r3.xyz) * float3(0.5, 0.5, 0.5) + asfloat(r4.xyz));
			  r0.y = asuint(asfloat(r0.x) + -0.400000006);
			  r0.y = asuint(saturate(asfloat(r0.y) * 1.35000002));
			  r1.xyz = asuint((-asfloat(r1.xyz)) * float3(0.0625, 0.0625, 0.0625) + asfloat(r3.xyz));
			  r1.xyz = asuint(asfloat(r0.yyy) * asfloat(r1.xyz) + asfloat(r2.xyz));
			  r0.x = asuint((-_TimeParameters.y) * 0.200000003 + asfloat(r0.x));
			  r0.x = asuint(asfloat(r0.x) * _HungerIntensity);
			  r2.xyz = asuint(asfloat(r0.xxx) * float3(-0.108429506, 0.00118490122, -0.0183652267) + float3(0.214041129, 0.0250862334, 0.0344135836));
			  r2.xyz = asuint(asfloat(r0.xxx) * asfloat(r2.xyz) + (-asfloat(r1.xyz)));
			  r0.xyw = asuint(asfloat(r0.xxx) * asfloat(r2.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(asfloat(r0.xyw) * _DropletColor.xyz + (-asfloat(r0.xyw)));
			  r0.xyz = asuint(asfloat(r0.zzz) * asfloat(r1.xyz) + asfloat(r0.xyw));
			  r1.xy = asuint(_TimeParameters.xx * float2(0.0299999993, 0.0299999993) + v1.xy);
			  r2.xyzw = asuint(asfloat(r1.xyxy) * float4(34.5999985, 34.5999985, 17.2999992, 17.2999992));
			  r3.xyzw = asuint(floor(asfloat(r2.xyzw)));
			  r2.xyzw = asuint(frac(asfloat(r2.xyzw)));
			  r4.xyzw = asuint(asfloat(r2.xyzw) * asfloat(r2.xyzw));
			  r2.xyzw = asuint((-asfloat(r2.xyzw)) * float4(2.0, 2.0, 2.0, 2.0) + float4(3.0, 3.0, 3.0, 3.0));
			  r2.xyzw = asuint(asfloat(r2.xyzw) * asfloat(r4.xyzw));
			  r4.xyzw = asuint(asfloat(r3.xyxy) + float4(1.0, 0.0, 0.0, 1.0));
			  r5.xyzw = asuint(asfloat(r3.xyzw) + float4(1.0, 1.0, 1.0, 0.0));
			  r6.xyzw = asuint(int4(asfloat(r3.xyzw)));
			  r1.zw = r6.yw ^ uint2(1103515245u, 1103515245u);
			  r3.xy = r1.zw + r6.xz;
			  r1.zw = r1.zw * r3.xy;
			  r3.xy = r1.zw >> uint2(5u, 5u);
			  r1.zw = r1.zw ^ r3.xy;
			  r1.zw = r1.zw * uint2(668265261u, 668265261u);
			  r1.zw = r1.zw >> uint2(8u, 8u);
			  r1.zw = asuint(float2(r1.zw));
			  r1.xyzw = asuint(asfloat(r1.xyzw) * float4(8.64999962, 8.64999962, 5.96046519e-08, 5.96046519e-08));
			  r4.xyzw = asuint(int4(asfloat(r4.xyzw)));
			  r3.xy = r4.yw ^ uint2(1103515245u, 1103515245u);
			  r4.xy = r3.xy + r4.xz;
			  r3.xy = r3.xy * r4.xy;
			  r4.xy = r3.xy >> uint2(5u, 5u);
			  r3.xy = r3.xy ^ r4.xy;
			  r3.xy = r3.xy * uint2(668265261u, 668265261u);
			  r3.xy = r3.xy >> uint2(8u, 8u);
			  r3.xy = asuint(float2(r3.xy));
			  r0.w = asuint(asfloat(r3.y) * 5.96046519e-08);
			  r4.xyzw = asuint(int4(asfloat(r5.xyzw)));
			  r4.yw = r4.yw ^ uint2(1103515245u, 1103515245u);
			  r4.xz = r4.yw + r4.xz;
			  r4.xy = r4.yw * r4.xz;
			  r4.zw = r4.xy >> uint2(5u, 5u);
			  r4.xy = r4.zw ^ r4.xy;
			  r4.xy = r4.xy * uint2(668265261u, 668265261u);
			  r4.xy = r4.xy >> uint2(8u, 8u);
			  r4.xy = asuint(float2(r4.xy));
			  r3.x = asuint(asfloat(r3.x) * 5.96046519e-08 + (-asfloat(r1.z)));
			  r1.z = asuint(asfloat(r2.x) * asfloat(r3.x) + asfloat(r1.z));
			  r3.x = asuint(asfloat(r4.x) * 5.96046519e-08 + (-asfloat(r0.w)));
			  r0.w = asuint(asfloat(r2.x) * asfloat(r3.x) + asfloat(r0.w));
			  r0.w = asuint((-asfloat(r1.z)) + asfloat(r0.w));
			  r0.w = asuint(asfloat(r2.y) * asfloat(r0.w) + asfloat(r1.z));
			  r3.xyzw = asuint(asfloat(r3.zwzw) + float4(0.0, 1.0, 1.0, 1.0));
			  r3.xyzw = asuint(int4(asfloat(r3.xyzw)));
			  r2.xy = r3.yw ^ uint2(1103515245u, 1103515245u);
			  r3.xy = r2.xy + r3.xz;
			  r2.xy = r2.xy * r3.xy;
			  r3.xy = r2.xy >> uint2(5u, 5u);
			  r2.xy = r2.xy ^ r3.xy;
			  r2.xy = r2.xy * uint2(668265261u, 668265261u);
			  r2.xy = r2.xy >> uint2(8u, 8u);
			  r2.xy = asuint(float2(r2.xy));
			  r1.z = asuint(asfloat(r2.x) * 5.96046519e-08);
			  r2.x = asuint(asfloat(r4.y) * 5.96046519e-08 + (-asfloat(r1.w)));
			  r1.w = asuint(asfloat(r2.z) * asfloat(r2.x) + asfloat(r1.w));
			  r2.x = asuint(asfloat(r2.y) * 5.96046519e-08 + (-asfloat(r1.z)));
			  r1.z = asuint(asfloat(r2.z) * asfloat(r2.x) + asfloat(r1.z));
			  r1.z = asuint((-asfloat(r1.w)) + asfloat(r1.z));
			  r1.z = asuint(asfloat(r2.w) * asfloat(r1.z) + asfloat(r1.w));
			  r1.z = asuint(asfloat(r1.z) * 0.25);
			  r0.w = asuint(asfloat(r0.w) * 0.125 + asfloat(r1.z));
			  r1.zw = asuint(floor(asfloat(r1.xy)));
			  r1.xy = asuint(frac(asfloat(r1.xy)));
			  r2.xy = asuint(asfloat(r1.xy) * asfloat(r1.xy));
			  r1.xy = asuint((-asfloat(r1.xy)) * float2(2.0, 2.0) + float2(3.0, 3.0));
			  r1.xy = asuint(asfloat(r1.xy) * asfloat(r2.xy));
			  r2.xyzw = asuint(asfloat(r1.zwzw) + float4(1.0, 0.0, 0.0, 1.0));
			  r3.xy = asuint(asfloat(r1.zw) + float2(1.0, 1.0));
			  r1.zw = asuint(int2(asfloat(r1.zw)));
			  r1.w = r1.w ^ 1103515245u;
			  r1.z = r1.w + r1.z;
			  r1.z = r1.w * r1.z;
			  r1.w = r1.z >> 5u;
			  r1.z = r1.w ^ r1.z;
			  r1.z = r1.z * 668265261u;
			  r1.z = r1.z >> 8u;
			  r1.z = asuint(float(r1.z));
			  r1.z = asuint(asfloat(r1.z) * 5.96046519e-08);
			  r2.xyzw = asuint(int4(asfloat(r2.xyzw)));
			  r2.yw = r2.yw ^ uint2(1103515245u, 1103515245u);
			  r2.xz = r2.yw + r2.xz;
			  r2.xy = r2.yw * r2.xz;
			  r2.zw = r2.xy >> uint2(5u, 5u);
			  r2.xy = r2.zw ^ r2.xy;
			  r2.xy = r2.xy * uint2(668265261u, 668265261u);
			  r2.xy = r2.xy >> uint2(8u, 8u);
			  r2.xy = asuint(float2(r2.xy));
			  r1.w = asuint(asfloat(r2.y) * 5.96046519e-08);
			  r2.yz = asuint(int2(asfloat(r3.xy)));
			  r2.z = r2.z ^ 1103515245u;
			  r2.y = r2.z + r2.y;
			  r2.y = r2.z * r2.y;
			  r2.z = r2.y >> 5u;
			  r2.y = r2.z ^ r2.y;
			  r2.y = r2.y * 668265261u;
			  r2.y = r2.y >> 8u;
			  r2.y = asuint(float(r2.y));
			  r2.x = asuint(asfloat(r2.x) * 5.96046519e-08 + (-asfloat(r1.z)));
			  r1.z = asuint(asfloat(r1.x) * asfloat(r2.x) + asfloat(r1.z));
			  r2.x = asuint(asfloat(r2.y) * 5.96046519e-08 + (-asfloat(r1.w)));
			  r1.x = asuint(asfloat(r1.x) * asfloat(r2.x) + asfloat(r1.w));
			  r1.x = asuint((-asfloat(r1.z)) + asfloat(r1.x));
			  r1.x = asuint(asfloat(r1.y) * asfloat(r1.x) + asfloat(r1.z));
			  r0.w = asuint(asfloat(r1.x) * 0.5 + asfloat(r0.w));
			  r0.w = asuint(asfloat(r0.w) + -0.5);
			  r1.xy = asuint(v1.xy * float2(2.0, 2.0) + float2(-1.0, -1.0));
			  r1.zw = uint2(0u, 0u);
			  r1.xyzw = asuint(asfloat(r1.xyzw) * float4(_SicknessAmount, _SicknessAmount, _SicknessAmount, _SicknessAmount));
			  r1.xyzw = asuint(asfloat(r0.wwww) * float4(0.800000012, 0.800000012, 0.800000012, 0.800000012) + asfloat(r1.xyzw));
			  r0.w = asuint(dot(asfloat(r1.xyzw), asfloat(r1.xyzw)));
			  r0.w = asuint(sqrt(asfloat(r0.w)));
			  r1.x = asuint(asfloat(r0.w) + -0.5);
			  r1.x = asuint(asfloat(r1.x) * _SicknessAmount);
			  r1.x = asuint(asfloat(r1.x) * 5.0);
			  r1.yzw = asuint(asfloat(r0.www) * float3(0.0429801978, 0.0196905173, 0.0695575327) + (-asfloat(r0.xyz)));
			  r1.yzw = asuint((-asfloat(r0.xyz)) + abs(asfloat(r1.yzw)));
			  o0.xyz = asfloat(r1.xxx) * asfloat(r1.yzw) + asfloat(r0.xyz);
			  o0.w = 1.0;
			  return o0;
			}
			ENDHLSL
		}
	}
	Fallback "Hidden/Shader Graph/FallbackError"
}