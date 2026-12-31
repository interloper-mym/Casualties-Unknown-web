Shader "Shader Graphs/HumanShader" {
	Properties {
		[NoScaleOffset] _MainTex ("_MainTex", 2D) = "white" {}
		[HideInInspector] [NoScaleOffset] unity_Lightmaps ("unity_Lightmaps", 2DArray) = "" {}
		[HideInInspector] [NoScaleOffset] unity_LightmapsInd ("unity_LightmapsInd", 2DArray) = "" {}
		[HideInInspector] [NoScaleOffset] unity_ShadowMasks ("unity_ShadowMasks", 2DArray) = "" {}
	}
	SubShader {
		Tags { "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalSpriteLitSubTarget" "UniversalMaterialType" = "Lit" }
		Pass {
			Name "Sprite Lit"
			Tags { "LIGHTMODE" = "Universal2D" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalSpriteLitSubTarget" "UniversalMaterialType" = "Lit" }
			Blend SrcAlpha OneMinusSrcAlpha, One OneMinusSrcAlpha
			ZWrite Off
			Cull Off
			HLSLPROGRAM
			#pragma target 3.5
			#pragma vertex vert
			#pragma fragment frag
			#pragma multi_compile_fragment _ USE_SHAPE_LIGHT_TYPE_0
			#pragma multi_compile_fragment _ USE_SHAPE_LIGHT_TYPE_1
			#pragma multi_compile_fragment _ USE_SHAPE_LIGHT_TYPE_2
			#pragma multi_compile_fragment _ USE_SHAPE_LIGHT_TYPE_3
			float2 _GlobalMipBias;
			float _HDREmulationScale;
			float4 _ProjectionParams;
			float4 _RendererColor;
			float2 _ShapeLightBlendFactors0;
			float2 _ShapeLightBlendFactors1;
			float2 _ShapeLightBlendFactors2;
			float2 _ShapeLightBlendFactors3;
			float4 _ShapeLightInvertedFilter0;
			float4 _ShapeLightInvertedFilter1;
			float4 _ShapeLightInvertedFilter2;
			float4 _ShapeLightInvertedFilter3;
			float4 _ShapeLightMaskFilter0;
			float4 _ShapeLightMaskFilter1;
			float4 _ShapeLightMaskFilter2;
			float4 _ShapeLightMaskFilter3;
			float4 _TimeParameters;
			float _UseSceneLighting;
			float4x4 unity_MatrixVP;
			float4x4 unity_ObjectToWorld;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _ShapeLightTexture0; SamplerState sampler_ShapeLightTexture0;
			Texture2D _ShapeLightTexture1; SamplerState sampler_ShapeLightTexture1;
			Texture2D _ShapeLightTexture2; SamplerState sampler_ShapeLightTexture2;
			Texture2D _ShapeLightTexture3; SamplerState sampler_ShapeLightTexture3;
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
			  float4 i4 : TEXCOORD3;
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
			  float4 o4 = 0;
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
			  o4.xyz = asfloat(r0.xyz);
			  r0.xyzw = asuint(asfloat(r1.xyzw) + unity_MatrixVP._m03_m13_m23_m33);
			  o0.xyzw = asfloat(r0.xyzw);
			  o1.xyzw = v3.xyzw;
			  o2.xyzw = v4.xyzw * _RendererColor.xyzw;
			  r0.y = asuint(asfloat(r0.y) * _ProjectionParams.x);
			  r1.xzw = asuint(asfloat(r0.xwy) * float3(0.5, 0.5, 0.5));
			  o3.zw = asfloat(r0.zw);
			  o3.xy = asfloat(r1.zz) + asfloat(r1.xw);
			  V o; o.pos = o0;
			 o.i1 = o1;
			 o.i2 = o2;
			 o.i3 = o3;
			 o.i4 = o4;
			  return o;
			}
			#if defined(USE_SHAPE_LIGHT_TYPE_0) && defined(USE_SHAPE_LIGHT_TYPE_1) && defined(USE_SHAPE_LIGHT_TYPE_2) && defined(USE_SHAPE_LIGHT_TYPE_3)
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  uint4 r4 = 0;
			  uint4 r5 = 0;
			  uint4 r6 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.xy = asuint(v3.xy / v3.ww);
			  r2.xyzw = asuint(_ShapeLightTexture0.SampleBias(sampler_ShapeLightTexture0, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter0.xyzw, _ShapeLightMaskFilter0.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter0.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter0.xyzw));
			  r3.xyz = asuint(asfloat(r1.www) * asfloat(r2.xyz));
			  r2.xyz = (r1.zzz != 0u) ? r3.xyz : r2.xyz;
			  r3.xyzw = asuint(_ShapeLightTexture1.SampleBias(sampler_ShapeLightTexture1, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter1.xyzw, _ShapeLightMaskFilter1.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r4.xyzw = asuint((-_ShapeLightInvertedFilter1.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r4.xyzw), _ShapeLightMaskFilter1.xyzw));
			  r4.xyz = asuint(asfloat(r1.www) * asfloat(r3.xyz));
			  r3.xyz = (r1.zzz != 0u) ? r4.xyz : r3.xyz;
			  r4.xyz = asuint(asfloat(r3.xyz) * _ShapeLightBlendFactors1.xxx);
			  r3.xyz = asuint(asfloat(r3.xyz) * _ShapeLightBlendFactors1.yyy);
			  r5.xyzw = asuint(_ShapeLightTexture2.SampleBias(sampler_ShapeLightTexture2, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter2.xyzw, _ShapeLightMaskFilter2.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r6.xyzw = asuint((-_ShapeLightInvertedFilter2.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r6.xyzw), _ShapeLightMaskFilter2.xyzw));
			  r6.xyz = asuint(asfloat(r1.www) * asfloat(r5.xyz));
			  r5.xyz = (r1.zzz != 0u) ? r6.xyz : r5.xyz;
			  r1.xyzw = asuint(_ShapeLightTexture3.SampleBias(sampler_ShapeLightTexture3, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.w = asuint(dot(_ShapeLightMaskFilter3.xyzw, _ShapeLightMaskFilter3.xyzw));
			  r1.w = (asfloat(r1.w) != 0.0) ? 0xffffffffu : 0u;
			  r6.xyzw = asuint((-_ShapeLightInvertedFilter3.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r2.w = asuint(dot(asfloat(r6.xyzw), _ShapeLightMaskFilter3.xyzw));
			  r6.xyz = asuint(asfloat(r1.xyz) * asfloat(r2.www));
			  r1.xyz = (r1.www != 0u) ? r6.xyz : r1.xyz;
			  r4.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors0.xxx + asfloat(r4.xyz));
			  r4.xyz = asuint(asfloat(r5.xyz) * _ShapeLightBlendFactors2.xxx + asfloat(r4.xyz));
			  r4.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.xxx + asfloat(r4.xyz));
			  r2.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors0.yyy + asfloat(r3.xyz));
			  r2.xyz = asuint(asfloat(r5.xyz) * _ShapeLightBlendFactors2.yyy + asfloat(r2.xyz));
			  r1.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.yyy + asfloat(r2.xyz));
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r4.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(float3(_HDREmulationScale, _HDREmulationScale, _HDREmulationScale) * asfloat(r1.xyz) + (-asfloat(r0.xyz)));
			  r1.w = 0u;
			  r0.xyzw = asuint(float4(_UseSceneLighting, _UseSceneLighting, _UseSceneLighting, _UseSceneLighting) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#elif defined(USE_SHAPE_LIGHT_TYPE_1) && defined(USE_SHAPE_LIGHT_TYPE_2) && defined(USE_SHAPE_LIGHT_TYPE_3)
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  uint4 r4 = 0;
			  uint4 r5 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.xy = asuint(v3.xy / v3.ww);
			  r2.xyzw = asuint(_ShapeLightTexture1.SampleBias(sampler_ShapeLightTexture1, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter1.xyzw, _ShapeLightMaskFilter1.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter1.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter1.xyzw));
			  r3.xyz = asuint(asfloat(r1.www) * asfloat(r2.xyz));
			  r2.xyz = (r1.zzz != 0u) ? r3.xyz : r2.xyz;
			  r3.xyzw = asuint(_ShapeLightTexture2.SampleBias(sampler_ShapeLightTexture2, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter2.xyzw, _ShapeLightMaskFilter2.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r4.xyzw = asuint((-_ShapeLightInvertedFilter2.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r4.xyzw), _ShapeLightMaskFilter2.xyzw));
			  r4.xyz = asuint(asfloat(r1.www) * asfloat(r3.xyz));
			  r3.xyz = (r1.zzz != 0u) ? r4.xyz : r3.xyz;
			  r4.xyz = asuint(asfloat(r3.xyz) * _ShapeLightBlendFactors2.xxx);
			  r3.xyz = asuint(asfloat(r3.xyz) * _ShapeLightBlendFactors2.yyy);
			  r1.xyzw = asuint(_ShapeLightTexture3.SampleBias(sampler_ShapeLightTexture3, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.w = asuint(dot(_ShapeLightMaskFilter3.xyzw, _ShapeLightMaskFilter3.xyzw));
			  r1.w = (asfloat(r1.w) != 0.0) ? 0xffffffffu : 0u;
			  r5.xyzw = asuint((-_ShapeLightInvertedFilter3.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r2.w = asuint(dot(asfloat(r5.xyzw), _ShapeLightMaskFilter3.xyzw));
			  r5.xyz = asuint(asfloat(r1.xyz) * asfloat(r2.www));
			  r1.xyz = (r1.www != 0u) ? r5.xyz : r1.xyz;
			  r4.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors1.xxx + asfloat(r4.xyz));
			  r4.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.xxx + asfloat(r4.xyz));
			  r2.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors1.yyy + asfloat(r3.xyz));
			  r1.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.yyy + asfloat(r2.xyz));
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r4.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(float3(_HDREmulationScale, _HDREmulationScale, _HDREmulationScale) * asfloat(r1.xyz) + (-asfloat(r0.xyz)));
			  r1.w = 0u;
			  r0.xyzw = asuint(float4(_UseSceneLighting, _UseSceneLighting, _UseSceneLighting, _UseSceneLighting) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#elif defined(USE_SHAPE_LIGHT_TYPE_0) && defined(USE_SHAPE_LIGHT_TYPE_2) && defined(USE_SHAPE_LIGHT_TYPE_3)
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  uint4 r4 = 0;
			  uint4 r5 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.xy = asuint(v3.xy / v3.ww);
			  r2.xyzw = asuint(_ShapeLightTexture0.SampleBias(sampler_ShapeLightTexture0, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter0.xyzw, _ShapeLightMaskFilter0.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter0.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter0.xyzw));
			  r3.xyz = asuint(asfloat(r1.www) * asfloat(r2.xyz));
			  r2.xyz = (r1.zzz != 0u) ? r3.xyz : r2.xyz;
			  r3.xyzw = asuint(_ShapeLightTexture2.SampleBias(sampler_ShapeLightTexture2, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter2.xyzw, _ShapeLightMaskFilter2.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r4.xyzw = asuint((-_ShapeLightInvertedFilter2.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r4.xyzw), _ShapeLightMaskFilter2.xyzw));
			  r4.xyz = asuint(asfloat(r1.www) * asfloat(r3.xyz));
			  r3.xyz = (r1.zzz != 0u) ? r4.xyz : r3.xyz;
			  r4.xyz = asuint(asfloat(r3.xyz) * _ShapeLightBlendFactors2.xxx);
			  r3.xyz = asuint(asfloat(r3.xyz) * _ShapeLightBlendFactors2.yyy);
			  r1.xyzw = asuint(_ShapeLightTexture3.SampleBias(sampler_ShapeLightTexture3, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.w = asuint(dot(_ShapeLightMaskFilter3.xyzw, _ShapeLightMaskFilter3.xyzw));
			  r1.w = (asfloat(r1.w) != 0.0) ? 0xffffffffu : 0u;
			  r5.xyzw = asuint((-_ShapeLightInvertedFilter3.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r2.w = asuint(dot(asfloat(r5.xyzw), _ShapeLightMaskFilter3.xyzw));
			  r5.xyz = asuint(asfloat(r1.xyz) * asfloat(r2.www));
			  r1.xyz = (r1.www != 0u) ? r5.xyz : r1.xyz;
			  r4.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors0.xxx + asfloat(r4.xyz));
			  r4.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.xxx + asfloat(r4.xyz));
			  r2.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors0.yyy + asfloat(r3.xyz));
			  r1.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.yyy + asfloat(r2.xyz));
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r4.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(float3(_HDREmulationScale, _HDREmulationScale, _HDREmulationScale) * asfloat(r1.xyz) + (-asfloat(r0.xyz)));
			  r1.w = 0u;
			  r0.xyzw = asuint(float4(_UseSceneLighting, _UseSceneLighting, _UseSceneLighting, _UseSceneLighting) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#elif defined(USE_SHAPE_LIGHT_TYPE_0) && defined(USE_SHAPE_LIGHT_TYPE_1) && defined(USE_SHAPE_LIGHT_TYPE_3)
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  uint4 r4 = 0;
			  uint4 r5 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.xy = asuint(v3.xy / v3.ww);
			  r2.xyzw = asuint(_ShapeLightTexture0.SampleBias(sampler_ShapeLightTexture0, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter0.xyzw, _ShapeLightMaskFilter0.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter0.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter0.xyzw));
			  r3.xyz = asuint(asfloat(r1.www) * asfloat(r2.xyz));
			  r2.xyz = (r1.zzz != 0u) ? r3.xyz : r2.xyz;
			  r3.xyzw = asuint(_ShapeLightTexture1.SampleBias(sampler_ShapeLightTexture1, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter1.xyzw, _ShapeLightMaskFilter1.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r4.xyzw = asuint((-_ShapeLightInvertedFilter1.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r4.xyzw), _ShapeLightMaskFilter1.xyzw));
			  r4.xyz = asuint(asfloat(r1.www) * asfloat(r3.xyz));
			  r3.xyz = (r1.zzz != 0u) ? r4.xyz : r3.xyz;
			  r4.xyz = asuint(asfloat(r3.xyz) * _ShapeLightBlendFactors1.xxx);
			  r3.xyz = asuint(asfloat(r3.xyz) * _ShapeLightBlendFactors1.yyy);
			  r1.xyzw = asuint(_ShapeLightTexture3.SampleBias(sampler_ShapeLightTexture3, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.w = asuint(dot(_ShapeLightMaskFilter3.xyzw, _ShapeLightMaskFilter3.xyzw));
			  r1.w = (asfloat(r1.w) != 0.0) ? 0xffffffffu : 0u;
			  r5.xyzw = asuint((-_ShapeLightInvertedFilter3.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r2.w = asuint(dot(asfloat(r5.xyzw), _ShapeLightMaskFilter3.xyzw));
			  r5.xyz = asuint(asfloat(r1.xyz) * asfloat(r2.www));
			  r1.xyz = (r1.www != 0u) ? r5.xyz : r1.xyz;
			  r4.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors0.xxx + asfloat(r4.xyz));
			  r4.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.xxx + asfloat(r4.xyz));
			  r2.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors0.yyy + asfloat(r3.xyz));
			  r1.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.yyy + asfloat(r2.xyz));
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r4.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(float3(_HDREmulationScale, _HDREmulationScale, _HDREmulationScale) * asfloat(r1.xyz) + (-asfloat(r0.xyz)));
			  r1.w = 0u;
			  r0.xyzw = asuint(float4(_UseSceneLighting, _UseSceneLighting, _UseSceneLighting, _UseSceneLighting) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#elif defined(USE_SHAPE_LIGHT_TYPE_0) && defined(USE_SHAPE_LIGHT_TYPE_1) && defined(USE_SHAPE_LIGHT_TYPE_2)
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  uint4 r4 = 0;
			  uint4 r5 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.xy = asuint(v3.xy / v3.ww);
			  r2.xyzw = asuint(_ShapeLightTexture0.SampleBias(sampler_ShapeLightTexture0, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter0.xyzw, _ShapeLightMaskFilter0.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter0.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter0.xyzw));
			  r3.xyz = asuint(asfloat(r1.www) * asfloat(r2.xyz));
			  r2.xyz = (r1.zzz != 0u) ? r3.xyz : r2.xyz;
			  r3.xyzw = asuint(_ShapeLightTexture1.SampleBias(sampler_ShapeLightTexture1, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter1.xyzw, _ShapeLightMaskFilter1.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r4.xyzw = asuint((-_ShapeLightInvertedFilter1.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r4.xyzw), _ShapeLightMaskFilter1.xyzw));
			  r4.xyz = asuint(asfloat(r1.www) * asfloat(r3.xyz));
			  r3.xyz = (r1.zzz != 0u) ? r4.xyz : r3.xyz;
			  r4.xyz = asuint(asfloat(r3.xyz) * _ShapeLightBlendFactors1.xxx);
			  r3.xyz = asuint(asfloat(r3.xyz) * _ShapeLightBlendFactors1.yyy);
			  r1.xyzw = asuint(_ShapeLightTexture2.SampleBias(sampler_ShapeLightTexture2, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.w = asuint(dot(_ShapeLightMaskFilter2.xyzw, _ShapeLightMaskFilter2.xyzw));
			  r1.w = (asfloat(r1.w) != 0.0) ? 0xffffffffu : 0u;
			  r5.xyzw = asuint((-_ShapeLightInvertedFilter2.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r2.w = asuint(dot(asfloat(r5.xyzw), _ShapeLightMaskFilter2.xyzw));
			  r5.xyz = asuint(asfloat(r1.xyz) * asfloat(r2.www));
			  r1.xyz = (r1.www != 0u) ? r5.xyz : r1.xyz;
			  r4.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors0.xxx + asfloat(r4.xyz));
			  r4.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors2.xxx + asfloat(r4.xyz));
			  r2.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors0.yyy + asfloat(r3.xyz));
			  r1.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors2.yyy + asfloat(r2.xyz));
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r4.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(float3(_HDREmulationScale, _HDREmulationScale, _HDREmulationScale) * asfloat(r1.xyz) + (-asfloat(r0.xyz)));
			  r1.w = 0u;
			  r0.xyzw = asuint(float4(_UseSceneLighting, _UseSceneLighting, _UseSceneLighting, _UseSceneLighting) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#elif defined(USE_SHAPE_LIGHT_TYPE_2) && defined(USE_SHAPE_LIGHT_TYPE_3)
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.xy = asuint(v3.xy / v3.ww);
			  r2.xyzw = asuint(_ShapeLightTexture2.SampleBias(sampler_ShapeLightTexture2, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter2.xyzw, _ShapeLightMaskFilter2.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter2.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter2.xyzw));
			  r3.xyz = asuint(asfloat(r1.www) * asfloat(r2.xyz));
			  r2.xyz = (r1.zzz != 0u) ? r3.xyz : r2.xyz;
			  r1.xyzw = asuint(_ShapeLightTexture3.SampleBias(sampler_ShapeLightTexture3, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.w = asuint(dot(_ShapeLightMaskFilter3.xyzw, _ShapeLightMaskFilter3.xyzw));
			  r1.w = (asfloat(r1.w) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter3.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r2.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter3.xyzw));
			  r3.xyz = asuint(asfloat(r1.xyz) * asfloat(r2.www));
			  r1.xyz = (r1.www != 0u) ? r3.xyz : r1.xyz;
			  r3.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.xxx);
			  r1.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.yyy);
			  r3.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors2.xxx + asfloat(r3.xyz));
			  r1.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors2.yyy + asfloat(r1.xyz));
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r3.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(float3(_HDREmulationScale, _HDREmulationScale, _HDREmulationScale) * asfloat(r1.xyz) + (-asfloat(r0.xyz)));
			  r1.w = 0u;
			  r0.xyzw = asuint(float4(_UseSceneLighting, _UseSceneLighting, _UseSceneLighting, _UseSceneLighting) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#elif defined(USE_SHAPE_LIGHT_TYPE_1) && defined(USE_SHAPE_LIGHT_TYPE_3)
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.xy = asuint(v3.xy / v3.ww);
			  r2.xyzw = asuint(_ShapeLightTexture1.SampleBias(sampler_ShapeLightTexture1, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter1.xyzw, _ShapeLightMaskFilter1.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter1.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter1.xyzw));
			  r3.xyz = asuint(asfloat(r1.www) * asfloat(r2.xyz));
			  r2.xyz = (r1.zzz != 0u) ? r3.xyz : r2.xyz;
			  r1.xyzw = asuint(_ShapeLightTexture3.SampleBias(sampler_ShapeLightTexture3, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.w = asuint(dot(_ShapeLightMaskFilter3.xyzw, _ShapeLightMaskFilter3.xyzw));
			  r1.w = (asfloat(r1.w) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter3.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r2.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter3.xyzw));
			  r3.xyz = asuint(asfloat(r1.xyz) * asfloat(r2.www));
			  r1.xyz = (r1.www != 0u) ? r3.xyz : r1.xyz;
			  r3.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.xxx);
			  r1.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.yyy);
			  r3.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors1.xxx + asfloat(r3.xyz));
			  r1.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors1.yyy + asfloat(r1.xyz));
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r3.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(float3(_HDREmulationScale, _HDREmulationScale, _HDREmulationScale) * asfloat(r1.xyz) + (-asfloat(r0.xyz)));
			  r1.w = 0u;
			  r0.xyzw = asuint(float4(_UseSceneLighting, _UseSceneLighting, _UseSceneLighting, _UseSceneLighting) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#elif defined(USE_SHAPE_LIGHT_TYPE_1) && defined(USE_SHAPE_LIGHT_TYPE_2)
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.xy = asuint(v3.xy / v3.ww);
			  r2.xyzw = asuint(_ShapeLightTexture1.SampleBias(sampler_ShapeLightTexture1, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter1.xyzw, _ShapeLightMaskFilter1.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter1.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter1.xyzw));
			  r3.xyz = asuint(asfloat(r1.www) * asfloat(r2.xyz));
			  r2.xyz = (r1.zzz != 0u) ? r3.xyz : r2.xyz;
			  r1.xyzw = asuint(_ShapeLightTexture2.SampleBias(sampler_ShapeLightTexture2, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.w = asuint(dot(_ShapeLightMaskFilter2.xyzw, _ShapeLightMaskFilter2.xyzw));
			  r1.w = (asfloat(r1.w) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter2.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r2.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter2.xyzw));
			  r3.xyz = asuint(asfloat(r1.xyz) * asfloat(r2.www));
			  r1.xyz = (r1.www != 0u) ? r3.xyz : r1.xyz;
			  r3.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors2.xxx);
			  r1.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors2.yyy);
			  r3.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors1.xxx + asfloat(r3.xyz));
			  r1.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors1.yyy + asfloat(r1.xyz));
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r3.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(float3(_HDREmulationScale, _HDREmulationScale, _HDREmulationScale) * asfloat(r1.xyz) + (-asfloat(r0.xyz)));
			  r1.w = 0u;
			  r0.xyzw = asuint(float4(_UseSceneLighting, _UseSceneLighting, _UseSceneLighting, _UseSceneLighting) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#elif defined(USE_SHAPE_LIGHT_TYPE_0) && defined(USE_SHAPE_LIGHT_TYPE_3)
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.xy = asuint(v3.xy / v3.ww);
			  r2.xyzw = asuint(_ShapeLightTexture0.SampleBias(sampler_ShapeLightTexture0, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter0.xyzw, _ShapeLightMaskFilter0.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter0.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter0.xyzw));
			  r3.xyz = asuint(asfloat(r1.www) * asfloat(r2.xyz));
			  r2.xyz = (r1.zzz != 0u) ? r3.xyz : r2.xyz;
			  r1.xyzw = asuint(_ShapeLightTexture3.SampleBias(sampler_ShapeLightTexture3, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.w = asuint(dot(_ShapeLightMaskFilter3.xyzw, _ShapeLightMaskFilter3.xyzw));
			  r1.w = (asfloat(r1.w) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter3.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r2.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter3.xyzw));
			  r3.xyz = asuint(asfloat(r1.xyz) * asfloat(r2.www));
			  r1.xyz = (r1.www != 0u) ? r3.xyz : r1.xyz;
			  r3.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.xxx);
			  r1.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.yyy);
			  r3.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors0.xxx + asfloat(r3.xyz));
			  r1.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors0.yyy + asfloat(r1.xyz));
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r3.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(float3(_HDREmulationScale, _HDREmulationScale, _HDREmulationScale) * asfloat(r1.xyz) + (-asfloat(r0.xyz)));
			  r1.w = 0u;
			  r0.xyzw = asuint(float4(_UseSceneLighting, _UseSceneLighting, _UseSceneLighting, _UseSceneLighting) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#elif defined(USE_SHAPE_LIGHT_TYPE_0) && defined(USE_SHAPE_LIGHT_TYPE_2)
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.xy = asuint(v3.xy / v3.ww);
			  r2.xyzw = asuint(_ShapeLightTexture0.SampleBias(sampler_ShapeLightTexture0, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter0.xyzw, _ShapeLightMaskFilter0.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter0.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter0.xyzw));
			  r3.xyz = asuint(asfloat(r1.www) * asfloat(r2.xyz));
			  r2.xyz = (r1.zzz != 0u) ? r3.xyz : r2.xyz;
			  r1.xyzw = asuint(_ShapeLightTexture2.SampleBias(sampler_ShapeLightTexture2, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.w = asuint(dot(_ShapeLightMaskFilter2.xyzw, _ShapeLightMaskFilter2.xyzw));
			  r1.w = (asfloat(r1.w) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter2.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r2.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter2.xyzw));
			  r3.xyz = asuint(asfloat(r1.xyz) * asfloat(r2.www));
			  r1.xyz = (r1.www != 0u) ? r3.xyz : r1.xyz;
			  r3.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors2.xxx);
			  r1.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors2.yyy);
			  r3.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors0.xxx + asfloat(r3.xyz));
			  r1.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors0.yyy + asfloat(r1.xyz));
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r3.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(float3(_HDREmulationScale, _HDREmulationScale, _HDREmulationScale) * asfloat(r1.xyz) + (-asfloat(r0.xyz)));
			  r1.w = 0u;
			  r0.xyzw = asuint(float4(_UseSceneLighting, _UseSceneLighting, _UseSceneLighting, _UseSceneLighting) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#elif defined(USE_SHAPE_LIGHT_TYPE_0) && defined(USE_SHAPE_LIGHT_TYPE_1)
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.xy = asuint(v3.xy / v3.ww);
			  r2.xyzw = asuint(_ShapeLightTexture0.SampleBias(sampler_ShapeLightTexture0, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.z = asuint(dot(_ShapeLightMaskFilter0.xyzw, _ShapeLightMaskFilter0.xyzw));
			  r1.z = (asfloat(r1.z) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter0.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r1.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter0.xyzw));
			  r3.xyz = asuint(asfloat(r1.www) * asfloat(r2.xyz));
			  r2.xyz = (r1.zzz != 0u) ? r3.xyz : r2.xyz;
			  r1.xyzw = asuint(_ShapeLightTexture1.SampleBias(sampler_ShapeLightTexture1, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.w = asuint(dot(_ShapeLightMaskFilter1.xyzw, _ShapeLightMaskFilter1.xyzw));
			  r1.w = (asfloat(r1.w) != 0.0) ? 0xffffffffu : 0u;
			  r3.xyzw = asuint((-_ShapeLightInvertedFilter1.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r2.w = asuint(dot(asfloat(r3.xyzw), _ShapeLightMaskFilter1.xyzw));
			  r3.xyz = asuint(asfloat(r1.xyz) * asfloat(r2.www));
			  r1.xyz = (r1.www != 0u) ? r3.xyz : r1.xyz;
			  r3.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors1.xxx);
			  r1.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors1.yyy);
			  r3.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors0.xxx + asfloat(r3.xyz));
			  r1.xyz = asuint(asfloat(r2.xyz) * _ShapeLightBlendFactors0.yyy + asfloat(r1.xyz));
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r3.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(float3(_HDREmulationScale, _HDREmulationScale, _HDREmulationScale) * asfloat(r1.xyz) + (-asfloat(r0.xyz)));
			  r1.w = 0u;
			  r0.xyzw = asuint(float4(_UseSceneLighting, _UseSceneLighting, _UseSceneLighting, _UseSceneLighting) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#elif defined(USE_SHAPE_LIGHT_TYPE_3)
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.xy = asuint(v3.xy / v3.ww);
			  r1.xyzw = asuint(_ShapeLightTexture3.SampleBias(sampler_ShapeLightTexture3, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.w = asuint(dot(_ShapeLightMaskFilter3.xyzw, _ShapeLightMaskFilter3.xyzw));
			  r1.w = (asfloat(r1.w) != 0.0) ? 0xffffffffu : 0u;
			  r2.xyzw = asuint((-_ShapeLightInvertedFilter3.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r2.x = asuint(dot(asfloat(r2.xyzw), _ShapeLightMaskFilter3.xyzw));
			  r2.xyz = asuint(asfloat(r1.xyz) * asfloat(r2.xxx));
			  r1.xyz = (r1.www != 0u) ? r2.xyz : r1.xyz;
			  r2.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.xxx);
			  r1.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors3.yyy);
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r2.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(float3(_HDREmulationScale, _HDREmulationScale, _HDREmulationScale) * asfloat(r1.xyz) + (-asfloat(r0.xyz)));
			  r1.w = 0u;
			  r0.xyzw = asuint(float4(_UseSceneLighting, _UseSceneLighting, _UseSceneLighting, _UseSceneLighting) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#elif defined(USE_SHAPE_LIGHT_TYPE_2)
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.xy = asuint(v3.xy / v3.ww);
			  r1.xyzw = asuint(_ShapeLightTexture2.SampleBias(sampler_ShapeLightTexture2, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.w = asuint(dot(_ShapeLightMaskFilter2.xyzw, _ShapeLightMaskFilter2.xyzw));
			  r1.w = (asfloat(r1.w) != 0.0) ? 0xffffffffu : 0u;
			  r2.xyzw = asuint((-_ShapeLightInvertedFilter2.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r2.x = asuint(dot(asfloat(r2.xyzw), _ShapeLightMaskFilter2.xyzw));
			  r2.xyz = asuint(asfloat(r1.xyz) * asfloat(r2.xxx));
			  r1.xyz = (r1.www != 0u) ? r2.xyz : r1.xyz;
			  r2.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors2.xxx);
			  r1.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors2.yyy);
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r2.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(float3(_HDREmulationScale, _HDREmulationScale, _HDREmulationScale) * asfloat(r1.xyz) + (-asfloat(r0.xyz)));
			  r1.w = 0u;
			  r0.xyzw = asuint(float4(_UseSceneLighting, _UseSceneLighting, _UseSceneLighting, _UseSceneLighting) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#elif defined(USE_SHAPE_LIGHT_TYPE_1)
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.xy = asuint(v3.xy / v3.ww);
			  r1.xyzw = asuint(_ShapeLightTexture1.SampleBias(sampler_ShapeLightTexture1, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.w = asuint(dot(_ShapeLightMaskFilter1.xyzw, _ShapeLightMaskFilter1.xyzw));
			  r1.w = (asfloat(r1.w) != 0.0) ? 0xffffffffu : 0u;
			  r2.xyzw = asuint((-_ShapeLightInvertedFilter1.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r2.x = asuint(dot(asfloat(r2.xyzw), _ShapeLightMaskFilter1.xyzw));
			  r2.xyz = asuint(asfloat(r1.xyz) * asfloat(r2.xxx));
			  r1.xyz = (r1.www != 0u) ? r2.xyz : r1.xyz;
			  r2.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors1.xxx);
			  r1.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors1.yyy);
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r2.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(float3(_HDREmulationScale, _HDREmulationScale, _HDREmulationScale) * asfloat(r1.xyz) + (-asfloat(r0.xyz)));
			  r1.w = 0u;
			  r0.xyzw = asuint(float4(_UseSceneLighting, _UseSceneLighting, _UseSceneLighting, _UseSceneLighting) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#elif defined(USE_SHAPE_LIGHT_TYPE_0)
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  r1.xy = asuint(v3.xy / v3.ww);
			  r1.xyzw = asuint(_ShapeLightTexture0.SampleBias(sampler_ShapeLightTexture0, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.w = asuint(dot(_ShapeLightMaskFilter0.xyzw, _ShapeLightMaskFilter0.xyzw));
			  r1.w = (asfloat(r1.w) != 0.0) ? 0xffffffffu : 0u;
			  r2.xyzw = asuint((-_ShapeLightInvertedFilter0.xyzw) + float4(1.0, 1.0, 1.0, 1.0));
			  r2.x = asuint(dot(asfloat(r2.xyzw), _ShapeLightMaskFilter0.xyzw));
			  r2.xyz = asuint(asfloat(r1.xyz) * asfloat(r2.xxx));
			  r1.xyz = (r1.www != 0u) ? r2.xyz : r1.xyz;
			  r2.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors0.xxx);
			  r1.xyz = asuint(asfloat(r1.xyz) * _ShapeLightBlendFactors0.yyy);
			  r1.xyz = asuint(asfloat(r0.xyz) * asfloat(r2.xyz) + asfloat(r1.xyz));
			  r1.xyz = asuint(float3(_HDREmulationScale, _HDREmulationScale, _HDREmulationScale) * asfloat(r1.xyz) + (-asfloat(r0.xyz)));
			  r1.w = 0u;
			  r0.xyzw = asuint(float4(_UseSceneLighting, _UseSceneLighting, _UseSceneLighting, _UseSceneLighting) * asfloat(r1.xyzw) + asfloat(r0.xyzw));
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#else
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  r0.xyzw = asuint(asfloat(r0.xyzw) * v2.xyzw);
			  r1.x = (asfloat(r0.w) == 0.0) ? 0xffffffffu : 0u;
			  if (r1.x != 0u) discard;
			  o0.xyzw = max(asfloat(r0.xyzw), float4(0.0, 0.0, 0.0, 0.0));
			  return o0;
			}
			#endif
			ENDHLSL
		}
		Pass {
			Name "Sprite Normal"
			Tags { "LIGHTMODE" = "NormalsRendering" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalSpriteLitSubTarget" "UniversalMaterialType" = "Lit" }
			Blend SrcAlpha OneMinusSrcAlpha, One OneMinusSrcAlpha
			ZWrite Off
			Cull Off
			HLSLPROGRAM
			#pragma target 3.5
			#pragma vertex vert
			#pragma fragment frag
			float2 _GlobalMipBias;
			float4x4 unity_MatrixV;
			float4x4 unity_MatrixVP;
			float4x4 unity_ObjectToWorld;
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
			  float4 i4 : TEXCOORD3;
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
			  float4 o4 = 0;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  r0.xyz = asuint(v0.yyy * unity_ObjectToWorld._m01_m11_m21);
			  r0.xyz = asuint(unity_ObjectToWorld._m00_m10_m20 * v0.xxx + asfloat(r0.xyz));
			  r0.xyz = asuint(unity_ObjectToWorld._m02_m12_m22 * v0.zzz + asfloat(r0.xyz));
			  r0.xyz = asuint(asfloat(r0.xyz) + unity_ObjectToWorld._m03_m13_m23);
			  r1.xyzw = asuint(asfloat(r0.yyyy) * unity_MatrixVP._m01_m11_m21_m31);
			  r1.xyzw = asuint(unity_MatrixVP._m00_m10_m20_m30 * asfloat(r0.xxxx) + asfloat(r1.xyzw));
			  r0.xyzw = asuint(unity_MatrixVP._m02_m12_m22_m32 * asfloat(r0.zzzz) + asfloat(r1.xyzw));
			  o0.xyzw = asfloat(r0.xyzw) + unity_MatrixVP._m03_m13_m23_m33;
			  r0.xyz = asuint(v2.yyy * unity_ObjectToWorld._m01_m11_m21);
			  r0.xyz = asuint(unity_ObjectToWorld._m00_m10_m20 * v2.xxx + asfloat(r0.xyz));
			  r0.xyz = asuint(unity_ObjectToWorld._m02_m12_m22 * v2.zzz + asfloat(r0.xyz));
			  r0.w = asuint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
			  r0.w = asuint(max(asfloat(r0.w), 1.17549435e-38));
			  r0.w = asuint(rsqrt(asfloat(r0.w)));
			  o1.xyz = asfloat(r0.www) * asfloat(r0.xyz);
			  o1.w = v2.w;
			  o2.xyzw = v3.xyzw;
			  o3.xyzw = v4.xyzw;
			  o4.x = unity_MatrixV._m20;
			  o4.y = unity_MatrixV._m21;
			  o4.z = unity_MatrixV._m22;
			  V o; o.pos = o0;
			 o.i1 = o1;
			 o.i2 = o2;
			 o.i3 = o3;
			 o.i4 = o4;
			  return o;
			}
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  r0.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v2.xy, _GlobalMipBias.x).xyzw);
			  o0.w = asfloat(r0.w);
			  o0.xyz = v4.xyz * float3(0.5, 0.5, 0.5) + float3(0.5, 0.5, 0.5);
			  return o0;
			}
			ENDHLSL
		}
		Pass {
			Name "Sprite Forward"
			Tags { "LIGHTMODE" = "UniversalForward" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalSpriteLitSubTarget" "UniversalMaterialType" = "Lit" }
			Blend SrcAlpha OneMinusSrcAlpha, One OneMinusSrcAlpha
			ZWrite Off
			Cull Off
			HLSLPROGRAM
			#pragma target 3.5
			#pragma vertex vert
			#pragma fragment frag
			float2 _GlobalMipBias;
			float4 _RendererColor;
			float4 _TimeParameters;
			float4x4 unity_MatrixVP;
			float4x4 unity_ObjectToWorld;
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
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  r0.xy = asuint(v1.xy + _TimeParameters.xx);
			  r0.x = asuint(dot(asfloat(r0.xy), float2(12.9898005, 78.2330017)));
			  r0.x = asuint(sin(asfloat(r0.x)));
			  r0.x = asuint(asfloat(r0.x) * 43758.5469);
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.xyz = asuint(asfloat(r0.xxx) * float3(0.800000012, 0.800000012, 0.800000012));
			  r1.xyzw = asuint(_MainTex.SampleBias(sampler_MainTex, v1.xy, _GlobalMipBias.x).xyzw);
			  r0.w = r1.w;
			  o0.xyzw = asfloat(r0.xyzw) * v2.xyzw;
			  return o0;
			}
			ENDHLSL
		}
	}
	Fallback "Hidden/Shader Graph/FallbackError"
}