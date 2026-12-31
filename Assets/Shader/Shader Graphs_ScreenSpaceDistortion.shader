Shader "Shader Graphs/ScreenSpaceDistortion" {
	Properties {
		[NoScaleOffset] _MainTex ("_MainTex", 2D) = "white" {}
		[NoScaleOffset] _NormalMap ("_NormalMap", 2D) = "white" {}
		_DistortStrength ("DistortStrength", Float) = 0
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
			float _DistortStrength;
			float2 _GlobalMipBias;
			float4 _ProjectionParams;
			float4 _RendererColor;
			float4 _ScaledScreenParams;
			float4 _ScreenParams;
			float4x4 unity_MatrixVP;
			float4x4 unity_ObjectToWorld;
			Texture2D _CameraSortingLayerTexture; SamplerState sampler_CameraSortingLayerTexture;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _NormalMap; SamplerState sampler_NormalMap;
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
			  r0.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.x = (_ProjectionParams.x < 0.0) ? 0xffffffffu : 0u;
			  r1.y = asuint((-v0.y) + _ScaledScreenParams.y);
			  r1.y = (r1.x != 0u) ? r1.y : asuint(v0.y);
			  r1.x = asuint(v0.x);
			  r1.xy = asuint(asfloat(r1.xy) / _ScaledScreenParams.xy);
			  r1.w = asuint(_ScreenParams.y / _ScreenParams.x);
			  r2.xyzw = asuint(_NormalMap.SampleBias(sampler_NormalMap, v1.xy, _GlobalMipBias.x).xzyw);
			  r2.y = asuint(asfloat(r2.x) * asfloat(r2.w));
			  r2.yz = asuint(asfloat(r2.yz) * float2(2.0, 2.0) + float2(-1.0, -1.0));
			  r2.x = asuint(asfloat(r1.w) * asfloat(r2.y));
			  r2.xy = asuint(asfloat(r2.ww) * asfloat(r2.xz));
			  r1.z = asuint((-asfloat(r1.y)) + 1.0);
			  r1.xy = asuint(asfloat(r2.xy) * float2(_DistortStrength, _DistortStrength) + asfloat(r1.xz));
			  r1.xyzw = asuint(_CameraSortingLayerTexture.SampleBias(sampler_CameraSortingLayerTexture, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r0.xyz = r1.xyz;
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
			float _DistortStrength;
			float2 _GlobalMipBias;
			float4 _ProjectionParams;
			float4 _RendererColor;
			float4 _ScaledScreenParams;
			float4 _ScreenParams;
			float4x4 unity_MatrixVP;
			float4x4 unity_ObjectToWorld;
			Texture2D _CameraSortingLayerTexture; SamplerState sampler_CameraSortingLayerTexture;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _NormalMap; SamplerState sampler_NormalMap;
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
			  r0.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.x = (_ProjectionParams.x < 0.0) ? 0xffffffffu : 0u;
			  r1.y = asuint((-v0.y) + _ScaledScreenParams.y);
			  r1.y = (r1.x != 0u) ? r1.y : asuint(v0.y);
			  r1.x = asuint(v0.x);
			  r1.xy = asuint(asfloat(r1.xy) / _ScaledScreenParams.xy);
			  r1.w = asuint(_ScreenParams.y / _ScreenParams.x);
			  r2.xyzw = asuint(_NormalMap.SampleBias(sampler_NormalMap, v1.xy, _GlobalMipBias.x).xzyw);
			  r2.y = asuint(asfloat(r2.x) * asfloat(r2.w));
			  r2.yz = asuint(asfloat(r2.yz) * float2(2.0, 2.0) + float2(-1.0, -1.0));
			  r2.x = asuint(asfloat(r1.w) * asfloat(r2.y));
			  r2.xy = asuint(asfloat(r2.ww) * asfloat(r2.xz));
			  r1.z = asuint((-asfloat(r1.y)) + 1.0);
			  r1.xy = asuint(asfloat(r2.xy) * float2(_DistortStrength, _DistortStrength) + asfloat(r1.xz));
			  r1.xyzw = asuint(_CameraSortingLayerTexture.SampleBias(sampler_CameraSortingLayerTexture, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r0.xyz = r1.xyz;
			  o0.xyzw = asfloat(r0.xyzw) * v2.xyzw;
			  return o0;
			}
			ENDHLSL
		}
	}
	Fallback "Hidden/Shader Graph/FallbackError"
}