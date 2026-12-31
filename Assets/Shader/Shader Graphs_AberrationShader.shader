Shader "Shader Graphs/AberrationShader" {
	Properties {
		[NoScaleOffset] _BlitTexture ("_BlitTexture", 2D) = "white" {}
		_Intensity ("Intensity", Float) = 0
		_Distort ("Distort", Float) = 0
		_FlipScreen ("FlipScreen", Float) = 0
		[NoScaleOffset] _SampleTexture2D_c1edee9629f647b689c61d0d9fbc9b3c_Texture_1_Texture2D ("Texture2D", 2D) = "white" {}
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
			float _Distort;
			float _FlipScreen;
			float _FlipY;
			float2 _GlobalMipBias;
			float _Intensity;
			float3 _WorldSpaceCameraPos;
			float4x4 unity_MatrixInvVP;
			float4x4 unity_MatrixV;
			float4 unity_OrthoParams;
			Texture2D _BlitTexture; SamplerState sampler_BlitTexture;
			Texture2D _SampleTexture2D_c1edee9629f647b689c61d0d9fbc9b3c_Texture_1_Texture2D; SamplerState sampler_SampleTexture2D_c1edee9629f647b689c61d0d9fbc9b3c_Texture_1_Texture2D;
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
			  r0.xyzw = asuint(v1.xyxy * float4(2.0, 2.0, 2.0, 2.0) + float4(-1.0, -1.0, -1.0, -1.0));
			  r1.xy = asuint(asfloat(r0.zw) * float2(0.0, 0.100000001));
			  r2.xyzw = asuint(_SampleTexture2D_c1edee9629f647b689c61d0d9fbc9b3c_Texture_1_Texture2D.SampleBias(sampler_SampleTexture2D_c1edee9629f647b689c61d0d9fbc9b3c_Texture_1_Texture2D, v1.xy, _GlobalMipBias.x).xyzw);
			  r2.xyzw = asuint(asfloat(r2.xxxx) * float4(_Distort, _Distort, _Intensity, _Intensity));
			  r0.xyzw = asuint(asfloat(r0.xyzw) * asfloat(r2.xyzw));
			  r1.xy = asuint(asfloat(r1.xy) * asfloat(r2.ww) + asfloat(r0.xy));
			  r0.xyzw = asuint(asfloat(r0.zwzw) * float4(-0.075000003, -0.075000003, 0.075000003, -0.075000003) + asfloat(r0.xyxy));
			  r0.xyzw = asuint(asfloat(r0.xyzw) + v1.xyxy);
			  r1.xy = asuint(asfloat(r1.xy) + v1.xy);
			  r2.x = asuint(_FlipScreen * -2.0 + 1.0);
			  r2.yw = uint2(1065353216u, 0u);
			  r2.z = asuint(_FlipScreen);
			  r1.xy = asuint(asfloat(r1.xy) * asfloat(r2.xy) + asfloat(r2.zw));
			  r0.xyzw = asuint(asfloat(r0.xyzw) * asfloat(r2.xyxy) + asfloat(r2.zwzw));
			  r1.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r1.xy), 2, 1, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  o0.x = asfloat(r1.x);
			  o0.w = 1.0;
			  r1.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r0.xy), 2, 1, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r0.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r0.zw), 2, 1, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  o0.z = asfloat(r0.z);
			  o0.y = asfloat(r1.y);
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
			float _Distort;
			float _FlipScreen;
			float _FlipY;
			float2 _GlobalMipBias;
			float _Intensity;
			float3 _WorldSpaceCameraPos;
			float4x4 unity_MatrixInvVP;
			float4x4 unity_MatrixV;
			float4 unity_OrthoParams;
			Texture2D _BlitTexture; SamplerState sampler_BlitTexture;
			Texture2D _SampleTexture2D_c1edee9629f647b689c61d0d9fbc9b3c_Texture_1_Texture2D; SamplerState sampler_SampleTexture2D_c1edee9629f647b689c61d0d9fbc9b3c_Texture_1_Texture2D;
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
			  r0.xyzw = asuint(v1.xyxy * float4(2.0, 2.0, 2.0, 2.0) + float4(-1.0, -1.0, -1.0, -1.0));
			  r1.xy = asuint(asfloat(r0.zw) * float2(0.0, 0.100000001));
			  r2.xyzw = asuint(_SampleTexture2D_c1edee9629f647b689c61d0d9fbc9b3c_Texture_1_Texture2D.SampleBias(sampler_SampleTexture2D_c1edee9629f647b689c61d0d9fbc9b3c_Texture_1_Texture2D, v1.xy, _GlobalMipBias.x).xyzw);
			  r2.xyzw = asuint(asfloat(r2.xxxx) * float4(_Distort, _Distort, _Intensity, _Intensity));
			  r0.xyzw = asuint(asfloat(r0.xyzw) * asfloat(r2.xyzw));
			  r1.xy = asuint(asfloat(r1.xy) * asfloat(r2.ww) + asfloat(r0.xy));
			  r0.xyzw = asuint(asfloat(r0.zwzw) * float4(-0.075000003, -0.075000003, 0.075000003, -0.075000003) + asfloat(r0.xyxy));
			  r0.xyzw = asuint(asfloat(r0.xyzw) + v1.xyxy);
			  r1.xy = asuint(asfloat(r1.xy) + v1.xy);
			  r2.x = asuint(_FlipScreen * -2.0 + 1.0);
			  r2.yw = uint2(1065353216u, 0u);
			  r2.z = asuint(_FlipScreen);
			  r1.xy = asuint(asfloat(r1.xy) * asfloat(r2.xy) + asfloat(r2.zw));
			  r0.xyzw = asuint(asfloat(r0.xyzw) * asfloat(r2.xyxy) + asfloat(r2.zwzw));
			  r1.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r1.xy), 2, 1, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  o0.x = asfloat(r1.x);
			  o0.w = 1.0;
			  r1.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r0.xy), 2, 1, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  r0.xyzw = asuint(_BlitTexture.SampleBias(sampler_BlitTexture, InlineUV(asfloat(r0.zw), 2, 1, _TS__BlitTexture), _GlobalMipBias.x).xyzw);
			  o0.z = asfloat(r0.z);
			  o0.y = asfloat(r1.y);
			  return o0;
			}
			ENDHLSL
		}
	}
	Fallback "Hidden/Shader Graph/FallbackError"
}