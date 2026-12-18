#define NUM_TEX_COORD_INTERPOLATORS 1
#define NUM_MATERIAL_TEXCOORDS_VERTEX 1
#define NUM_CUSTOM_VERTEX_INTERPOLATORS 0

struct Input
{
	//float3 Normal;
	float2 uv_MainTex : TEXCOORD0;
	float2 uv2_Material_Texture2D_0 : TEXCOORD1;
	float4 color : COLOR;
	float4 tangent;
	//float4 normal;
	float3 viewDir;
	float4 screenPos;
	float3 worldPos;
	//float3 worldNormal;
	float3 normal2;
};
struct SurfaceOutputStandard
{
	float3 Albedo;		// base (diffuse or specular) color
	float3 Normal;		// tangent space normal, if written
	half3 Emission;
	half Metallic;		// 0=non-metal, 1=metal
	// Smoothness is the user facing name, it should be perceptual smoothness but user should not have to deal with it.
	// Everywhere in the code you meet smoothness it is perceptual smoothness
	half Smoothness;	// 0=rough, 1=smooth
	half Occlusion;		// occlusion (default 1)
	float Alpha;		// alpha for transparencies
};

//#define HDRP 1
#define URP 1
#define UE5
//#define HAS_CUSTOMIZED_UVS 1
#define TTWL 3
#define MATERIAL_TANGENTSPACENORMAL 1
//struct Material
CBUFFER_START(UnityPerMaterial)
uniform float4 View_BufferSizeAndInvSize;
uniform float4 LocalObjectBoundsMin;
uniform float4 LocalObjectBoundsMax;
//HDRP dependencies->
float4 _EmissionColor;
float _UseShadowThreshold;
float4 _DoubleSidedConstants;
float _BlendMode;
float _EnableBlendModePreserveSpecularLighting;
float _RayTracing;
float _RefractionModel;
	//samplers start
SAMPLER( SamplerState_Linear_Repeat );
SAMPLER( SamplerState_Linear_Clamp );
TEXTURE2D(       Material_Texture2D_0 );
SAMPLER(  samplerMaterial_Texture2D_0 );
float4 Material_Texture2D_0_TexelSize;
float4 Material_Texture2D_0_ST;
TEXTURE2D(       Material_Texture2D_1 );
SAMPLER(  samplerMaterial_Texture2D_1 );
float4 Material_Texture2D_1_TexelSize;
float4 Material_Texture2D_1_ST;
TEXTURE2D(       Material_Texture2D_2 );
SAMPLER(  samplerMaterial_Texture2D_2 );
float4 Material_Texture2D_2_TexelSize;
float4 Material_Texture2D_2_ST;
TEXTURE2D(       Material_Texture2D_3 );
SAMPLER(  samplerMaterial_Texture2D_3 );
float4 Material_Texture2D_3_TexelSize;
float4 Material_Texture2D_3_ST;
TEXTURE2D(       Material_Texture2D_4 );
SAMPLER(  samplerMaterial_Texture2D_4 );
float4 Material_Texture2D_4_TexelSize;
float4 Material_Texture2D_4_ST;
TEXTURE2D(       Material_Texture2D_5 );
SAMPLER(  samplerMaterial_Texture2D_5 );
float4 Material_Texture2D_5_TexelSize;
float4 Material_Texture2D_5_ST;
TEXTURE2D(       Material_Texture2D_6 );
SAMPLER(  samplerMaterial_Texture2D_6 );
float4 Material_Texture2D_6_TexelSize;
float4 Material_Texture2D_6_ST;
TEXTURE2D(       Material_Texture2D_7 );
SAMPLER(  samplerMaterial_Texture2D_7 );
float4 Material_Texture2D_7_TexelSize;
float4 Material_Texture2D_7_ST;
TEXTURE2D(       Material_Texture2D_8 );
SAMPLER(  samplerMaterial_Texture2D_8 );
float4 Material_Texture2D_8_TexelSize;
float4 Material_Texture2D_8_ST;
TEXTURE2D(       Material_Texture2D_9 );
SAMPLER(  samplerMaterial_Texture2D_9 );
float4 Material_Texture2D_9_TexelSize;
float4 Material_Texture2D_9_ST;
TEXTURE2D(       Material_Texture2D_10 );
SAMPLER(  samplerMaterial_Texture2D_10 );
float4 Material_Texture2D_10_TexelSize;
float4 Material_Texture2D_10_ST;
uniform float4 SelectionColor;
uniform float Detail_Scale;
uniform float Detail_Normal_Intensity;
uniform float Detail_2_Scale;
uniform float Detail_2_Normal_Intensity;
uniform float Alpha_Blend_Strength;
uniform float Wet_Normal_Strength;
uniform float Slope;
uniform float Contrast;
uniform float Wetness_RT_Mask_Contrast;
uniform float Ripple_Intensity;
uniform float Ripple_Scale;
uniform float Dust_Scale;
uniform float Dust_Blend;
uniform float4 Base_Color_Tint;
uniform float Detail_Diffuse_Intensity;
uniform float Detail_2_Diffuse_Intensity;
uniform float Wet_Albedo_Multiplier;
uniform float4 Dust_Colour;
uniform float Dust_Metallic;
uniform float Wet_Roughness;
uniform float Dust_Roughness;
uniform float Alpha_Vertex_Contrast;

CBUFFER_END
//};

#ifdef UE5
	#define UE_LWC_RENDER_TILE_SIZE			2097152.0
	#define UE_LWC_RENDER_TILE_SIZE_SQRT	1448.15466
	#define UE_LWC_RENDER_TILE_SIZE_RSQRT	0.000690533954
	#define UE_LWC_RENDER_TILE_SIZE_RCP		4.76837158e-07
	#define UE_LWC_RENDER_TILE_SIZE_FMOD_PI		0.673652053
	#define UE_LWC_RENDER_TILE_SIZE_FMOD_2PI	0.673652053
	#define INVARIANT(X) X
	#define PI 					(3.1415926535897932)

	#include "LargeWorldCoordinates.hlsl"
#endif
struct MaterialStruct
{
	float4 PreshaderBuffer[13];
	float4 ScalarExpressions[1];
	float VTPackedPageTableUniform[2];
	float VTPackedUniform[1];
};
#define SVTPackedUniform VTPackedUniform
static SamplerState View_MaterialTextureBilinearWrapedSampler;
static SamplerState View_MaterialTextureBilinearClampedSampler;
struct ViewStruct
{
	float GameTime;
	float RealTime;
	float DeltaTime;
	float PrevFrameGameTime;
	float PrevFrameRealTime;
	float MaterialTextureMipBias;	
	float4 PrimitiveSceneData[ 40 ];
	float4 TemporalAAParams;
	float2 ViewRectMin;
	float4 ViewSizeAndInvSize;
	float2 ResolutionFractionAndInv;
	float MaterialTextureDerivativeMultiply;
	uint StateFrameIndexMod8;
	uint StateFrameIndex;
	float FrameNumber;
	float2 FieldOfViewWideAngles;
	float4 RuntimeVirtualTextureMipLevel;
	float PreExposure;
	float4 BufferBilinearUVMinMax;
    float OneOverPreExposure;
};
struct ResolvedViewStruct
{
	#ifdef UE5
		FLWCVector3 WorldCameraOrigin;
		FLWCVector3 PrevWorldCameraOrigin;
		FLWCVector3 PreViewTranslation;
		FLWCVector3 WorldViewOrigin;
	#else
		float3 WorldCameraOrigin;
		float3 PrevWorldCameraOrigin;
		float3 PreViewTranslation;
		float3 WorldViewOrigin;
	#endif
	float4 ScreenPositionScaleBias;
	float4x4 TranslatedWorldToView;
	float4x4 TranslatedWorldToCameraView;
	float4x4 TranslatedWorldToClip;
	float4x4 ViewToTranslatedWorld;
	float4x4 PrevViewToTranslatedWorld;
	float4x4 CameraViewToTranslatedWorld;
    float4x4 PrevCameraViewToTranslatedWorld;
	float4 BufferBilinearUVMinMax;
	float4 XRPassthroughCameraUVs[ 2 ];
};
struct PrimitiveStruct
{
	float4x4 WorldToLocal;
	float4x4 LocalToWorld;
};

static ViewStruct View;
static ResolvedViewStruct ResolvedView;
static PrimitiveStruct Primitive;
static SamplerState Material_Wrap_WorldGroupSettings;
static SamplerState Material_Clamp_WorldGroupSettings;

#include "UnrealCommon.cginc"

static MaterialStruct Material;
void InitializeExpressions()
{
	Material.PreshaderBuffer[0] = float4(8.000000,2.000000,2.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[1] = float4(1.000000,0.000000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[2] = float4(-0.456145,1.500000,1.000000,0.750000);//(Unknown)
	Material.PreshaderBuffer[3] = float4(1.000000,0.000000,0.010000,0.450000);//(Unknown)
	Material.PreshaderBuffer[4] = float4(1.000000,0.450000,1.000000,0.250000);//(Unknown)
	Material.PreshaderBuffer[5] = float4(0.000000,0.250000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[6] = float4(1.000000,1.000000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[7] = float4(0.100000,0.000000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[8] = float4(0.000000,0.000000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[9] = float4(1.000000,1.000000,1.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[10] = float4(0.000000,0.250000,0.000000,0.000000);//(Unknown)
	Material.PreshaderBuffer[11] = float4(0.875000,0.761535,0.594218,0.000000);//(Unknown)
	Material.PreshaderBuffer[12] = float4(0.950000,1.000000,3.000000,-2.000000);//(Unknown)

	Material.PreshaderBuffer[0].x = Detail_Scale;
	Material.PreshaderBuffer[0].yzw = Append(Append(Detail_Normal_Intensity, Detail_Normal_Intensity), 0);
	Material.PreshaderBuffer[1].x = Detail_2_Scale;
	Material.PreshaderBuffer[1].yzw = Append(Append(Detail_2_Normal_Intensity, Detail_2_Normal_Intensity), 0);
	Material.PreshaderBuffer[2].x = Alpha_Blend_Strength;
	Material.PreshaderBuffer[2].y = Wet_Normal_Strength;
	Material.PreshaderBuffer[2].z = Contrast;
	Material.PreshaderBuffer[2].w = Slope;
	Material.PreshaderBuffer[3].x = Wetness_RT_Mask_Contrast + 1;
	Material.PreshaderBuffer[3].y = 0 - Wetness_RT_Mask_Contrast;
	Material.PreshaderBuffer[3].z = rcp( Ripple_Scale );
	Material.PreshaderBuffer[3].w = Saturate( (Append(Append(Append(Ripple_Intensity, Ripple_Intensity), Ripple_Intensity), Ripple_Intensity) - float4(0.00000000, 0.25000000, 0.50000000, 0.75000000).xyzw) * 5 ).x * 0.2 + 0.25;
	Material.PreshaderBuffer[4].x = Saturate( (Append(Append(Append(Ripple_Intensity, Ripple_Intensity), Ripple_Intensity), Ripple_Intensity) - float4(0.00000000, 0.25000000, 0.50000000, 0.75000000).xyzw) * 5 ).x;
	Material.PreshaderBuffer[4].y = Saturate( (Append(Append(Append(Ripple_Intensity, Ripple_Intensity), Ripple_Intensity), Ripple_Intensity) - float4(0.00000000, 0.25000000, 0.50000000, 0.75000000).xyzw) * 5 ).y * 0.2 + 0.25;
	Material.PreshaderBuffer[4].z = Saturate( (Append(Append(Append(Ripple_Intensity, Ripple_Intensity), Ripple_Intensity), Ripple_Intensity) - float4(0.00000000, 0.25000000, 0.50000000, 0.75000000).xyzw) * 5 ).y;
	Material.PreshaderBuffer[4].w = Saturate( (Append(Append(Append(Ripple_Intensity, Ripple_Intensity), Ripple_Intensity), Ripple_Intensity) - float4(0.00000000, 0.25000000, 0.50000000, 0.75000000).xyzw) * 5 ).z * 0.2 + 0.25;
	Material.PreshaderBuffer[5].x = Saturate( (Append(Append(Append(Ripple_Intensity, Ripple_Intensity), Ripple_Intensity), Ripple_Intensity) - float4(0.00000000, 0.25000000, 0.50000000, 0.75000000).xyzw) * 5 ).z;
	Material.PreshaderBuffer[5].y = Saturate( (Append(Append(Append(Ripple_Intensity, Ripple_Intensity), Ripple_Intensity), Ripple_Intensity) - float4(0.00000000, 0.25000000, 0.50000000, 0.75000000).xyzw) * 5 ).w * 0.2 + 0.25;
	Material.PreshaderBuffer[5].z = Saturate( (Append(Append(Append(Ripple_Intensity, Ripple_Intensity), Ripple_Intensity), Ripple_Intensity) - float4(0.00000000, 0.25000000, 0.50000000, 0.75000000).xyzw) * 5 ).w;
	Material.PreshaderBuffer[6].xyzw = Saturate( (Append(Append(Append(Ripple_Intensity, Ripple_Intensity), Ripple_Intensity), Ripple_Intensity) - float4(0.00000000, 0.25000000, 0.50000000, 0.75000000).xyzw) * 5 );
	Material.PreshaderBuffer[7].x = rcp( Dust_Scale );
	Material.PreshaderBuffer[7].y = Dust_Blend;
	Material.PreshaderBuffer[7].z = SelectionColor.w;
	Material.PreshaderBuffer[8].xyz = SelectionColor.xyz;
	Material.PreshaderBuffer[9].xyz = Base_Color_Tint.xyz;
	Material.PreshaderBuffer[9].w = Detail_Diffuse_Intensity;
	Material.PreshaderBuffer[10].x = Detail_2_Diffuse_Intensity;
	Material.PreshaderBuffer[10].y = Wet_Albedo_Multiplier;
	Material.PreshaderBuffer[11].xyz = Dust_Colour.xyz;
	Material.PreshaderBuffer[11].w = Dust_Metallic;
	Material.PreshaderBuffer[12].x = Wet_Roughness;
	Material.PreshaderBuffer[12].y = Dust_Roughness;
	Material.PreshaderBuffer[12].z = Alpha_Vertex_Contrast + 1;
	Material.PreshaderBuffer[12].w = 0 - Alpha_Vertex_Contrast;
}
struct MaterialCollection0Type
{
	float4 Vectors[2];
};
//MPC_SceneCapture
MaterialCollection0Type MaterialCollection0;
void Initialize_MaterialCollection0()
{
	MaterialCollection0.Vectors[0] = float4(0.000000,0.000000,0.000000,0.000000);//SceneCaptureSize,,,
	MaterialCollection0.Vectors[1] = float4(0.000000,0.000000,0.000000,0.000000);//Position
}
float3 GetMaterialWorldPositionOffset(FMaterialVertexParameters Parameters)
{
	return MaterialFloat3(0.00000000,0.00000000,0.00000000);;
}
void CalcPixelMaterialInputs(in out FMaterialPixelParameters Parameters, in out FPixelMaterialInputs PixelMaterialInputs)
{
	float3 WorldNormalCopy = Parameters.WorldNormal;

	// Initial calculations (required for Normal)
	MaterialFloat2 Local0 = Parameters.TexCoords[0].xy;
	MaterialFloat2 Local1 = (DERIV_BASE_VALUE(Local0) * ((MaterialFloat2)Material.PreshaderBuffer[0].x));
	MaterialFloat Local2 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local1), 4);
	MaterialFloat4 Local3 = UnpackNormalMap(Texture2DSampleBias(Material_Texture2D_0,samplerMaterial_Texture2D_0,DERIV_BASE_VALUE(Local1),View.MaterialTextureMipBias));
	MaterialFloat Local4 = MaterialStoreTexSample(Parameters, Local3, 4);
	MaterialFloat3 Local5 = (Local3.rgb * Material.PreshaderBuffer[0].yzw);
	MaterialFloat Local6 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local0), 3);
	MaterialFloat4 Local7 = UnpackNormalMap(Texture2DSampleBias(Material_Texture2D_1,samplerMaterial_Texture2D_1,DERIV_BASE_VALUE(Local0),View.MaterialTextureMipBias));
	MaterialFloat Local8 = MaterialStoreTexSample(Parameters, Local7, 3);
	MaterialFloat3 Local9 = (Local5 + Local7.rgb);
	MaterialFloat2 Local10 = (DERIV_BASE_VALUE(Local0) * ((MaterialFloat2)Material.PreshaderBuffer[1].x));
	MaterialFloat Local11 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local10), 7);
	MaterialFloat4 Local12 = UnpackNormalMap(Texture2DSampleBias(Material_Texture2D_2,samplerMaterial_Texture2D_2,DERIV_BASE_VALUE(Local10),View.MaterialTextureMipBias));
	MaterialFloat Local13 = MaterialStoreTexSample(Parameters, Local12, 7);
	MaterialFloat3 Local14 = (Local12.rgb * Material.PreshaderBuffer[1].yzw);
	MaterialFloat3 Local15 = (Local14 + Local7.rgb);
	MaterialFloat Local16 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local0), 1);
	MaterialFloat4 Local17 = ProcessMaterialColorTextureLookup(Texture2DSampleBias(Material_Texture2D_3,samplerMaterial_Texture2D_3,DERIV_BASE_VALUE(Local0),View.MaterialTextureMipBias));
	MaterialFloat Local18 = MaterialStoreTexSample(Parameters, Local17, 1);
	MaterialFloat Local19 = lerp(0.00000000,Local17.a,Material.PreshaderBuffer[2].x);
	MaterialFloat3 Local20 = lerp(Local9,Local15,Local19);
	MaterialFloat3 Local21 = lerp(Local20,MaterialFloat3(0.00000000,0.00000000,1.00000000).rgb,Material.PreshaderBuffer[2].y);
	MaterialFloat Local22 = PositiveClampedPow(Parameters.TangentToWorld[2].b,Material.PreshaderBuffer[2].z);
	MaterialFloat Local23 = lerp(0.00000000,Material.PreshaderBuffer[2].w,Local22);
	MaterialFloat Local24 = saturate(Local23);
	FWSVector3 Local25 = GetWorldPosition(Parameters);
	FWSVector3 Local26 = MakeWSVector(WSGetX(DERIV_BASE_VALUE(Local25)), WSGetY(DERIV_BASE_VALUE(Local25)), WSGetZ(DERIV_BASE_VALUE(Local25)));
	FWSVector2 Local27 = MakeWSVector(WSGetX(DERIV_BASE_VALUE(Local26)), WSGetY(DERIV_BASE_VALUE(Local26)));
	MaterialFloat4 Local28 = MaterialCollection0.Vectors[1];
	FWSVector2 Local29 = WSSubtract(DERIV_BASE_VALUE(Local27), Local28.rgba.rg);
	MaterialFloat4 Local30 = MaterialCollection0.Vectors[0];
	MaterialFloat Local31 = (Local30.r / 2.00000000);
	FWSVector2 Local32 = WSAdd(DERIV_BASE_VALUE(Local29), ((MaterialFloat2)Local31));
	FWSVector2 Local33 = WSDivide(DERIV_BASE_VALUE(Local32), ((MaterialFloat2)Local30.r));
	FWSVector2 Local34 = WSAdd(MaterialFloat2(-0.50000000,-0.50000000), DERIV_BASE_VALUE(Local33));
	FWSScalar Local35 = WSDot(DERIV_BASE_VALUE(Local34), WSPromote(MaterialFloat2(cos(-1.57079637),1.00000000)));
	FWSScalar Local36 = WSDot(DERIV_BASE_VALUE(Local34), WSPromote(MaterialFloat2(sin(-1.57079637),cos(-1.57079637))));
	FWSVector2 Local37 = MakeWSVector(WSPromote(DERIV_BASE_VALUE(Local35)),WSPromote(DERIV_BASE_VALUE(Local36)));
	FWSVector2 Local38 = WSAdd(MaterialFloat2(0.50000000,0.50000000).rg, DERIV_BASE_VALUE(Local37));
	MaterialFloat2 Local39 = WSApplyAddressMode(DERIV_BASE_VALUE(Local38), LWCADDRESSMODE_CLAMP, LWCADDRESSMODE_CLAMP);
	MaterialFloat Local40 = MaterialStoreTexCoordScale(Parameters, Local39, 10);
	MaterialFloat4 Local41 = ProcessMaterialLinearColorTextureLookup(Texture2DSampleBias(Material_Texture2D_4,samplerMaterial_Texture2D_4,Local39,View.MaterialTextureMipBias));
	MaterialFloat Local42 = MaterialStoreTexSample(Parameters, Local41, 10);
	MaterialFloat Local43 = lerp(Material.PreshaderBuffer[3].y,Material.PreshaderBuffer[3].x,Local41.r);
	MaterialFloat Local44 = saturate(Local43);
	MaterialFloat Local45 = lerp(0.00000000,Local24,Local44.r);
	MaterialFloat3 Local46 = lerp(Local20,Local21,Local45);
	MaterialFloat Local47 = (Local46.b + 1.00000000);
	MaterialFloat4 Local48 = (MaterialFloat4(MaterialFloat3(MaterialFloat2(View.GameTime,View.GameTime),View.GameTime),View.GameTime) * MaterialFloat4(2.00000000,2.00000000,2.50000000,3.00000000).rgba);
	MaterialFloat4 Local49 = (Local48 + MaterialFloat4(0.00000000,0.25000000,0.50000000,0.75000000).rgba);
	MaterialFloat4 Local50 = (Local49 * ((MaterialFloat4)1.50000000));
	MaterialFloat4 Local51 = frac(Local50);
	MaterialFloat Local52 = DERIV_BASE_VALUE(Local51).r;
	FWSVector3 Local53 = WSMultiply(DERIV_BASE_VALUE(Local26), ((MaterialFloat3)Material.PreshaderBuffer[3].z));
	FWSVector2 Local54 = MakeWSVector(WSGetX(DERIV_BASE_VALUE(Local53)), WSGetY(DERIV_BASE_VALUE(Local53)));
	MaterialFloat Local55 = (View.GameTime * 0.10000000);
	MaterialFloat Local56 = (Local55 + 0.65714300);
	MaterialFloat Local57 = (View.GameTime * -0.05000000);
	MaterialFloat Local58 = (Local57 + 0.82286298);
	FWSVector2 Local59 = WSAdd(DERIV_BASE_VALUE(Local54), MaterialFloat2(Local56,Local58));
	FWSVector2 Local60 = WSMultiply(DERIV_BASE_VALUE(Local59), ((MaterialFloat2)0.80000001));
	MaterialFloat2 Local61 = WSApplyAddressMode(DERIV_BASE_VALUE(Local60), LWCADDRESSMODE_WRAP, LWCADDRESSMODE_WRAP);
	MaterialFloat Local62 = MaterialStoreTexCoordScale(Parameters, Local61, 9);
	MaterialFloat4 Local63 = ProcessMaterialLinearColorTextureLookup(Texture2DSampleBias(Material_Texture2D_5,samplerMaterial_Texture2D_5,Local61,View.MaterialTextureMipBias));
	MaterialFloat Local64 = MaterialStoreTexSample(Parameters, Local63, 9);
	MaterialFloat Local65 = (DERIV_BASE_VALUE(Local52) + Local63.a);
	MaterialFloat Local66 = frac(Local65);
	MaterialFloat Local67 = (Material.PreshaderBuffer[3].w - Local66);
	MaterialFloat Local68 = saturate(Local67);
	MaterialFloat Local69 = (Local66 - 1.00000000);
	MaterialFloat Local70 = (Local69 + Local63.r);
	MaterialFloat Local71 = (Local70 * 20.00000000);
	MaterialFloat Local72 = max(Local71,0.00000000);
	MaterialFloat Local73 = min(Local72,5.00000000);
	MaterialFloat Local74 = (3.14159203 * Local73);
	MaterialFloat Local75 = (Local74 * 1.00000012);
	MaterialFloat Local76 = sin(Local75);
	MaterialFloat Local77 = (Local68 * Local76);
	MaterialFloat2 Local78 = (MaterialFloat2(Local63.g,Local63.b) * ((MaterialFloat2)4.00000000));
	MaterialFloat2 Local79 = (Local78 - ((MaterialFloat2)2.00000000));
	MaterialFloat2 Local80 = (((MaterialFloat2)Local77) * Local79);
	MaterialFloat2 Local81 = (Local80 * ((MaterialFloat2)0.50000000));
	MaterialFloat2 Local82 = (MaterialFloat3(Local81,1.00000000).rg * ((MaterialFloat2)Material.PreshaderBuffer[4].x));
	MaterialFloat Local83 = DERIV_BASE_VALUE(Local51).g;
	MaterialFloat Local84 = (Local55 + 0.36190501);
	MaterialFloat Local85 = (View.GameTime * 0.05000000);
	MaterialFloat Local86 = (Local85 + 5.61176109);
	FWSVector2 Local87 = WSAdd(DERIV_BASE_VALUE(Local54), MaterialFloat2(Local84,Local86));
	FWSVector2 Local88 = WSMultiply(DERIV_BASE_VALUE(Local87), ((MaterialFloat2)0.30000001));
	MaterialFloat2 Local89 = WSApplyAddressMode(DERIV_BASE_VALUE(Local88), LWCADDRESSMODE_WRAP, LWCADDRESSMODE_WRAP);
	MaterialFloat Local90 = MaterialStoreTexCoordScale(Parameters, Local89, 9);
	MaterialFloat4 Local91 = ProcessMaterialLinearColorTextureLookup(Texture2DSampleBias(Material_Texture2D_5,samplerMaterial_Texture2D_5,Local89,View.MaterialTextureMipBias));
	MaterialFloat Local92 = MaterialStoreTexSample(Parameters, Local91, 9);
	MaterialFloat Local93 = (DERIV_BASE_VALUE(Local83) + Local91.a);
	MaterialFloat Local94 = frac(Local93);
	MaterialFloat Local95 = (Material.PreshaderBuffer[4].y - Local94);
	MaterialFloat Local96 = saturate(Local95);
	MaterialFloat Local97 = (Local94 - 1.00000000);
	MaterialFloat Local98 = (Local97 + Local91.r);
	MaterialFloat Local99 = (Local98 * 20.00000000);
	MaterialFloat Local100 = max(Local99,0.00000000);
	MaterialFloat Local101 = min(Local100,5.00000000);
	MaterialFloat Local102 = (3.14159203 * Local101);
	MaterialFloat Local103 = (Local102 * 1.00000012);
	MaterialFloat Local104 = sin(Local103);
	MaterialFloat Local105 = (Local96 * Local104);
	MaterialFloat2 Local106 = (MaterialFloat2(Local91.g,Local91.b) * ((MaterialFloat2)4.00000000));
	MaterialFloat2 Local107 = (Local106 - ((MaterialFloat2)2.00000000));
	MaterialFloat2 Local108 = (((MaterialFloat2)Local105) * Local107);
	MaterialFloat2 Local109 = (Local108 * ((MaterialFloat2)0.50000000));
	MaterialFloat2 Local110 = (MaterialFloat3(Local109,1.00000000).rg * ((MaterialFloat2)Material.PreshaderBuffer[4].z));
	MaterialFloat2 Local111 = (Local82 + Local110);
	MaterialFloat Local112 = DERIV_BASE_VALUE(Local51).b;
	MaterialFloat Local113 = (View.GameTime * 0.13809501);
	MaterialFloat Local114 = (Local113 + 1.43334496);
	MaterialFloat Local115 = (View.GameTime * -0.22619000);
	MaterialFloat Local116 = (Local115 + 1.25228095);
	FWSVector2 Local117 = WSAdd(DERIV_BASE_VALUE(Local54), MaterialFloat2(Local114,Local116));
	MaterialFloat2 Local118 = WSApplyAddressMode(DERIV_BASE_VALUE(Local117), LWCADDRESSMODE_WRAP, LWCADDRESSMODE_WRAP);
	MaterialFloat Local119 = MaterialStoreTexCoordScale(Parameters, Local118, 9);
	MaterialFloat4 Local120 = ProcessMaterialLinearColorTextureLookup(Texture2DSampleBias(Material_Texture2D_5,samplerMaterial_Texture2D_5,Local118,View.MaterialTextureMipBias));
	MaterialFloat Local121 = MaterialStoreTexSample(Parameters, Local120, 9);
	MaterialFloat Local122 = (DERIV_BASE_VALUE(Local112) + Local120.a);
	MaterialFloat Local123 = frac(Local122);
	MaterialFloat Local124 = (Material.PreshaderBuffer[4].w - Local123);
	MaterialFloat Local125 = saturate(Local124);
	MaterialFloat Local126 = (Local123 - 1.00000000);
	MaterialFloat Local127 = (Local126 + Local120.r);
	MaterialFloat Local128 = (Local127 * 20.00000000);
	MaterialFloat Local129 = max(Local128,0.00000000);
	MaterialFloat Local130 = min(Local129,5.00000000);
	MaterialFloat Local131 = (3.14159203 * Local130);
	MaterialFloat Local132 = (Local131 * 1.00000012);
	MaterialFloat Local133 = sin(Local132);
	MaterialFloat Local134 = (Local125 * Local133);
	MaterialFloat2 Local135 = (MaterialFloat2(Local120.g,Local120.b) * ((MaterialFloat2)4.00000000));
	MaterialFloat2 Local136 = (Local135 - ((MaterialFloat2)2.00000000));
	MaterialFloat2 Local137 = (((MaterialFloat2)Local134) * Local136);
	MaterialFloat2 Local138 = (Local137 * ((MaterialFloat2)0.50000000));
	MaterialFloat2 Local139 = (MaterialFloat3(Local138,1.00000000).rg * ((MaterialFloat2)Material.PreshaderBuffer[5].x));
	MaterialFloat2 Local140 = (Local111 + Local139);
	MaterialFloat Local141 = DERIV_BASE_VALUE(Local51).a;
	MaterialFloat Local142 = (View.GameTime * -0.11904800);
	MaterialFloat Local143 = (Local142 + 2.80126190);
	MaterialFloat Local144 = (View.GameTime * -0.07381000);
	MaterialFloat Local145 = (Local144 + 11.37666225);
	FWSVector2 Local146 = WSAdd(DERIV_BASE_VALUE(Local54), MaterialFloat2(Local143,Local145));
	FWSVector2 Local147 = WSMultiply(DERIV_BASE_VALUE(Local146), ((MaterialFloat2)1.25000000));
	MaterialFloat2 Local148 = WSApplyAddressMode(DERIV_BASE_VALUE(Local147), LWCADDRESSMODE_WRAP, LWCADDRESSMODE_WRAP);
	MaterialFloat Local149 = MaterialStoreTexCoordScale(Parameters, Local148, 9);
	MaterialFloat4 Local150 = ProcessMaterialLinearColorTextureLookup(Texture2DSampleBias(Material_Texture2D_5,samplerMaterial_Texture2D_5,Local148,View.MaterialTextureMipBias));
	MaterialFloat Local151 = MaterialStoreTexSample(Parameters, Local150, 9);
	MaterialFloat Local152 = (DERIV_BASE_VALUE(Local141) + Local150.a);
	MaterialFloat Local153 = frac(Local152);
	MaterialFloat Local154 = (Material.PreshaderBuffer[5].y - Local153);
	MaterialFloat Local155 = saturate(Local154);
	MaterialFloat Local156 = (Local153 - 1.00000000);
	MaterialFloat Local157 = (Local156 + Local150.r);
	MaterialFloat Local158 = (Local157 * 20.00000000);
	MaterialFloat Local159 = max(Local158,0.00000000);
	MaterialFloat Local160 = min(Local159,5.00000000);
	MaterialFloat Local161 = (3.14159203 * Local160);
	MaterialFloat Local162 = (Local161 * 1.00000012);
	MaterialFloat Local163 = sin(Local162);
	MaterialFloat Local164 = (Local155 * Local163);
	MaterialFloat2 Local165 = (MaterialFloat2(Local150.g,Local150.b) * ((MaterialFloat2)4.00000000));
	MaterialFloat2 Local166 = (Local165 - ((MaterialFloat2)2.00000000));
	MaterialFloat2 Local167 = (((MaterialFloat2)Local164) * Local166);
	MaterialFloat2 Local168 = (Local167 * ((MaterialFloat2)0.50000000));
	MaterialFloat2 Local169 = (MaterialFloat3(Local168,1.00000000).rg * ((MaterialFloat2)Material.PreshaderBuffer[5].z));
	MaterialFloat2 Local170 = (Local140 + Local169);
	MaterialFloat4 Local171 = lerp(((MaterialFloat4)1.00000000),MaterialFloat4(MaterialFloat3(MaterialFloat2(MaterialFloat3(Local81,1.00000000).b,MaterialFloat3(Local109,1.00000000).b),MaterialFloat3(Local138,1.00000000).b),MaterialFloat3(Local168,1.00000000).b),Material.PreshaderBuffer[6]);
	MaterialFloat Local172 = (Local171.r * Local171.g);
	MaterialFloat Local173 = (Local172 * Local171.b);
	MaterialFloat Local174 = (Local173 * Local171.a);
	MaterialFloat3 Local175 = normalize(MaterialFloat3(Local170,Local174));
	MaterialFloat2 Local176 = (Local175.rg * ((MaterialFloat2)-1.00000000));
	MaterialFloat Local177 = dot(MaterialFloat3(Local46.rg,Local47),MaterialFloat3(Local176,Local175.b));
	MaterialFloat3 Local178 = (MaterialFloat3(Local46.rg,Local47) * ((MaterialFloat3)Local177));
	MaterialFloat3 Local179 = (((MaterialFloat3)Local47) * MaterialFloat3(Local176,Local175.b));
	MaterialFloat3 Local180 = (Local178 - Local179);
	MaterialFloat3 Local181 = lerp(Local46,Local180,Local45);
	FWSVector3 Local182 = WSMultiply(DERIV_BASE_VALUE(Local26), ((MaterialFloat3)Material.PreshaderBuffer[7].x));
	FWSVector2 Local183 = MakeWSVector(WSGetX(DERIV_BASE_VALUE(Local182)), WSGetY(DERIV_BASE_VALUE(Local182)));
	MaterialFloat2 Local184 = WSApplyAddressMode(DERIV_BASE_VALUE(Local183), LWCADDRESSMODE_WRAP, LWCADDRESSMODE_WRAP);
	MaterialFloat Local185 = MaterialStoreTexCoordScale(Parameters, Local184, 12);
	MaterialFloat4 Local186 = ProcessMaterialLinearGreyscaleTextureLookup(Texture2DSampleBias(Material_Texture2D_6,samplerMaterial_Texture2D_6,Local184,View.MaterialTextureMipBias));
	MaterialFloat Local187 = MaterialStoreTexSample(Parameters, Local186, 12);
	MaterialFloat Local188 = (Local186.r + 0.25000000);
	MaterialFloat Local189 = lerp(0.00000000,Local24,Local188);
	MaterialFloat Local190 = lerp(Material.PreshaderBuffer[7].y,0.00000000,Local44.r);
	MaterialFloat Local191 = lerp(0.00000000,Local189,Local190);
	MaterialFloat3 Local192 = lerp(Local181,MaterialFloat3(0.00000000,0.00000000,1.00000000),Local191);

	// The Normal is a special case as it might have its own expressions and also be used to calculate other inputs, so perform the assignment here
	PixelMaterialInputs.Normal = Local192;


#if TEMPLATE_USES_SUBSTRATE
	Parameters.SubstratePixelFootprint = SubstrateGetPixelFootprint(Parameters.WorldPosition_CamRelative, GetRoughnessFromNormalCurvature(Parameters));
	Parameters.SharedLocalBases = SubstrateInitialiseSharedLocalBases();
	Parameters.SubstrateTree = GetInitialisedSubstrateTree();
#if SUBSTRATE_USE_FULLYSIMPLIFIED_MATERIAL == 1
	Parameters.SharedLocalBasesFullySimplified = SubstrateInitialiseSharedLocalBases();
	Parameters.SubstrateTreeFullySimplified = GetInitialisedSubstrateTree();
#endif
#endif

	// Note that here MaterialNormal can be in world space or tangent space
	float3 MaterialNormal = GetMaterialNormal(Parameters, PixelMaterialInputs);

#if MATERIAL_TANGENTSPACENORMAL

#if FEATURE_LEVEL >= FEATURE_LEVEL_SM4
	// Mobile will rely on only the final normalize for performance
	MaterialNormal = normalize(MaterialNormal);
#endif

	// normalizing after the tangent space to world space conversion improves quality with sheared bases (UV layout to WS causes shrearing)
	// use full precision normalize to avoid overflows
	Parameters.WorldNormal = TransformTangentNormalToWorld(Parameters.TangentToWorld, MaterialNormal);

#else //MATERIAL_TANGENTSPACENORMAL

	Parameters.WorldNormal = normalize(MaterialNormal);

#endif //MATERIAL_TANGENTSPACENORMAL

#if MATERIAL_TANGENTSPACENORMAL || TWO_SIDED_WORLD_SPACE_SINGLELAYERWATER_NORMAL
	// flip the normal for backfaces being rendered with a two-sided material
	Parameters.WorldNormal *= Parameters.TwoSidedSign;
#endif

	Parameters.ReflectionVector = ReflectionAboutCustomWorldNormal(Parameters, Parameters.WorldNormal, false);

#if !PARTICLE_SPRITE_FACTORY
	Parameters.Particle.MotionBlurFade = 1.0f;
#endif // !PARTICLE_SPRITE_FACTORY

	// Now the rest of the inputs
	//WorldAligned texturing & others use normals & stuff that think Z is up
	Parameters.TangentToWorld[0] = Parameters.TangentToWorld[0].xzy;
	Parameters.TangentToWorld[1] = Parameters.TangentToWorld[1].xzy;
	Parameters.TangentToWorld[2] = Parameters.TangentToWorld[2].xzy;

	MaterialFloat3 Local193 = lerp(((MaterialFloat3)0.00000000),MaterialFloat3(0.00000000,0.00000000,0.00000000),Local191);
	MaterialFloat3 Local194 = lerp(Local193,Material.PreshaderBuffer[8].xyz,Material.PreshaderBuffer[7].z);
	MaterialFloat3 Local195 = (Material.PreshaderBuffer[9].xyz * Local17.rgb);
	MaterialFloat Local196 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local1), 5);
	MaterialFloat4 Local197 = ProcessMaterialColorTextureLookup(Texture2DSampleBias(Material_Texture2D_7,samplerMaterial_Texture2D_7,DERIV_BASE_VALUE(Local1),View.MaterialTextureMipBias));
	MaterialFloat Local198 = MaterialStoreTexSample(Parameters, Local197, 5);
	MaterialFloat3 Local199 = (((MaterialFloat3)0.50000000) + Local197.rgb);
	MaterialFloat3 Local200 = lerp(((MaterialFloat3)1.00000000),Local199,Material.PreshaderBuffer[9].w);
	MaterialFloat3 Local201 = (Local195 * Local200);
	MaterialFloat3 Local202 = saturate(Local201);
	MaterialFloat Local203 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local10), 6);
	MaterialFloat4 Local204 = ProcessMaterialColorTextureLookup(Texture2DSampleBias(Material_Texture2D_8,samplerMaterial_Texture2D_8,DERIV_BASE_VALUE(Local10),View.MaterialTextureMipBias));
	MaterialFloat Local205 = MaterialStoreTexSample(Parameters, Local204, 6);
	MaterialFloat3 Local206 = (((MaterialFloat3)0.50000000) + Local204.rgb);
	MaterialFloat3 Local207 = lerp(((MaterialFloat3)1.00000000),Local206,Material.PreshaderBuffer[10].x);
	MaterialFloat3 Local208 = (Local195 * Local207);
	MaterialFloat3 Local209 = saturate(Local208);
	MaterialFloat3 Local210 = lerp(Local202,Local209,Local19);
	MaterialFloat3 Local211 = (Local210 * ((MaterialFloat3)Material.PreshaderBuffer[10].y));
	MaterialFloat3 Local212 = lerp(Local210,Local211,Local45);
	MaterialFloat3 Local213 = lerp(Local210,Material.PreshaderBuffer[11].xyz,Local24);
	MaterialFloat3 Local214 = lerp(Local212,Local213,Local191);
	MaterialFloat Local215 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local0), 0);
	MaterialFloat4 Local216 = ProcessMaterialLinearColorTextureLookup(Texture2DSampleBias(Material_Texture2D_9,samplerMaterial_Texture2D_9,DERIV_BASE_VALUE(Local0),View.MaterialTextureMipBias));
	MaterialFloat Local217 = MaterialStoreTexSample(Parameters, Local216, 0);
	MaterialFloat Local218 = lerp(Local216.b,Material.PreshaderBuffer[11].w,Local191);
	MaterialFloat Local219 = (Local216.g - Material.PreshaderBuffer[12].x);
	MaterialFloat Local220 = lerp(Local216.g,Local219,Local45);
	MaterialFloat Local221 = lerp(Local220,Material.PreshaderBuffer[12].y,Local191);
	MaterialFloat Local222 = MaterialStoreTexCoordScale(Parameters, DERIV_BASE_VALUE(Local0), 8);
	MaterialFloat4 Local223 = Texture2DSampleBias(Material_Texture2D_10,samplerMaterial_Texture2D_10,DERIV_BASE_VALUE(Local0),View.MaterialTextureMipBias);
	MaterialFloat Local224 = MaterialStoreTexSample(Parameters, Local223, 8);
	MaterialFloat4 Local225 = Parameters.VertexColor;
	MaterialFloat Local226 = DERIV_BASE_VALUE(Local225).a;
	MaterialFloat Local227 = lerp(Material.PreshaderBuffer[12].w,Material.PreshaderBuffer[12].z,DERIV_BASE_VALUE(Local226));
	MaterialFloat Local228 = saturate(DERIV_BASE_VALUE(Local227));
	MaterialFloat Local229 = DERIV_BASE_VALUE(Local228).r;
	MaterialFloat Local230 = (Local223.r + DERIV_BASE_VALUE(Local229));
	MaterialFloat Local231 = lerp(Local230,1.00000000,Local191);
	MaterialFloat Local261 = lerp(Local216.r,1.00000000,Local191);

	PixelMaterialInputs.EmissiveColor = Local194;
	PixelMaterialInputs.Opacity = 1.00000000;
	PixelMaterialInputs.OpacityMask = Local231;
	PixelMaterialInputs.BaseColor = Local214;
	PixelMaterialInputs.Metallic = Local218;
	PixelMaterialInputs.Specular = 0.50000000;
	PixelMaterialInputs.Roughness = Local221;
	PixelMaterialInputs.Anisotropy = 0.00000000;
	PixelMaterialInputs.Normal = Local192;
	PixelMaterialInputs.Tangent = MaterialFloat3(1.00000000,0.00000000,0.00000000);
	PixelMaterialInputs.Subsurface = 0;
	PixelMaterialInputs.AmbientOcclusion = Local261;
	PixelMaterialInputs.Refraction = 0;
	PixelMaterialInputs.PixelDepthOffset = 0.00000000;
	PixelMaterialInputs.ShadingModel = 1;
	PixelMaterialInputs.FrontMaterial = GetInitialisedSubstrateData();
	PixelMaterialInputs.SurfaceThickness = 0.01000000;
	PixelMaterialInputs.Displacement = 0.50000000;


#if MATERIAL_USES_ANISOTROPY
	Parameters.WorldTangent = CalculateAnisotropyTangent(Parameters, PixelMaterialInputs);
#else
	Parameters.WorldTangent = 0;
#endif
}

#define UnityObjectToWorldDir TransformObjectToWorld

void SetupCommonData( int Parameters_PrimitiveId )
{
	View_MaterialTextureBilinearWrapedSampler = SamplerState_Linear_Repeat;
	View_MaterialTextureBilinearClampedSampler = SamplerState_Linear_Clamp;

	Material_Wrap_WorldGroupSettings = SamplerState_Linear_Repeat;
	Material_Clamp_WorldGroupSettings = SamplerState_Linear_Clamp;

	#ifdef FULLSCREEN_SHADERGRAPH
		View.GameTime = View.RealTime = -_Time.y;// _Time is (t/20, t, t*2, t*3)
	#else
		View.GameTime = View.RealTime = _Time.y;// _Time is (t/20, t, t*2, t*3)
	#endif
	
	View.PrevFrameGameTime = View.GameTime - unity_DeltaTime.x;//(dt, 1/dt, smoothDt, 1/smoothDt)
	View.PrevFrameRealTime = View.RealTime;
	View.DeltaTime = unity_DeltaTime.x;
	View.MaterialTextureMipBias = 0.0;
	View.TemporalAAParams = float4( 0, 0, 0, 0 );
	View.ViewRectMin = float2( 0, 0 );
	View.ViewSizeAndInvSize = View_BufferSizeAndInvSize;
	View.ResolutionFractionAndInv = float2( View_BufferSizeAndInvSize.x / View_BufferSizeAndInvSize.y, 1.0 / ( View_BufferSizeAndInvSize.x / View_BufferSizeAndInvSize.y ));
	View.MaterialTextureDerivativeMultiply = 1.0f;
	View.StateFrameIndexMod8 = 0;
	View.FrameNumber = (int)_Time.y;
	View.FieldOfViewWideAngles = float2( PI * 0.42f, PI * 0.42f );//75degrees, default unity
	View.RuntimeVirtualTextureMipLevel = float4( 0, 0, 0, 0 );
	View.PreExposure = 1;
    View.OneOverPreExposure = 1;
	View.BufferBilinearUVMinMax = float4(
		View_BufferSizeAndInvSize.z * ( 0 + 0.5 ),//EffectiveViewRect.Min.X
		View_BufferSizeAndInvSize.w * ( 0 + 0.5 ),//EffectiveViewRect.Min.Y
		View_BufferSizeAndInvSize.z * ( View_BufferSizeAndInvSize.x - 0.5 ),//EffectiveViewRect.Max.X
		View_BufferSizeAndInvSize.w * ( View_BufferSizeAndInvSize.y - 0.5 ) );//EffectiveViewRect.Max.Y

	for( int i2 = 0; i2 < 40; i2++ )
		View.PrimitiveSceneData[ i2 ] = float4( 0, 0, 0, 0 );

	float4x4 LocalToWorld = transpose( UNITY_MATRIX_M );
    if (TTWL != 0)
		LocalToWorld[3] = float4(ToUnrealPos(LocalToWorld[3]), LocalToWorld[3].w);
	float4x4 WorldToLocal = transpose( UNITY_MATRIX_I_M );
	float4x4 ViewMatrix = transpose( UNITY_MATRIX_V );
	float4x4 InverseViewMatrix = transpose( UNITY_MATRIX_I_V );
	float4x4 ViewProjectionMatrix = transpose( UNITY_MATRIX_VP );
	uint PrimitiveBaseOffset = Parameters_PrimitiveId * PRIMITIVE_SCENE_DATA_STRIDE;
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 0 ] = LocalToWorld[ 0 ];//LocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 1 ] = LocalToWorld[ 1 ];//LocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 2 ] = LocalToWorld[ 2 ];//LocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 3 ] = LocalToWorld[ 3 ];//LocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 5 ] = float4( ToUnrealPos( SHADERGRAPH_OBJECT_POSITION ), 100.0 );//ObjectWorldPosition
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 6 ] = WorldToLocal[ 0 ];//WorldToLocal
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 7 ] = WorldToLocal[ 1 ];//WorldToLocal
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 8 ] = WorldToLocal[ 2 ];//WorldToLocal
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 9 ] = WorldToLocal[ 3 ];//WorldToLocal
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 10 ] = LocalToWorld[ 0 ];//PreviousLocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 11 ] = LocalToWorld[ 1 ];//PreviousLocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 12 ] = LocalToWorld[ 2 ];//PreviousLocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 13 ] = LocalToWorld[ 3 ];//PreviousLocalToWorld
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 18 ] = float4( ToUnrealPos( SHADERGRAPH_OBJECT_POSITION ), 0 );//ActorWorldPosition
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 19 ] = LocalObjectBoundsMax - LocalObjectBoundsMin;//ObjectBounds
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 21 ] = mul( LocalToWorld, float3( 1, 0, 0 ) );
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 23 ] = LocalObjectBoundsMin;//LocalObjectBoundsMin 
	View.PrimitiveSceneData[ PrimitiveBaseOffset + 24 ] = LocalObjectBoundsMax;//LocalObjectBoundsMax

#ifdef UE5
	ResolvedView.WorldCameraOrigin = LWCPromote( ToUnrealPos( _WorldSpaceCameraPos.xyz ) );
	ResolvedView.PreViewTranslation = LWCPromote( float3( 0, 0, 0 ) );
	ResolvedView.WorldViewOrigin = LWCPromote( float3( 0, 0, 0 ) );
#else
	ResolvedView.WorldCameraOrigin = ToUnrealPos( _WorldSpaceCameraPos.xyz );
	ResolvedView.PreViewTranslation = float3( 0, 0, 0 );
	ResolvedView.WorldViewOrigin = float3( 0, 0, 0 );
#endif
	ResolvedView.PrevWorldCameraOrigin = ResolvedView.WorldCameraOrigin;
	ResolvedView.ScreenPositionScaleBias = float4( 1, 1, 0, 0 );
	ResolvedView.TranslatedWorldToView		 = ViewMatrix;
	ResolvedView.TranslatedWorldToCameraView = ViewMatrix;
	ResolvedView.TranslatedWorldToClip		 = ViewProjectionMatrix;
	ResolvedView.ViewToTranslatedWorld		 = InverseViewMatrix;
	ResolvedView.PrevViewToTranslatedWorld = ResolvedView.ViewToTranslatedWorld;
	ResolvedView.CameraViewToTranslatedWorld = InverseViewMatrix;
    ResolvedView.PrevCameraViewToTranslatedWorld = ResolvedView.CameraViewToTranslatedWorld;
	ResolvedView.BufferBilinearUVMinMax = View.BufferBilinearUVMinMax;
	Primitive.WorldToLocal = WorldToLocal;
	Primitive.LocalToWorld = LocalToWorld;
}
#define VS_USES_UNREAL_SPACE 1
float3 PrepareAndGetWPO( float4 VertexColor, float3 UnrealWorldPos, float3 UnrealNormal, float4 InTangent,
						 float4 UV0, float4 UV1 )
{
	InitializeExpressions();
	Initialize_MaterialCollection0();

	FMaterialVertexParameters Parameters = (FMaterialVertexParameters)0;

	float3 InWorldNormal = UnrealNormal;
	float4 tangentWorld = InTangent;
	tangentWorld.xyz = normalize( tangentWorld.xyz );
	//float3x3 tangentToWorld = CreateTangentToWorldPerVertex( InWorldNormal, tangentWorld.xyz, tangentWorld.w );
	Parameters.TangentToWorld = float3x3( normalize( cross( InWorldNormal, tangentWorld.xyz ) * tangentWorld.w ), tangentWorld.xyz, InWorldNormal );

	
	#ifdef VS_USES_UNREAL_SPACE
		UnrealWorldPos = ToUnrealPos( UnrealWorldPos );
	#endif
	Parameters.WorldPosition = UnrealWorldPos;
	#ifdef VS_USES_UNREAL_SPACE
		Parameters.TangentToWorld[ 0 ] = Parameters.TangentToWorld[ 0 ].xzy;
		Parameters.TangentToWorld[ 1 ] = Parameters.TangentToWorld[ 1 ].xzy;
		Parameters.TangentToWorld[ 2 ] = Parameters.TangentToWorld[ 2 ].xzy;//WorldAligned texturing uses normals that think Z is up
	#endif

	Parameters.VertexColor = VertexColor;

#if NUM_MATERIAL_TEXCOORDS_VERTEX > 0			
	Parameters.TexCoords[ 0 ] = float2( UV0.x, UV0.y );
#endif
#if NUM_MATERIAL_TEXCOORDS_VERTEX > 1
	Parameters.TexCoords[ 1 ] = float2( UV1.x, UV1.y );
#endif
#if NUM_MATERIAL_TEXCOORDS_VERTEX > 2
	for( int i = 2; i < NUM_TEX_COORD_INTERPOLATORS; i++ )
	{
		Parameters.TexCoords[ i ] = float2( UV0.x, UV0.y );
	}
#endif

	Parameters.PrimitiveId = 0;

	SetupCommonData( Parameters.PrimitiveId );

#ifdef UE5
	Parameters.PrevFrameLocalToWorld = MakeLWCMatrix( float3( 0, 0, 0 ), Primitive.LocalToWorld );
#else
	Parameters.PrevFrameLocalToWorld = Primitive.LocalToWorld;
#endif
	
	float3 Offset = float3( 0, 0, 0 );
	Offset = GetMaterialWorldPositionOffset( Parameters );
	#ifdef VS_USES_UNREAL_SPACE
		//Convert from unreal units to unity
		Offset /= float3( 100, 100, 100 );
		Offset = Offset.xzy;
	#endif
	return Offset;
}

void SurfaceReplacement( Input In, out SurfaceOutputStandard o )
{
	InitializeExpressions();
	Initialize_MaterialCollection0();


	float3 Z3 = float3( 0, 0, 0 );
	float4 Z4 = float4( 0, 0, 0, 0 );

	float3 UnrealWorldPos = float3( In.worldPos.x, In.worldPos.y, In.worldPos.z );

	float3 UnrealNormal = In.normal2;	

	FMaterialPixelParameters Parameters = (FMaterialPixelParameters)0;
#if NUM_TEX_COORD_INTERPOLATORS > 0
    #ifdef FULLSCREEN_SHADERGRAPH
		Parameters.TexCoords[ 0 ] = float2( In.uv_MainTex.x, In.uv_MainTex.y );
	#else
		Parameters.TexCoords[ 0 ] = float2( In.uv_MainTex.x, 1.0 - In.uv_MainTex.y );
	#endif
#endif
#if NUM_TEX_COORD_INTERPOLATORS > 1
	Parameters.TexCoords[ 1 ] = float2( In.uv2_Material_Texture2D_0.x, 1.0 - In.uv2_Material_Texture2D_0.y );
#endif
#if NUM_TEX_COORD_INTERPOLATORS > 2
	for( int i = 2; i < NUM_TEX_COORD_INTERPOLATORS; i++ )
	{
		Parameters.TexCoords[ i ] = float2( In.uv_MainTex.x, 1.0 - In.uv_MainTex.y );
	}
#endif
	Parameters.PostProcessUV = In.uv_MainTex;
	Parameters.VertexColor = In.color;
	Parameters.WorldNormal = UnrealNormal;
	Parameters.ReflectionVector = half3( 0, 0, 1 );
	//Parameters.CameraVector = normalize( _WorldSpaceCameraPos.xyz - UnrealWorldPos.xyz );
	//Parameters.CameraVector = mul( ( float3x3 )unity_CameraToWorld, float3( 0, 0, 1 ) ) * -1;	
	float3 CameraDirection = (-1 * mul((float3x3)UNITY_MATRIX_M, transpose(mul(UNITY_MATRIX_I_M, UNITY_MATRIX_I_V)) [2].xyz));//From ShaderGraph
	Parameters.CameraVector = CameraDirection;
	Parameters.LightVector = half3( 0, 0, 0 );
	float4 screenpos = In.screenPos;
	screenpos /= screenpos.w;
	Parameters.SvPosition = screenpos;
	Parameters.ScreenPosition = Parameters.SvPosition;

	Parameters.UnMirrored = 1;

	Parameters.TwoSidedSign = 1;


	float3 InWorldNormal = UnrealNormal;	
	float4 tangentWorld = In.tangent;
	tangentWorld.xyz = normalize( tangentWorld.xyz );
	//float3x3 tangentToWorld = CreateTangentToWorldPerVertex( InWorldNormal, tangentWorld.xyz, tangentWorld.w );
	Parameters.TangentToWorld = float3x3( normalize( cross( InWorldNormal, tangentWorld.xyz ) * tangentWorld.w ), tangentWorld.xyz, InWorldNormal );

	//WorldAlignedTexturing in UE relies on the fact that coords there are 100x larger, prepare values for that
	//but watch out for any computation that might get skewed as a side effect
    if (TTWL != 0)
		UnrealWorldPos = ToUnrealPos( UnrealWorldPos );
	
	Parameters.AbsoluteWorldPosition = UnrealWorldPos;
	Parameters.WorldPosition_CamRelative = UnrealWorldPos;
	Parameters.WorldPosition_NoOffsets = UnrealWorldPos;

	Parameters.WorldPosition_NoOffsets_CamRelative = Parameters.WorldPosition_CamRelative;
	Parameters.LightingPositionOffset = float3( 0, 0, 0 );

	Parameters.AOMaterialMask = 0;

	Parameters.Particle.RelativeTime = 0;
	Parameters.Particle.MotionBlurFade;
	Parameters.Particle.Random = 0;
	Parameters.Particle.Velocity = half4( 1, 1, 1, 1 );
	Parameters.Particle.Color = half4( 1, 1, 1, 1 );
	Parameters.Particle.TranslatedWorldPositionAndSize = float4( UnrealWorldPos, 0 );
	Parameters.Particle.MacroUV = half4( 0, 0, 1, 1 );
	Parameters.Particle.DynamicParameter = half4( 0, 0, 0, 0 );
	Parameters.Particle.LocalToWorld = float4x4( Z4, Z4, Z4, Z4 );
	Parameters.Particle.Size = float2( 1, 1 );
	Parameters.Particle.SubUVCoords[ 0 ] = Parameters.Particle.SubUVCoords[ 1 ] = float2( 0, 0 );
	Parameters.Particle.SubUVLerp = 0.0;
	Parameters.TexCoordScalesParams = float2( 0, 0 );
	Parameters.PrimitiveId = 0;
	Parameters.VirtualTextureFeedback = 0;

	FPixelMaterialInputs PixelMaterialInputs = (FPixelMaterialInputs)0;
	PixelMaterialInputs.Normal = float3( 0, 0, 1 );
	PixelMaterialInputs.ShadingModel = 0;
	//PixelMaterialInputs.FrontMaterial = GetStrataUnlitBSDF( float3( 0, 0, 0 ), float3( 0, 0, 0 ) );

	SetupCommonData( Parameters.PrimitiveId );
	//CustomizedUVs
	#if NUM_TEX_COORD_INTERPOLATORS > 0 && HAS_CUSTOMIZED_UVS
		float2 OutTexCoords[ NUM_TEX_COORD_INTERPOLATORS ];
		//Prevent uninitialized reads
		for( int i = 0; i < NUM_TEX_COORD_INTERPOLATORS; i++ )
		{
			OutTexCoords[ i ] = float2( 0, 0 );
		}
		GetMaterialCustomizedUVs( Parameters, OutTexCoords );
		for( int i = 0; i < NUM_TEX_COORD_INTERPOLATORS; i++ )
		{
			Parameters.TexCoords[ i ] = OutTexCoords[ i ];
		}
	#endif
	//<-
	CalcPixelMaterialInputs( Parameters, PixelMaterialInputs );

	#define HAS_WORLDSPACE_NORMAL 0
	#if HAS_WORLDSPACE_NORMAL
		PixelMaterialInputs.Normal = mul( PixelMaterialInputs.Normal, (MaterialFloat3x3)( transpose( Parameters.TangentToWorld ) ) );
	#endif

	o.Albedo = PixelMaterialInputs.BaseColor.rgb;
	o.Alpha = PixelMaterialInputs.Opacity;
	if( PixelMaterialInputs.OpacityMask < 0.333 ) discard;
	//o.Alpha = PixelMaterialInputs.OpacityMask;

	o.Metallic = PixelMaterialInputs.Metallic;
	o.Smoothness = 1.0 - clamp(PixelMaterialInputs.Roughness, 0, 1);
	o.Normal = normalize( PixelMaterialInputs.Normal );
	o.Emission = PixelMaterialInputs.EmissiveColor.rgb;
	o.Occlusion = PixelMaterialInputs.AmbientOcclusion;
}