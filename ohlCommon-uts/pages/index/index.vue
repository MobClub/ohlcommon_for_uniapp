<template>
	<view class="content">
		<text>"OHLCommon"</text>
		<button type="primary" plain="true" @click="submitPrivacyGrantResult()">点击同意隐私协议</button>
		<button type="primary" plain="true" @click="unSubmitPrivacyGrantResult()">点击拒绝隐私协议</button>
	</view>
</template>

<script>
	import { mobSDKsubmitPolicyGrantResult } from "@/uni_modules/ohlcommon-uts";
	export default {
		data() {
			return {
		
			}
		},
		onLoad() {

		},
		methods: {
			submitPrivacyGrantResult() {
				mobSDKsubmitPolicyGrantResult(true)
			},
			unSubmitPrivacyGrantResult(){
				mobSDKsubmitPolicyGrantResult(false)
			}
		}
	}
</script>

<style>
	.content {
		display: flex;
		flex-direction: column;
		align-items: center;
		justify-content: center;
	}

	.logo {
		height: 200rpx;
		width: 200rpx;
		margin-top: 200rpx;
		margin-left: auto;
		margin-right: auto;
		margin-bottom: 50rpx;
	}

	.text-area {
		display: flex;
		justify-content: center;
	}

	.title {
		font-size: 36rpx;
		color: #8f8f94;
	}
</style>