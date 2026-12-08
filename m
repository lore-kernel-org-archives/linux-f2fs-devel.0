Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6079606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dwsaKO8X;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LAwxrCSP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=k4EdQ4Am;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWRW/KQo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=4oE4BqT1Cn2roLRZrNGMjIsC7A+IlDyAbWP2n5J4i1c=; b=dwsaKO8XUuhsdGkdf75o1Y/ltj
	m4FeNYHWTE2YnEKBCQD1NM1j3B7+WIkMN8j7G2YF5+EiU//x+s4qwJXkc64/D/XVUPDgdMg3pY+CO
	+hBInZs4mkcvpNW7uLnUlE/yyy2DKvj0bvbeILT7qtAY+SZZgTh8Yv3Y4R8bvCX7dzlk=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xalQO-000000001DP-0ZYL;
	Tue, 08 Dec 2026 02:59:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <niuzhiguo84@gmail.com>) id 1xalQ5-000000001D9-0Ns8
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 02:59:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Cc:To:
 Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=y1VrnMdvFsBgtqAYPzI4WxtnY56ckstOblp06d9xcWU=; b=LAwxrCSPvkMddoDB6WJ2R47IwA
 /5SAjv+/Xn3cDb2yVwHWLu/6gnY90NZgqhVL2ZCh/OufukA7Fn+E/DboCtg99cO/1oi3shY/xMyKj
 mPCIRUoUUZdDDk6NfmR5ixnav6GrWljW031a5M+yZelYENREWUeGsfLVU7mRUqT9MDxs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From
 :In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=y1VrnMdvFsBgtqAYPzI4WxtnY56ckstOblp06d9xcWU=; b=k4EdQ4AmKnu6FnIQabvAwhcm/f
 ZJ9P38oZ+94BpCk7Q/frUKyAKVfBRkdwuZThDQzdb05HWnWy1G24n+J9C644QmqCD417fRnzvAwwG
 6lPBzm3ixgXig1XmFA0q/6Z9bijBqefIVHgFVHKtF16eAYu6ZZ7Z5+RQoVX6QrI3Tccs=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xalQ4-000000004hC-2PJD
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 02:59:09 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb72b6e1b2so3078725e9.2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 18:59:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698742; cv=none;
 d=google.com; s=arc-20260327;
 b=FzmEAsQF7ab/hRq/kVtHl4cXXBCBk4HE3PdxNf0Yd5wsn6F3RoAZEkDMYot9pxHdmp
 XBVu/Wv/Lq3bIcNAqKZhJjqmjbZWCAl+moa1VPQ7rLJ8Tqv3JNLWqhTXqnkl+2AZPilF
 nah3VeZiwr5i+uATtj3SFU86kMEDzNRT5OpdTkHXlgtIqk9Kq/+jOB2jj5z7nhWWQkq9
 ynI02yFIuU+SlRNgubXrzIkbbNNT8lgXnAnIQvhymLJfJGo30GA6P6iHCLr0UbDnpTSC
 PTRvhOdepc+eKd7hId/R6JwqPz51EcQb23STL4spSxm+zsgaWgvCsya4RbizbyxTCYQZ
 +Urg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=y1VrnMdvFsBgtqAYPzI4WxtnY56ckstOblp06d9xcWU=;
 fh=LBY3BLk2dVRNYPkewMpK7lc4uHS6lLSX0PAESdhmEoo=;
 b=YiwIuvW8y8/tsKzmFVQxtxSEMNjZKdfWv1KS+QAwX42V31/2i9KqGjQWwCTew4aBN0
 udvmm3mCna8mmTNVDbqx6Uz+9V07M9u5oyC0pG32tXiZ3nIgTRIsxvYjlOj9iHlKFJGr
 YS8+ADvtLOaGkIU9//Zff5xMIlgEqcF+63LP6jeUyzSsjVi2z4wTCmczwBIkAW3T0aRO
 Eccfo/GENtRRrwYoZ1Qpa4LeUgXh5gXt0Kzk9F89NWvt9dJueMID+jSTD915CkL3DOAk
 /N2TFzFySKb1EPbuiwOpnXWqwBUf7r8jQUTlo0m5BzEbV31wN2PmsWr7I1KsKoMTEvml
 rV/g==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796698742; x=1797303542; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=y1VrnMdvFsBgtqAYPzI4WxtnY56ckstOblp06d9xcWU=;
 b=dWRW/KQoaE3ecaVmKEsvHfwQ7guf8d2w+0Rni6VmM/KClQJXax1KxxUBgkRHDlzVq3
 Q95P3atTJsP0K2iq0S/t7vn9v7IT27hHNuK+Zq24yxkQmN3RAZEG++U2tSLjuYIFg44j
 BzDROGoZMWDAVADRYerNequEqQFRf/jKJ+5CFWlDiG3FSIssWI6maOCdrmbS5EvBVaxP
 1aWo71uHgvwnfKMacEoU34x4/J/+EHt9qLXehP5/ZOINOLkmrj1r27wpHXgb2RUmeoWh
 f3lYOqiRWMLtzDaBoCq6ZUzJiLzs0CV5qvf834RWQ1GYv61IrILbpNbV1u6QkT5xW7KR
 /oRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796698742; x=1797303542;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y1VrnMdvFsBgtqAYPzI4WxtnY56ckstOblp06d9xcWU=;
 b=savRHYRo8G//SWxcTXO69D6FtdjbwkmXgmmFmbdFpKz4FSQIe/MTQk0Pn0vQ9BalSX
 XmtKBMlI/bKwCVc6ceE6Z9yoy1++h/4EoQimKKi/mVzrKXCYQlmT/TtulZWvnEFRv+sa
 gioWOvhpF1pFTrbXHBCEVGrReraKPBg1lLJXvxWsBLT6yQmC7VfahlEnCV9La9jT0B8k
 36Q5RvqLhOsmE1ac6BFX1hs/Ic6BXEV9ulhlfyvtc+m9y4hCN4mjU1drYAUQchhL2to1
 mvHj7g4Wf4qiK6Tk16std/logOOYHANPz/nG/7zWD5FILQUB/DyUBRBWL2oPVtn/qZK6
 KgqA==
X-Forwarded-Encrypted: i=1;
 AL+hErHBPujyqzXNbi6U4YcIYCanyvpQAoU0Ix90Vx5Vu5zJ8l5JjcZiVjnOnqX5nQC6zw2yOUK3jDkjEg5BOgYUJzrw@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGUSpzQzizRugGB5IX9Z3pMFRNNipXlIw8g7dcyr6MUMXtmokOt
 9CONiNqriaGoV5k8T2h/u8dzOB48lsbnJBfrNaZo6pMk3uqG25IKsoS/7C8C9QM7fvNoj/ASpXm
 udyMQElxGcUcWzO3CB/uWBfmBuzJo9oFHaUfU
X-Gm-Gg: AZFdTZdESbAt+1/HSgchMQtzI32N99GDpOQConmD5H9lj7vmLzgfPPE+LbvsJSGKiA7
 jg8RIudzhqNCrxSseU1l9J74NLcRV6HNZo2wZ7ouIDf8W4MPFltvUMOWarFxDYVLM45PF8IosEZ
 HF83hz+X14oQOtkve9tou+SN1SkbTeTnvmFTdfsKEgJKl6hSskpkFQRvK6mq+r1n7v250xHp/GA
 XKN4PJ+/jDYf1X8aTYN5ycgQK0SXIQJKh+kvzgjd8J309TVLlf1Vfkh2qNWDp6vfkD5ASbUQ3B4
 EaK+RYIdUZOFd+82ayeDp8bvNlJw2QMo/mnsdM7igbW2XRU4EpTwnjlR1OvIU3IFegNk/u5/8VB
 Uo2ST4nfEyLe7twrfHzj9ICXLXDXBO3X/IXhsgw==
X-Received: by 2002:a05:6000:4b03:b0:4a6:9f2f:4151 with SMTP id
 ffacd0b85a97d-4d422573c54mr19391973f8f.0.1796698741966; Mon, 07 Dec 2026
 18:59:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207111801.3397360-6-chao@kernel.org>
 <20261207111801.3397360-8-chao@kernel.org>
In-Reply-To: <20261207111801.3397360-8-chao@kernel.org>
From: Zhiguo Niu <niuzhiguo84@gmail.com>
Date: Tue, 8 Dec 2026 10:58:25 +0800
X-Gm-Features: Aa3M54q6b2NAywoIT30dtQxPAfyeaQNddOhc6qsj-OQrtGdGjEXd2n8-T2ASITo
Message-ID: <CAHJ8P3LZJZMXhH9g=h3ekeNRZnFeN5PEYo+qnqSSj_JK2mFMYQ@mail.gmail.com>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xalQ4-000000004hC-2PJD
Subject: Re: [f2fs-dev] [PATCH 3/5] f2fs: fix to avoid zeroing post-EOF data
 of atomic file via original inode
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Q2hhbyBZdSB2aWEgTGludXgtZjJmcy1kZXZlbCA8bGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3Vy
Y2Vmb3JnZS5uZXQ+CuS6jjIwMjblubQxMuaciDfml6XlkajkuIAgMTk6MjTlhpnpgZPvvJoKPgo+
IEZyb206IENoYW8gWXUgPGNoYW9Aa2VybmVsLm9yZz4KPgo+IGZ0cnVuY2F0ZSgpLCBmYWxsb2Nh
dGUoKSB3LyBtb2RlIDAgYW5kIHdyaXRlIHBhc3QgRU9GIGNhbiBleHRlbmQgaV9zaXplCj4gb2Yg
YW4gYXRvbWljIGZpbGUsIHRoZW4gZjJmc196ZXJvX3Bvc3RfZW9mX3BhZ2UoKSB6ZXJvZXMgcG9z
dC1FT0YgZGF0YQo+IG9mIHRoZSBsYXN0IGJsb2NrIGFuZCB3cml0ZXMgaXQgYmFjayB2aWEgdGhl
IG9yaWdpbmFsIGlub2RlLCBob3dldmVyOgo+Cj4gLSBvbmNlIHRoZSBsYXN0IGJsb2NrIHdhcyB3
cml0dGVuIGJhY2sgdG8gY293X2lub2RlLCBpdCBsb3NlcyBpdHMgYXRvbWljCj4gZmxhZywgc28g
aXRzIHVuY29tbWl0dGVkIGRhdGEgaXMgd3JpdHRlbiB0byB0aGUgb3JpZ2luYWwgaW5vZGUsIHdo
aWNoCj4gY2FuJ3QgYmUgcm9sbGVkIGJhY2sgYnkgYWJvcnRpbmcgdGhlIGF0b21pYyB3cml0ZS4K
PiAtIGZpbGxfemVybygpIHJlc2VydmVzIGJsb2NrIGZvciB0aGUgb3JpZ2luYWwgaW5vZGUgb3V0
c2lkZSB0aGUgYXRvbWljCj4gd3JpdGUuCj4KPiBlLmcuCj4gMS4gY3JlYXRlIGEgNDA4MC1ieXRl
IGZpbGUgdy8gMHg0MTsgZnN5bmMKPiAyLiBpb2N0bChGMkZTX0lPQ19TVEFSVF9BVE9NSUNfV1JJ
VEUpCj4gMy4gcHdyaXRlIDE2IGJ5dGVzIG9mIDB4NDIgYXQgb2Zmc2V0IDAKPiA0LiBzeW5jX2Zp
bGVfcmFuZ2UoKSB3cml0ZXMgdGhlIGJsb2NrIGJhY2sgdG8gY293X2lub2RlCj4gNS4gZnRydW5j
YXRlKGZkLCA4MTkyKSwgZmFsbG9jYXRlKGZkLCAwLCA0MDk2LCA0MDk2KSwgb3IgcHdyaXRlIHBh
c3QgRU9GCj4gNi4gaW9jdGwoRjJGU19JT0NfQUJPUlRfQVRPTUlDX1dSSVRFKQo+IDcuIFswLCAx
Nikgb2YgdGhlIG9yaWdpbmFsIGZpbGUgaXMgMHg0Mgo+Cj4gU1FMaXRlIG1heSBoaXQgdGhpcyB3
LyAxNktCIGJsb2NrczogaXRzIGZpbGUgc2l6ZSBpcyBhbGlnbmVkIHRvIGl0cyA0S0IKPiBwYWdl
IHNpemUsIG5vdCB0byB0aGUgYmxvY2sgc2l6ZSwgc28gYXBwZW5kaW5nIGEgcGFnZSBpbiB0aGUg
YXRvbWljCj4gd3JpdGUgemVyb2VzIHRoZSBwYXJ0aWFsIGxhc3QgYmxvY2sgdmlhIHRoZSB3cml0
ZSBwYXRoLgo+Cj4gQXRvbWljIGRhdGEgd2lsbCBiZSBjb21taXR0ZWQgZnJvbSBjb3dfaW5vZGUs
IHNvIGxldCdzIHNraXAgemVyb2luZwo+IHBvc3QtRU9GIGRhdGEgdmlhIHRoZSBvcmlnaW5hbCBp
bm9kZSBmb3IgYXRvbWljIGZpbGUgaW4KPiBmMmZzX3plcm9fcG9zdF9lb2ZfcGFnZSgpLgo+Cj4g
Q2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBGaXhlczogNWVjZWQ4N2I3ZDE5ICgiZjJmczog
Zml4IHRvIHplcm8gcG9zdC1FT0YgZGF0YSB3aGVuIGV4dGVuZGluZyBmaWxlIHNpemUiKQo+IEZp
eGVzOiBmZGEwYzBkY2VmYzIgKCJmMmZzOiBkbyBmMmZzX3plcm9fcG9zdF9lb2ZfcGFnZSBmb3Ig
YWxsIHRoZSB0aW1lIikKPiBTaWduZWQtb2ZmLWJ5OiBDaGFvIFl1IDxjaGFvQGtlcm5lbC5vcmc+
CgpSZXZpZXdlZC1ieTogWmhpZ3VvIE5pdSA8emhpZ3VvLm5pdUB1bmlzb2MuY29tPgp0aGFua3Mh
Cgo+IC0tLQo+ICBmcy9mMmZzL2ZpbGUuYyB8IDcgKysrKysrLQo+ICAxIGZpbGUgY2hhbmdlZCwg
NiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZnMvZjJmcy9m
aWxlLmMgYi9mcy9mMmZzL2ZpbGUuYwo+IGluZGV4IGIxNWI1NTZmNGE0MC4uMzc2NTc2YzFkMjgz
IDEwMDY0NAo+IC0tLSBhL2ZzL2YyZnMvZmlsZS5jCj4gKysrIGIvZnMvZjJmcy9maWxlLmMKPiBA
QCAtODYsNyArODYsMTIgQEAgc3RhdGljIGludCBmMmZzX3plcm9fcG9zdF9lb2ZfcGFnZShzdHJ1
Y3QgaW5vZGUgKmlub2RlLAo+ICAgICAgICAgaWYgKGxvY2spCj4gICAgICAgICAgICAgICAgIGZp
bGVtYXBfaW52YWxpZGF0ZV91bmxvY2soaW5vZGUtPmlfbWFwcGluZyk7Cj4KPiAtICAgICAgIGlm
ICghd3JpdGViYWNrKQo+ICsgICAgICAgLyoKPiArICAgICAgICAqIERvbid0IHplcm8gcG9zdC1F
T0YgZGF0YSBvZiBhdG9taWMgZmlsZSB2aWEgdGhlIG9yaWdpbmFsIGlub2RlLCBpdHMKPiArICAg
ICAgICAqIGxhc3QgYmxvY2sgbWF5IGhvbGQgdW5jb21taXR0ZWQgZGF0YSwgYW5kIGF0b21pYyBk
YXRhIHdpbGwgYmUKPiArICAgICAgICAqIGNvbW1pdHRlZCBmcm9tIGNvd19pbm9kZS4KPiArICAg
ICAgICAqLwo+ICsgICAgICAgaWYgKCF3cml0ZWJhY2sgfHwgZjJmc19pc19hdG9taWNfZmlsZShp
bm9kZSkpCj4gICAgICAgICAgICAgICAgIHJldHVybiAwOwo+Cj4gICAgICAgICByZXR1cm4gZG9f
emVyb19wb3N0X2VvZl9wYWdlKGlub2RlLCBuZXdfc2l6ZSk7Cj4gLS0KPiAyLjQ5LjAKPgo+Cj4K
PiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IExpbnV4
LWYyZnMtZGV2ZWwgbWFpbGluZyBsaXN0Cj4gTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vm
b3JnZS5uZXQKPiBodHRwczovL2xpc3RzLnNvdXJjZWZvcmdlLm5ldC9saXN0cy9saXN0aW5mby9s
aW51eC1mMmZzLWRldmVsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KTGludXgtZjJmcy1kZXZlbCBtYWlsaW5nIGxpc3QKTGludXgtZjJmcy1kZXZlbEBs
aXN0cy5zb3VyY2Vmb3JnZS5uZXQKaHR0cHM6Ly9saXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMv
bGlzdGluZm8vbGludXgtZjJmcy1kZXZlbAo=
