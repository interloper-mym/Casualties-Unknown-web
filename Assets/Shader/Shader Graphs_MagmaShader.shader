Shader "Shader Graphs/MagmaShader" {
	Properties {
		[NoScaleOffset] _MagmaTex ("_MagmaTex", 2D) = "white" {}
		[NoScaleOffset] _PerlinTex ("_PerlinTex", 2D) = "white" {}
		[NoScaleOffset] _EmmisTex ("_EmmisTex", 2D) = "white" {}
		[HideInInspector] [NoScaleOffset] unity_Lightmaps ("unity_Lightmaps", 2DArray) = "" {}
		[HideInInspector] [NoScaleOffset] unity_LightmapsInd ("unity_LightmapsInd", 2DArray) = "" {}
		[HideInInspector] [NoScaleOffset] unity_ShadowMasks ("unity_ShadowMasks", 2DArray) = "" {}
	}
	SubShader {
		Tags { "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalSpriteCustomLitSubTarget" "UniversalMaterialType" = "Lit" }
		Pass {
			Name "Sprite Lit"
			Tags { "LIGHTMODE" = "Universal2D" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalSpriteCustomLitSubTarget" "UniversalMaterialType" = "Lit" }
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
			Texture2D _EmmisTex; SamplerState sampler_EmmisTex;
			Texture2D _MagmaTex; SamplerState sampler_MagmaTex;
			Texture2D _PerlinTex; SamplerState sampler_PerlinTex;
			Texture2D _ShapeLightTexture0; SamplerState sampler_ShapeLightTexture0;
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
			  uint4 r2 = 0;
			  uint4 r3 = 0;
			  r0.x = asuint(v0.y * unity_ObjectToWorld._m01);
			  r0.x = asuint(unity_ObjectToWorld._m00 * v0.x + asfloat(r0.x));
			  r0.x = asuint(unity_ObjectToWorld._m02 * v0.z + asfloat(r0.x));
			  r0.x = asuint(asfloat(r0.x) + unity_ObjectToWorld._m03);
			  r0.x = asuint(asfloat(r0.x) * 0.100000001);
			  r0.x = asuint(_TimeParameters.x * 0.100000001 + asfloat(r0.x));
			  r0.x = asuint(asfloat(r0.x) * 10.0);
			  r0.y = asuint(floor(asfloat(r0.x)));
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.z = asuint(int(asfloat(r0.y)));
			  r1.xyz = asuint(asfloat(r0.yyy) + float3(0.0, 1.0, 1.0));
			  r1.xyz = asuint(int3(asfloat(r1.xyz)));
			  r0.y = r0.z ^ 1103515245u;
			  r0.z = r0.y + r0.z;
			  r0.y = r0.y * r0.z;
			  r0.z = r0.y >> 5u;
			  r0.y = r0.z ^ r0.y;
			  r0.y = r0.y * 668265261u;
			  r0.y = r0.y >> 8u;
			  r0.y = asuint(float(r0.y));
			  r2.yz = asuint(asfloat(r0.yy) * float2(5.96046519e-08, 5.96046519e-08) + float2(0.5, -0.5));
			  r0.z = asuint(floor(asfloat(r2.y)));
			  r2.x = asuint(asfloat(r0.y) * 5.96046519e-08 + (-asfloat(r0.z)));
			  r0.y = asuint(dot(asfloat(r2.xz), asfloat(r2.xz)));
			  r0.y = asuint(rsqrt(asfloat(r0.y)));
			  r0.yz = asuint(asfloat(r0.yy) * asfloat(r2.xz));
			  r0.y = asuint(dot(asfloat(r0.yz), asfloat(r0.xx)));
			  r2.xyz = r1.zxz ^ uint3(1103515245u, 1103515245u, 1103515245u);
			  r1.xyz = r1.xyz + r2.xyz;
			  r1.xyz = r2.xyz * r1.xyz;
			  r2.xyz = r1.xyz >> uint3(5u, 5u, 5u);
			  r1.xyz = r1.xyz ^ r2.xyz;
			  r1.xyz = r1.xyz * uint3(668265261u, 668265261u, 668265261u);
			  r1.xyz = r1.xyz >> uint3(8u, 8u, 8u);
			  r1.xyz = asuint(float3(r1.xyz));
			  r2.xyzw = asuint(asfloat(r1.xyxy) * float4(5.96046519e-08, 5.96046519e-08, 5.96046519e-08, 5.96046519e-08) + float4(0.5, 0.5, -0.5, -0.5));
			  r0.zw = asuint(floor(asfloat(r2.xy)));
			  r2.xy = asuint(asfloat(r1.xy) * float2(5.96046519e-08, 5.96046519e-08) + (-asfloat(r0.zw)));
			  r0.z = asuint(dot(asfloat(r2.xz), asfloat(r2.xz)));
			  r0.z = asuint(rsqrt(asfloat(r0.z)));
			  r0.zw = asuint(asfloat(r0.zz) * asfloat(r2.xz));
			  r1.xy = asuint(asfloat(r0.xx) + float2(-1.0, -0.0));
			  r0.z = asuint(dot(asfloat(r0.wz), asfloat(r1.xy)));
			  r0.z = asuint((-asfloat(r0.y)) + asfloat(r0.z));
			  r0.w = asuint(asfloat(r0.x) * asfloat(r0.x));
			  r0.w = asuint(asfloat(r0.x) * asfloat(r0.w));
			  r1.w = asuint(asfloat(r0.x) * 6.0 + -15.0);
			  r0.x = asuint(asfloat(r0.x) * asfloat(r1.w) + 10.0);
			  r0.x = asuint(asfloat(r0.x) * asfloat(r0.w));
			  r0.y = asuint(asfloat(r0.x) * asfloat(r0.z) + asfloat(r0.y));
			  r3.yz = asuint(asfloat(r1.zz) * float2(5.96046519e-08, 5.96046519e-08) + float2(0.5, -0.5));
			  r0.z = asuint(floor(asfloat(r3.y)));
			  r3.x = asuint(asfloat(r1.z) * 5.96046519e-08 + (-asfloat(r0.z)));
			  r0.z = asuint(dot(asfloat(r3.xz), asfloat(r3.xz)));
			  r0.z = asuint(rsqrt(asfloat(r0.z)));
			  r0.zw = asuint(asfloat(r0.zz) * asfloat(r3.xz));
			  r0.z = asuint(dot(asfloat(r0.zw), asfloat(r1.xx)));
			  r0.w = asuint(dot(asfloat(r2.yw), asfloat(r2.yw)));
			  r0.w = asuint(rsqrt(asfloat(r0.w)));
			  r1.zw = asuint(asfloat(r0.ww) * asfloat(r2.yw));
			  r0.w = asuint(dot(asfloat(r1.zw), asfloat(r1.xy)));
			  r0.z = asuint((-asfloat(r0.w)) + asfloat(r0.z));
			  r0.z = asuint(asfloat(r0.x) * asfloat(r0.z) + asfloat(r0.w));
			  r0.z = asuint((-asfloat(r0.y)) + asfloat(r0.z));
			  r0.x = asuint(asfloat(r0.x) * asfloat(r0.z) + asfloat(r0.y));
			  r0.x = asuint(asfloat(r0.x) + 0.5);
			  r0.y = asuint(asfloat(r0.x) * 0.400000006);
			  r0.x = 0u;
			  r0.xy = asuint(asfloat(r0.xy) + v0.xy);
			  r0.yzw = asuint(asfloat(r0.yyy) * unity_ObjectToWorld._m01_m11_m21);
			  r0.xyz = asuint(unity_ObjectToWorld._m00_m10_m20 * asfloat(r0.xxx) + asfloat(r0.yzw));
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
			float4 frag(V i) : SV_Target {
			  float4 v0 = i.pos;
			#if !UNITY_UV_STARTS_AT_TOP
			  v0.y = _ScaledScreenParams.y - v0.y;
			#endif
			  float4 v1 = i.i1;
			  float4 v2 = i.i2;
			  float4 v3 = i.i3;
			  float4 v4 = i.i4;
			  float4 o0 = 0;
			  uint4 r0 = 0;
			  uint4 r1 = 0;
			  uint4 r2 = 0;
			  r0.x = (_ProjectionParams.x < 0.0) ? 0xffffffffu : 0u;
			  r0.y = asuint((-v0.y) + _ScaledScreenParams.y);
			  r0.y = (r0.x != 0u) ? r0.y : asuint(v0.y);
			  r0.x = asuint(v0.x);
			  r0.xy = asuint(asfloat(r0.xy) / _ScaledScreenParams.xy);
			  r0.z = asuint((-asfloat(r0.y)) + 1.0);
			  r0.xyzw = asuint(_ShapeLightTexture0.SampleBias(sampler_ShapeLightTexture0, asfloat(r0.xz), _GlobalMipBias.x).xyzw);
			  r1.xyzw = asuint(v4.xyxy * float4(0.00999999978, 0.0149999997, 0.0250000004, 0.0250000004));
			  r2.xyzw = asuint(_PerlinTex.SampleBias(sampler_PerlinTex, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r0.w = asuint(asfloat(r2.x) + -0.300000012);
			  r1.xy = asuint(asfloat(r0.ww) * float2(0.180000007, 0.180000007) + asfloat(r1.zw));
			  r2.x = asuint(dot(_TimeParameters.yx, float2(0.00749999983, 0.00999999978)));
			  r2.y = 0u;
			  r1.xy = asuint(asfloat(r1.xy) + asfloat(r2.xy));
			  r2.xyzw = asuint(_EmmisTex.SampleBias(sampler_EmmisTex, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.xyzw = asuint(_MagmaTex.SampleBias(sampler_MagmaTex, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r0.xyz = asuint(max(asfloat(r0.xyz), asfloat(r2.xyz)));
			  r0.xyz = asuint(asfloat(r0.xyz) * asfloat(r1.xyz));
			  r0.w = 1065353216u;
			  o0.xyzw = asfloat(r0.xyzw) * v2.xyzw;
			  return o0;
			}
			ENDHLSL
		}
		Pass {
			Name "Sprite Normal"
			Tags { "LIGHTMODE" = "NormalsRendering" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalSpriteCustomLitSubTarget" "UniversalMaterialType" = "Lit" }
			Blend SrcAlpha OneMinusSrcAlpha, One OneMinusSrcAlpha
			ZWrite Off
			Cull Off
			HLSLPROGRAM
			#pragma target 3.5
			#pragma vertex vert
			#pragma fragment frag
			float4 _TimeParameters;
			float4x4 unity_MatrixV;
			float4x4 unity_MatrixVP;
			float4x4 unity_ObjectToWorld;
			struct A {
			  float4 v0 : POSITION0;
			  float4 v1 : NORMAL0;
			  float4 v2 : TANGENT0;
			  float4 v3 : COLOR0;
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
			  uint4 r3 = 0;
			  r0.x = asuint(v0.y * unity_ObjectToWorld._m01);
			  r0.x = asuint(unity_ObjectToWorld._m00 * v0.x + asfloat(r0.x));
			  r0.x = asuint(unity_ObjectToWorld._m02 * v0.z + asfloat(r0.x));
			  r0.x = asuint(asfloat(r0.x) + unity_ObjectToWorld._m03);
			  r0.x = asuint(asfloat(r0.x) * 0.100000001);
			  r0.x = asuint(_TimeParameters.x * 0.100000001 + asfloat(r0.x));
			  r0.x = asuint(asfloat(r0.x) * 10.0);
			  r0.y = asuint(floor(asfloat(r0.x)));
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.z = asuint(int(asfloat(r0.y)));
			  r1.xyz = asuint(asfloat(r0.yyy) + float3(0.0, 1.0, 1.0));
			  r1.xyz = asuint(int3(asfloat(r1.xyz)));
			  r0.y = r0.z ^ 1103515245u;
			  r0.z = r0.y + r0.z;
			  r0.y = r0.y * r0.z;
			  r0.z = r0.y >> 5u;
			  r0.y = r0.z ^ r0.y;
			  r0.y = r0.y * 668265261u;
			  r0.y = r0.y >> 8u;
			  r0.y = asuint(float(r0.y));
			  r2.yz = asuint(asfloat(r0.yy) * float2(5.96046519e-08, 5.96046519e-08) + float2(0.5, -0.5));
			  r0.z = asuint(floor(asfloat(r2.y)));
			  r2.x = asuint(asfloat(r0.y) * 5.96046519e-08 + (-asfloat(r0.z)));
			  r0.y = asuint(dot(asfloat(r2.xz), asfloat(r2.xz)));
			  r0.y = asuint(rsqrt(asfloat(r0.y)));
			  r0.yz = asuint(asfloat(r0.yy) * asfloat(r2.xz));
			  r0.y = asuint(dot(asfloat(r0.yz), asfloat(r0.xx)));
			  r2.xyz = r1.zxz ^ uint3(1103515245u, 1103515245u, 1103515245u);
			  r1.xyz = r1.xyz + r2.xyz;
			  r1.xyz = r2.xyz * r1.xyz;
			  r2.xyz = r1.xyz >> uint3(5u, 5u, 5u);
			  r1.xyz = r1.xyz ^ r2.xyz;
			  r1.xyz = r1.xyz * uint3(668265261u, 668265261u, 668265261u);
			  r1.xyz = r1.xyz >> uint3(8u, 8u, 8u);
			  r1.xyz = asuint(float3(r1.xyz));
			  r2.xyzw = asuint(asfloat(r1.xyxy) * float4(5.96046519e-08, 5.96046519e-08, 5.96046519e-08, 5.96046519e-08) + float4(0.5, 0.5, -0.5, -0.5));
			  r0.zw = asuint(floor(asfloat(r2.xy)));
			  r2.xy = asuint(asfloat(r1.xy) * float2(5.96046519e-08, 5.96046519e-08) + (-asfloat(r0.zw)));
			  r0.z = asuint(dot(asfloat(r2.xz), asfloat(r2.xz)));
			  r0.z = asuint(rsqrt(asfloat(r0.z)));
			  r0.zw = asuint(asfloat(r0.zz) * asfloat(r2.xz));
			  r1.xy = asuint(asfloat(r0.xx) + float2(-1.0, -0.0));
			  r0.z = asuint(dot(asfloat(r0.wz), asfloat(r1.xy)));
			  r0.z = asuint((-asfloat(r0.y)) + asfloat(r0.z));
			  r0.w = asuint(asfloat(r0.x) * asfloat(r0.x));
			  r0.w = asuint(asfloat(r0.x) * asfloat(r0.w));
			  r1.w = asuint(asfloat(r0.x) * 6.0 + -15.0);
			  r0.x = asuint(asfloat(r0.x) * asfloat(r1.w) + 10.0);
			  r0.x = asuint(asfloat(r0.x) * asfloat(r0.w));
			  r0.y = asuint(asfloat(r0.x) * asfloat(r0.z) + asfloat(r0.y));
			  r3.yz = asuint(asfloat(r1.zz) * float2(5.96046519e-08, 5.96046519e-08) + float2(0.5, -0.5));
			  r0.z = asuint(floor(asfloat(r3.y)));
			  r3.x = asuint(asfloat(r1.z) * 5.96046519e-08 + (-asfloat(r0.z)));
			  r0.z = asuint(dot(asfloat(r3.xz), asfloat(r3.xz)));
			  r0.z = asuint(rsqrt(asfloat(r0.z)));
			  r0.zw = asuint(asfloat(r0.zz) * asfloat(r3.xz));
			  r0.z = asuint(dot(asfloat(r0.zw), asfloat(r1.xx)));
			  r0.w = asuint(dot(asfloat(r2.yw), asfloat(r2.yw)));
			  r0.w = asuint(rsqrt(asfloat(r0.w)));
			  r1.zw = asuint(asfloat(r0.ww) * asfloat(r2.yw));
			  r0.w = asuint(dot(asfloat(r1.zw), asfloat(r1.xy)));
			  r0.z = asuint((-asfloat(r0.w)) + asfloat(r0.z));
			  r0.z = asuint(asfloat(r0.x) * asfloat(r0.z) + asfloat(r0.w));
			  r0.z = asuint((-asfloat(r0.y)) + asfloat(r0.z));
			  r0.x = asuint(asfloat(r0.x) * asfloat(r0.z) + asfloat(r0.y));
			  r0.x = asuint(asfloat(r0.x) + 0.5);
			  r0.y = asuint(asfloat(r0.x) * 0.400000006);
			  r0.x = 0u;
			  r0.xy = asuint(asfloat(r0.xy) + v0.xy);
			  r0.yzw = asuint(asfloat(r0.yyy) * unity_ObjectToWorld._m01_m11_m21);
			  r0.xyz = asuint(unity_ObjectToWorld._m00_m10_m20 * asfloat(r0.xxx) + asfloat(r0.yzw));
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
			  o3.x = unity_MatrixV._m20;
			  o3.y = unity_MatrixV._m21;
			  o3.z = unity_MatrixV._m22;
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
			  o0.xyz = v3.xyz * float3(0.5, 0.5, 0.5) + float3(0.5, 0.5, 0.5);
			  o0.w = 1.0;
			  return o0;
			}
			ENDHLSL
		}
		Pass {
			Name "Sprite Forward"
			Tags { "LIGHTMODE" = "UniversalForward" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalSpriteCustomLitSubTarget" "UniversalMaterialType" = "Lit" }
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
			Texture2D _EmmisTex; SamplerState sampler_EmmisTex;
			Texture2D _MagmaTex; SamplerState sampler_MagmaTex;
			Texture2D _PerlinTex; SamplerState sampler_PerlinTex;
			Texture2D _ShapeLightTexture0; SamplerState sampler_ShapeLightTexture0;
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
			  r0.x = asuint(v0.y * unity_ObjectToWorld._m01);
			  r0.x = asuint(unity_ObjectToWorld._m00 * v0.x + asfloat(r0.x));
			  r0.x = asuint(unity_ObjectToWorld._m02 * v0.z + asfloat(r0.x));
			  r0.x = asuint(asfloat(r0.x) + unity_ObjectToWorld._m03);
			  r0.x = asuint(asfloat(r0.x) * 0.100000001);
			  r0.x = asuint(_TimeParameters.x * 0.100000001 + asfloat(r0.x));
			  r0.x = asuint(asfloat(r0.x) * 10.0);
			  r0.y = asuint(floor(asfloat(r0.x)));
			  r0.x = asuint(frac(asfloat(r0.x)));
			  r0.z = asuint(int(asfloat(r0.y)));
			  r1.xyz = asuint(asfloat(r0.yyy) + float3(0.0, 1.0, 1.0));
			  r1.xyz = asuint(int3(asfloat(r1.xyz)));
			  r0.y = r0.z ^ 1103515245u;
			  r0.z = r0.y + r0.z;
			  r0.y = r0.y * r0.z;
			  r0.z = r0.y >> 5u;
			  r0.y = r0.z ^ r0.y;
			  r0.y = r0.y * 668265261u;
			  r0.y = r0.y >> 8u;
			  r0.y = asuint(float(r0.y));
			  r2.yz = asuint(asfloat(r0.yy) * float2(5.96046519e-08, 5.96046519e-08) + float2(0.5, -0.5));
			  r0.z = asuint(floor(asfloat(r2.y)));
			  r2.x = asuint(asfloat(r0.y) * 5.96046519e-08 + (-asfloat(r0.z)));
			  r0.y = asuint(dot(asfloat(r2.xz), asfloat(r2.xz)));
			  r0.y = asuint(rsqrt(asfloat(r0.y)));
			  r0.yz = asuint(asfloat(r0.yy) * asfloat(r2.xz));
			  r0.y = asuint(dot(asfloat(r0.yz), asfloat(r0.xx)));
			  r2.xyz = r1.zxz ^ uint3(1103515245u, 1103515245u, 1103515245u);
			  r1.xyz = r1.xyz + r2.xyz;
			  r1.xyz = r2.xyz * r1.xyz;
			  r2.xyz = r1.xyz >> uint3(5u, 5u, 5u);
			  r1.xyz = r1.xyz ^ r2.xyz;
			  r1.xyz = r1.xyz * uint3(668265261u, 668265261u, 668265261u);
			  r1.xyz = r1.xyz >> uint3(8u, 8u, 8u);
			  r1.xyz = asuint(float3(r1.xyz));
			  r2.xyzw = asuint(asfloat(r1.xyxy) * float4(5.96046519e-08, 5.96046519e-08, 5.96046519e-08, 5.96046519e-08) + float4(0.5, 0.5, -0.5, -0.5));
			  r0.zw = asuint(floor(asfloat(r2.xy)));
			  r2.xy = asuint(asfloat(r1.xy) * float2(5.96046519e-08, 5.96046519e-08) + (-asfloat(r0.zw)));
			  r0.z = asuint(dot(asfloat(r2.xz), asfloat(r2.xz)));
			  r0.z = asuint(rsqrt(asfloat(r0.z)));
			  r0.zw = asuint(asfloat(r0.zz) * asfloat(r2.xz));
			  r1.xy = asuint(asfloat(r0.xx) + float2(-1.0, -0.0));
			  r0.z = asuint(dot(asfloat(r0.wz), asfloat(r1.xy)));
			  r0.z = asuint((-asfloat(r0.y)) + asfloat(r0.z));
			  r0.w = asuint(asfloat(r0.x) * asfloat(r0.x));
			  r0.w = asuint(asfloat(r0.x) * asfloat(r0.w));
			  r1.w = asuint(asfloat(r0.x) * 6.0 + -15.0);
			  r0.x = asuint(asfloat(r0.x) * asfloat(r1.w) + 10.0);
			  r0.x = asuint(asfloat(r0.x) * asfloat(r0.w));
			  r0.y = asuint(asfloat(r0.x) * asfloat(r0.z) + asfloat(r0.y));
			  r3.yz = asuint(asfloat(r1.zz) * float2(5.96046519e-08, 5.96046519e-08) + float2(0.5, -0.5));
			  r0.z = asuint(floor(asfloat(r3.y)));
			  r3.x = asuint(asfloat(r1.z) * 5.96046519e-08 + (-asfloat(r0.z)));
			  r0.z = asuint(dot(asfloat(r3.xz), asfloat(r3.xz)));
			  r0.z = asuint(rsqrt(asfloat(r0.z)));
			  r0.zw = asuint(asfloat(r0.zz) * asfloat(r3.xz));
			  r0.z = asuint(dot(asfloat(r0.zw), asfloat(r1.xx)));
			  r0.w = asuint(dot(asfloat(r2.yw), asfloat(r2.yw)));
			  r0.w = asuint(rsqrt(asfloat(r0.w)));
			  r1.zw = asuint(asfloat(r0.ww) * asfloat(r2.yw));
			  r0.w = asuint(dot(asfloat(r1.zw), asfloat(r1.xy)));
			  r0.z = asuint((-asfloat(r0.w)) + asfloat(r0.z));
			  r0.z = asuint(asfloat(r0.x) * asfloat(r0.z) + asfloat(r0.w));
			  r0.z = asuint((-asfloat(r0.y)) + asfloat(r0.z));
			  r0.x = asuint(asfloat(r0.x) * asfloat(r0.z) + asfloat(r0.y));
			  r0.x = asuint(asfloat(r0.x) + 0.5);
			  r0.y = asuint(asfloat(r0.x) * 0.400000006);
			  r0.x = 0u;
			  r0.xy = asuint(asfloat(r0.xy) + v0.xy);
			  r0.yzw = asuint(asfloat(r0.yyy) * unity_ObjectToWorld._m01_m11_m21);
			  r0.xyz = asuint(unity_ObjectToWorld._m00_m10_m20 * asfloat(r0.xxx) + asfloat(r0.yzw));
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
			  r0.x = (_ProjectionParams.x < 0.0) ? 0xffffffffu : 0u;
			  r0.y = asuint((-v0.y) + _ScaledScreenParams.y);
			  r0.y = (r0.x != 0u) ? r0.y : asuint(v0.y);
			  r0.x = asuint(v0.x);
			  r0.xy = asuint(asfloat(r0.xy) / _ScaledScreenParams.xy);
			  r0.z = asuint((-asfloat(r0.y)) + 1.0);
			  r0.xyzw = asuint(_ShapeLightTexture0.SampleBias(sampler_ShapeLightTexture0, asfloat(r0.xz), _GlobalMipBias.x).xyzw);
			  r1.xyzw = asuint(v3.xyxy * float4(0.00999999978, 0.0149999997, 0.0250000004, 0.0250000004));
			  r2.xyzw = asuint(_PerlinTex.SampleBias(sampler_PerlinTex, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r0.w = asuint(asfloat(r2.x) + -0.300000012);
			  r1.xy = asuint(asfloat(r0.ww) * float2(0.180000007, 0.180000007) + asfloat(r1.zw));
			  r2.x = asuint(dot(_TimeParameters.yx, float2(0.00749999983, 0.00999999978)));
			  r2.y = 0u;
			  r1.xy = asuint(asfloat(r1.xy) + asfloat(r2.xy));
			  r2.xyzw = asuint(_EmmisTex.SampleBias(sampler_EmmisTex, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r1.xyzw = asuint(_MagmaTex.SampleBias(sampler_MagmaTex, asfloat(r1.xy), _GlobalMipBias.x).xyzw);
			  r0.xyz = asuint(max(asfloat(r0.xyz), asfloat(r2.xyz)));
			  r0.xyz = asuint(asfloat(r0.xyz) * asfloat(r1.xyz));
			  r0.w = 1065353216u;
			  o0.xyzw = asfloat(r0.xyzw) * v2.xyzw;
			  return o0;
			}
			ENDHLSL
		}
	}
	Fallback "Hidden/Shader Graph/FallbackError"
}