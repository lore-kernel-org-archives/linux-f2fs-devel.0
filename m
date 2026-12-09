Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407B2606A334
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eYut9lrX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=I9k8zGy9;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YRYDKWKw;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vknO+VmC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=k+LDe0ElHe/PHA85W6QOfgjHNlBJ+7kYgLFG1SK+t1k=; b=eYut9lrX3byxkOUqlPdJ/q4CYN
	Fw35y/RN5qle83HfwdsK0zgKKJ1vUGcA+qBPgTAu5pKeX3Q9wyPRGmh0JT6S6x2ztOQBRdBNG5wps
	QGqHQxBQREbr9z3CTYKiJfPfJJ8cQJi5cEpqa9X64kTjO8B2FZLouLQ34me1oqi0fuwI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbKxd-000000003DL-2mKq;
	Wed, 09 Dec 2026 16:56:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <daeho43@gmail.com>) id 1xbKxc-000000003DE-3VK2
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 16:56:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Cc:To:
 Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fNicPOBwDBx8N7smZUattRlWMQeXypHhYkINXMCj3DY=; b=I9k8zGy9u1WCJzjtSHompk2bnj
 mj6k0f9S5ARxcYsi8xvgO2i7VFxo3I+fTsmnF66t6Ty+T6svTWvx0ugxJEXyJc444k4jXLlTmiFnc
 61VCNE2dZ6Wl564Hg6HSTE4yjADOnLwFcR99QcBWNgaCSwAv9ytBe4fUWlanfhF7gXKY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From
 :In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fNicPOBwDBx8N7smZUattRlWMQeXypHhYkINXMCj3DY=; b=YRYDKWKwFVoP9dX6RfF50t3zZt
 OxO27BP0fvklRo65g1ZYNCdqf9JBLQoVblKtXq4tDMYgxpx3qOab7UW3zjXp0mq+TwT7FhJUxpBLs
 wrlUjY73INsOp1f+HkTJigyZ5UJ9lXPUf3E161uds1HmoyGNehz1/Z2FQSVMOhMZP0to=;
Received: from mail-lj1-f172.google.com ([209.85.208.172])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbKxb-000000001HO-1mMu
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 16:56:08 +0000
Received: by mail-lj1-f172.google.com with SMTP id
 38308e7fff4ca-3b035644debso11495611fa.3
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 08:56:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796835361; cv=none;
 d=google.com; s=arc-20260327;
 b=V+MQhwXJKvyEgF9fUtqIpj9l0EoyVP85LFTlkiL6pf6VBdsOZZu5jlViB0wgZLr2ro
 nRPvKJq2brEwQISkI/zN4yxYIF/cvugUKXib4voXf4tW0DG2uHxvapfj3F8M/hDDgpL0
 6oUNHfYIuAnCUMm0PiWHpYb3zb2LR/lR6o5WBjPPjbEEa41ZTgbqyBZPMfBEb+bxpybh
 tGueUANgIyKl1aB1mg/YJali6Io9vKlmfdN2YrDvxD3P05mnsYJt2hm8DjI0sapS0Dft
 kPFkQYUXNBnLnKn69qY3LvHK13Xff0jxDh0x0WkYToDjNQM3la26Ar2247ara03rBF1O
 mesg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=fNicPOBwDBx8N7smZUattRlWMQeXypHhYkINXMCj3DY=;
 fh=+WRETItjhVstFxxZQXtToDMdJUxv1bQ3VstNWCs9Sqg=;
 b=h7/qlXMuo7xPB79BjiyHvhWgldgB60EUm1xuiWmdTXRJ67YPNl1InQMJJAw7j+SAGA
 2TjzFCZ8ccueam9DzotSPD77ffPwmlTm0S0iU2ymP43xfow84uRPJNsFZFESt8X4PMTx
 zSQ/eetFEVsgyTVlFpW/3yIKqeYhl9WNyrEzOrySBAao0PMkqf0XcVcYXHum0dDnBaNu
 ZVA8PH51PYqeyDF9PdYY6NxkzSU8ns+gDehgRv6y3IRohSWLZjEmZyWNK/hcBW+5aivi
 je1ZBhL21tD8REOKEf2lGadl+efDCXOdT8+ihsr2z5hRG6FBK0Iaaoq++b9dGFo9DKBl
 Y37w==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796835361; x=1797440161; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fNicPOBwDBx8N7smZUattRlWMQeXypHhYkINXMCj3DY=;
 b=vknO+VmCFXBH/ECltvd67orN/nqdjLb3a5Bh5rbkvxOOIM2g2JrZgRanFItaQoMvzI
 wc8PZN09gmxPKPqcu9O8iI779k3MJgra8guD1o71f6WYnPrFZqTf0GXKiymlnJkvJntN
 S1FEVXC3u608ghUJ5/4i1ItLf+tlr2kzOrm6fJapTn2DvaHm1KCoo1H/XCBwqz9mClZB
 vt3AmyC6JKNnSqhWjeAGBlv8YeOj/98dALk1CMOnDWYTmxJix/We6U7uYldl2yf0OIYj
 qulejjEeKN4089VlRgT/VzE6dfBgGAuewo15/H7dLL/kJBKoIH/HK7TkK015ysvy4PcO
 LX/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796835361; x=1797440161;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fNicPOBwDBx8N7smZUattRlWMQeXypHhYkINXMCj3DY=;
 b=LgI8NwxIzhICT8RYxZjYw5211yMguYIOVTi++Zq6D5RbBqWYi2Vh/3kaPZkhudMAd3
 DyIDCuPSi2VB+nwkIdsZGPaVK5ZyoIqn/tSRZ9D5j4LATcLF3g2AMDv9vkrzV9RjWB4g
 WAd9F/h0EMXwFxmdhjED6HIZT1Imaq7aUcxakJgsfUWzSb+6lwn0CA8zNdy8NavxRGk9
 vVKUCxxY3CQK98cDUo/Uzi9YT9HRS9r3Kd66Y6gV1VZiBzmviAhgp0zhc2gHzrHSedzT
 PM8MerRkixHq4Yl6fyy4oeaEWUfNzZtEEUNRQJkiD5capI7c3F/bkMgHnL2ePgAH0IEL
 m9Bw==
X-Forwarded-Encrypted: i=1;
 AL+hErFPAQDIxKGtHDyDVdJe1m/ubuO6xGzDGHsCNE/LUukt+kz4MG79X4mT9tZTam9Vk4sHogL3X9H9uguA699qqdcO@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGCNR+PugYZyiVC6geMhYTy2D8dMvYy73JXJ2ulsMeF4YsklZ1Y
 /kyEvU8HOJk1iNwLQTPJGj7J0ljhtA7IyvAuoZi4afkdtiYEC6yUvw5peWaw8j0iNQo5kyFnW97
 bDVdoW7AQqR8FZYgFDL9U9H1x8j/DJGQe2LZU
X-Gm-Gg: AZFdTZefLLsghxL2bP3JdHqCdJB867As9Om3YebBGy2hAoZSzCrpOJBta0Z8Ixxe7Hx
 /sD6Mpkl8SLpVjS2zp8XwYAAXwrYTqvQRjYQO/SNmTpHEmnm2nOGJAIXfxc5gj9N8xYwptXgAcK
 VHp8AMtqMkPJ3UykX+nhl5icSH4CChAkKj0RNrO1qYRaJptjHBJ3m5ZZraPy1rhRbjIuu0h81DV
 HUFRcuZUMD8GjeVG92cCM1zEI29MOdVFypkBkW7KSS5wgp9JdsoA94T11dq4tVEyhpqCDTC8gPK
 CCimvyJNPtYNHHCpHmhPrrTasikYh4WYPXehuRdBWc4BghtxSsSx/iy73kHwUHwJ5J+SkAMt0a4
 zaGVe1/ERUz23eT/kDHWtj9njE1/6oqNCwb4Vspd5vTauaEW5S1VA17hGwbbTCbk6WZcqfhuVo4
 eC5xJF8UcWmxlVrEulAPsRB6B5dS8=
X-Received: by 2002:a05:6512:252b:b0:5c3:9e8c:3f92 with SMTP id
 2adb3069b0e04-5c3b4b7cc2dmr1055221e87.53.1796835360351; Wed, 09 Dec 2026
 08:56:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208085814.1779213-7-chao@kernel.org>
 <20261208085814.1779213-12-chao@kernel.org>
In-Reply-To: <20261208085814.1779213-12-chao@kernel.org>
From: Daeho Jeong <daeho43@gmail.com>
Date: Wed, 9 Dec 2026 08:55:47 -0800
X-Gm-Features: Aa3M54qOIvClYxXF9X1bsd_0ip9JVAs08fflqKTOIW12j6eTEphihnBsZVr0KtA
Message-ID: <CACOAw_wqQnrHiHomi7xEu+BHpj31XFqP3MdjAipfdh0aAGTONQ@mail.gmail.com>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xbKxb-000000001HO-1mMu
Subject: Re: [f2fs-dev] [PATCH v2 6/6] f2fs: atomic: fix to disallow
 shrinking atomic file via truncate
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: jaegeuk@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 Daeho Jeong <daehojeong@google.com>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCAxMjo1OeKAr0FNIENoYW8gWXUgdmlhIExpbnV4LWYyZnMt
ZGV2ZWwKPGxpbnV4LWYyZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2UubmV0PiB3cm90ZToKPgo+
IEZyb206IENoYW8gWXUgPGNoYW9Aa2VybmVsLm9yZz4KPgo+IEluIGYyZnNfc2V0YXR0cigpLCB0
cnVuY2F0aW5nIGFuIGF0b21pYyBmaWxlIHRvIGEgc21hbGxlciBvciB0aGUgc2FtZSBzaXplCj4g
Y2FsbHMgZjJmc190cnVuY2F0ZSgpIG9uIHRoZSBvcmlnaW5hbCBpbm9kZSwgd2hpY2ggY2FuJ3Qg
YmUgcm9sbGVkIGJhY2sgYnkKPiBhYm9ydGluZyB0aGUgYXRvbWljIHdyaXRlOgo+Cj4gMS4gSXQg
emVyb2VzIGFuZCBkaXJ0aWVzIHRoZSBwYXJ0aWFsIGxhc3QgYmxvY2sgdmlhIHRoZSBvcmlnaW5h
bCBpbm9kZSwKPiAgICB3aGlsZSB0aGUgZm9saW8gbWF5IGhvbGQgdW5jb21taXR0ZWQgZGF0YSBh
bmQgaGF2ZSBsb3N0IGl0cyBhdG9taWMgZmxhZwo+ICAgIGFmdGVyIGl0IHdhcyB3cml0dGVuIGJh
Y2sgdG8gdGhlIENPVyBpbm9kZSwgYW5kIGl0IGZyZWVzIGNvbW1pdHRlZAo+ICAgIGJsb2NrcyBi
ZXlvbmQgdGhlIG5ldyBzaXplOgo+Cj4gICAgd3JpdGUgMTAwMDAgYnl0ZXMgb2YgMHg0MSwgZnN5
bmMgICAgICAgY29tbWl0dGVkIGRhdGEKPiAgICBpb2N0bChGMkZTX0lPQ19TVEFSVF9BVE9NSUNf
V1JJVEUpCj4gICAgcHdyaXRlKDkwNCBieXRlcyBvZiAweDU1LCA0MDk2KSAgICAgICAgdW5jb21t
aXR0ZWQgZGF0YQo+ICAgIHN5bmNfZmlsZV9yYW5nZSgwLCAxNjM4NCwgV0FJVF9CRUZPUkUgfCBX
UklURSB8IFdBSVRfQUZURVIpCj4gICAgZnRydW5jYXRlKDUwMDApCj4gICAgc3luY19maWxlX3Jh
bmdlKDAsIDE2Mzg0LCBXQUlUX0JFRk9SRSB8IFdSSVRFIHwgV0FJVF9BRlRFUikKPiAgICBpb2N0
bChGMkZTX0lPQ19BQk9SVF9BVE9NSUNfV1JJVEUpCj4KPiAgICBBZnRlciB0aGUgYWJvcnQsIHRo
ZSBvcmlnaW5hbCBmaWxlIGhhcyA5MDQgYnl0ZXMgb2YgYWJvcnRlZCAweDU1LCBhbmQKPiAgICBv
bmUgNEtCIGJsb2NrIG9mIHplcm9lcywgdy8gNEtCIG9yIDE2S0IgYmxvY2tzLgo+Cj4gMi4gSW4g
YXRvbWljIHJlcGxhY2UgbW9kZSwgaV9zaXplIG9ubHkgY292ZXJzIHRoZSBuZXcgZGF0YSwgc28g
ZXZlbgo+ICAgIHRydW5jYXRpbmcgdG8gdGhlIGN1cnJlbnQgaV9zaXplIGZyZWVzIGNvbW1pdHRl
ZCBkYXRhOgo+Cj4gICAgd3JpdGUgNTEyS0IsIGZzeW5jICAgICAgICAgICAgICAgICAgICAgY29t
bWl0dGVkIGJsb2NrcyAwLi4xMjcKPiAgICBpb2N0bChGMkZTX0lPQ19TVEFSVF9BVE9NSUNfUkVQ
TEFDRSkgICBpX3NpemUgPSAwCj4gICAgcHdyaXRlKDAsIDEwMDAwMCkgICAgICAgICAgICAgICAg
ICAgICAgd3JpdHRlbiB0byBDT1cgaW5vZGUKPiAgICBmdHJ1bmNhdGUoMTAwMDAwKSAgICAgICAg
ICAgICAgICAgICAgICBmcmVlcyBjb21taXR0ZWQgYmxvY2tzIDI1Li4xMjcKPiAgICBpb2N0bChG
MkZTX0lPQ19BQk9SVF9BVE9NSUNfV1JJVEUpCj4KPiAgICBBZnRlciB0aGUgYWJvcnQsIDEwMyBv
ZiAxMjggYmxvY2tzIG9mIHRoZSBvcmlnaW5hbCBmaWxlIGFyZSB6ZXJvZXMsCj4gICAgdy8gNEtC
IGJsb2Nrcy4KPgo+IFNRTGl0ZSwgdGhlIG1ham9yIHVzZXIgb2YgYXRvbWljIHdyaXRlLCBuZXZl
ciBzaHJpbmtzIHRoZSBkYXRhYmFzZSBmaWxlCj4gaW4gYW4gYXRvbWljIHdyaXRlLCBpdCBvbmx5
IHNocmlua3MgaXQgYWZ0ZXIgY29tbWl0LiBTbyBsZXQncyByZXR1cm4KPiAtRU9QTk9UU1VQUCBm
b3Igc2hyaW5raW5nIGFuIGF0b21pYyBmaWxlLCBhcyBjb21taXQgMDZkZmU0YTdlYjY5ICgiZjJm
czoKPiBkaXNhbGxvdyBtbWFwIHdyaXRlIGFuZCBkYXRhLW1vZGlmeWluZyBmYWxsb2NhdGUgb24g
YXRvbWljIGZpbGVzIikgZG9lcwo+IGZvciBGQUxMT0NfRkxfUFVOQ0hfSE9MRSBhbmQgRkFMTE9D
X0ZMX0NPTExBUFNFX1JBTkdFLCBhbmQgc2tpcAo+IGYyZnNfdHJ1bmNhdGUoKSB3aGVuIHRydW5j
YXRpbmcgaXQgdG8gaXRzIGN1cnJlbnQgc2l6ZS4gRXh0ZW5kaW5nIGFuCj4gYXRvbWljIGZpbGUg
aXMgc3RpbGwgYWxsb3dlZC4gVGhlbiBmdHJ1bmNhdGUoKSByZXR1cm5zIC1FT1BOT1RTVVBQIGlu
IDEuLAo+IGFuZCB0aGUgb3JpZ2luYWwgZGF0YSBpcyBpbnRhY3QgaW4gYm90aCBjYXNlcy4KPgo+
IEZpeGVzOiAzZGIxZGUwZTU4MmMgKCJmMmZzOiBjaGFuZ2UgdGhlIGN1cnJlbnQgYXRvbWljIHdy
aXRlIHdheSIpCj4gRml4ZXM6IDQxZThmODVhNzVmYyAoImYyZnM6IGludHJvZHVjZSBGMkZTX0lP
Q19TVEFSVF9BVE9NSUNfUkVQTEFDRSIpCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBS
ZXZpZXdlZC1ieTogRGFlaG8gSmVvbmcgPGRhZWhvamVvbmdAZ29vZ2xlLmNvbT4KPiBTaWduZWQt
b2ZmLWJ5OiBDaGFvIFl1IDxjaGFvQGtlcm5lbC5vcmc+Cj4gLS0tCj4gdjI6Cj4gLSBhZGQgUlZC
IHRhZyBvZiBEYWVoby4KPiAgZnMvZjJmcy9maWxlLmMgfCAxNSArKysrKysrKysrKysrKy0KPiAg
MSBmaWxlIGNoYW5nZWQsIDE0IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPgo+IGRpZmYg
LS1naXQgYS9mcy9mMmZzL2ZpbGUuYyBiL2ZzL2YyZnMvZmlsZS5jCj4gaW5kZXggNWFkNzcyYTQx
ZjliLi5mY2YzMjZlM2QxOWIgMTAwNjQ0Cj4gLS0tIGEvZnMvZjJmcy9maWxlLmMKPiArKysgYi9m
cy9mMmZzL2ZpbGUuYwo+IEBAIC0xMjc5LDYgKzEyNzksMTQgQEAgaW50IGYyZnNfc2V0YXR0cihj
b25zdCBzdHJ1Y3QgbW50X2lkbWFwICppZG1hcCwgc3RydWN0IGRlbnRyeSAqZGVudHJ5LAo+ICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgRjJGU19CTEtfVE9fQllURVMoc2JpLCBDQVBf
QkxLU19QRVJfU0VDKHNiaSkpKSkKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHJl
dHVybiAtRUlOVkFMOwo+ICAgICAgICAgICAgICAgICB9Cj4gKwo+ICsgICAgICAgICAgICAgICAv
Kgo+ICsgICAgICAgICAgICAgICAgKiBTaHJpbmtpbmcgYW4gYXRvbWljIGZpbGUgd291bGQgY2hh
bmdlIHRoZSBvcmlnaW5hbCBpbm9kZSwKPiArICAgICAgICAgICAgICAgICogd2hpY2ggY2FuJ3Qg
YmUgcm9sbGVkIGJhY2sgYnkgYWJvcnQsIGFzIGZvciBmYWxsb2NhdGUoKS4KPiArICAgICAgICAg
ICAgICAgICovCj4gKyAgICAgICAgICAgICAgIGlmIChmMmZzX2lzX2F0b21pY19maWxlKGlub2Rl
KSAmJgo+ICsgICAgICAgICAgICAgICAgICAgYXR0ci0+aWFfc2l6ZSA8IGlfc2l6ZV9yZWFkKGlu
b2RlKSkKPiArICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4gLUVPUE5PVFNVUFA7Cj4gICAg
ICAgICB9Cj4KPiAgICAgICAgIGlmIChpc19xdW90YV9tb2RpZmljYXRpb24oaWRtYXAsIGlub2Rl
LCBhdHRyKSkgewo+IEBAIC0xMzM4LDcgKzEzNDYsMTIgQEAgaW50IGYyZnNfc2V0YXR0cihjb25z
dCBzdHJ1Y3QgbW50X2lkbWFwICppZG1hcCwgc3RydWN0IGRlbnRyeSAqZGVudHJ5LAo+ICAgICAg
ICAgICAgICAgICB9Cj4gICAgICAgICAgICAgICAgIHRydW5jYXRlX3NldHNpemUoaW5vZGUsIGF0
dHItPmlhX3NpemUpOwo+Cj4gLSAgICAgICAgICAgICAgIGlmIChhdHRyLT5pYV9zaXplIDw9IG9s
ZF9zaXplKQo+ICsgICAgICAgICAgICAgICAvKgo+ICsgICAgICAgICAgICAgICAgKiBOb3RoaW5n
IHRvIHRydW5jYXRlIGZvciBhbiBhdG9taWMgZmlsZSB3LyB0aGUgc2FtZSBzaXplLCBhbmQKPiAr
ICAgICAgICAgICAgICAgICogZjJmc190cnVuY2F0ZSgpIHdvdWxkIGNoYW5nZSB0aGUgb3JpZ2lu
YWwgaW5vZGUuCj4gKyAgICAgICAgICAgICAgICAqLwo+ICsgICAgICAgICAgICAgICBpZiAoYXR0
ci0+aWFfc2l6ZSA8IG9sZF9zaXplIHx8Cj4gKyAgICAgICAgICAgICAgICAgICAoYXR0ci0+aWFf
c2l6ZSA9PSBvbGRfc2l6ZSAmJiAhZjJmc19pc19hdG9taWNfZmlsZShpbm9kZSkpKQo+ICAgICAg
ICAgICAgICAgICAgICAgICAgIGVyciA9IGYyZnNfdHJ1bmNhdGUoaW5vZGUpOwo+ICAgICAgICAg
ICAgICAgICAvKgo+ICAgICAgICAgICAgICAgICAgKiBkbyBub3QgdHJpbSBhbGwgYmxvY2tzIGFm
dGVyIGlfc2l6ZSBpZiB0YXJnZXQgc2l6ZSBpcwo+IC0tCj4gMi40OS4wCj4KPgoKSGkgQ2hhbywK
CmRldi10ZXN0IGhhcyAiZjJmczogZGlzYWxsb3cgc2l6ZS1jaGFuZ2luZyB0cnVuY2F0aW9uIG9u
IGF0b21pYyBmaWxlcyIKKGFiOTVkNDljODE4OCkgbm93LCB3aGljaCByZWplY3RzIGFueSBBVFRS
X1NJWkUgb24gYW4gYXRvbWljIGZpbGUgaW4KZjJmc19zZXRhdHRyKCk6CgpJdCBjb21lcyBiZWZv
cmUgdGhpcyBjaGVjaywgc28gb24gZGV2LXRlc3QgbmVpdGhlciBodW5rIG9mIHRoaXMgcGF0Y2gK
Y2FuIGJlIHJlYWNoZWQsIGFuZCBleHRlbmRpbmcgaXMgcmVqZWN0ZWQgYXMgd2VsbC4KCllvdSBt
ZW50aW9uZWQgdGhhdCBTUUxpdGUgZXh0ZW5kcyB0aGUgZmlsZSB2aWEgdHJ1bmNhdGUgZHVyaW5n
IHRoZQpjb21taXQgcGhhc2UuIElmIHNvLCBhYjk1ZDQ5YzgxODggYnJlYWtzIGl0IGFuZCBzaG91
bGQgYmUgcmVwbGFjZWQgYnkKdGhpcyBwYXRjaC4gSWYgbm90LCB0aGlzIHBhdGNoIGlzIG5vdCBu
ZWVkZWQuIFdoaWNoIG9uZSBzaG91bGQgd2Uga2VlcD8KClRoYW5rcywKCj4KPiBfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IExpbnV4LWYyZnMtZGV2ZWwg
bWFpbGluZyBsaXN0Cj4gTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQKPiBo
dHRwczovL2xpc3RzLnNvdXJjZWZvcmdlLm5ldC9saXN0cy9saXN0aW5mby9saW51eC1mMmZzLWRl
dmVsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGlu
dXgtZjJmcy1kZXZlbCBtYWlsaW5nIGxpc3QKTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vm
b3JnZS5uZXQKaHR0cHM6Ly9saXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGlu
dXgtZjJmcy1kZXZlbAo=
