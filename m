Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B7A606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MsydNn33;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=m0G/QQJR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=J4ggp1HO;
	dkim=neutral header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qHPWZejs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fED5ibyED0f/QJX1Gq2k3jFmcaqoiIpQ1VrmGoh6K+0=; b=MsydNn33YMJsMe
	Rloo0as+iWjnmi8Y6diCepBKJ8yJ5BTTYEgIFFVqaJptrjhsb1svzJ5/xXiRJiQ9H75kMNioq8YcC
	hhv9v3vudpkaNiSo3wuJ04CjT80cd5tjpcqyaQbH2SEpP+Y65nM5+PqN+Za0nmO2El5GJpETotrJ5
	Vjg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xeoV5-000000003G4-1KhI;
	Sat, 19 Dec 2026 07:05:03 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <xiubo.li@clyso.com>) id 1xeoV3-000000003FN-0xIk
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 07:05:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=; b=m0G/QQJR8ZxOaZQPXI4c72TQ0z
 0nJ29YAxbWJ068Kaj1aDsMfR9FcEB2mEHItVilWyT5eb05XIrf/l2aydtDm10Orhx5e7/nLIIi64o
 tcmt8TgoKIuV8rDRSQx6CSvru/HTxfFRRvTJj98PLIIyPLOnQr6f3n4ROWyOXlJDS7F0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
 Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=; b=J4ggp1HOVbWCNoPjr2Csru2Sqe
 uKJRikOBKVvEY5Wi6sVYmKE8rvQzhQvY3nNbq9nLjI6JAHydJv6YSaQTI3nuMGhRWWNYs5CPwl7DS
 Yk5oClo7l1oIWtKMJuFA/0Z6CybHicLvtd9k0hrCuh3goIULPRNXaEnoct3RKhkcQYug=;
Received: from mail-ej1-f53.google.com ([209.85.218.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeoV0-000000004fJ-0Wqp
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 07:05:01 +0000
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c566b9e2899so467973166b.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 23:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=clyso.com; s=google; t=1797663891; x=1798268691; darn=lists.sourceforge.net; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
 b=qHPWZejsCmnVyQKNb+P5MrHR1cCTyNgNZxQcRZ9UFahO6IqemM8VRC+azv3wRf0v1Z
 VCqScwdCQVWscsboL59SeV79NMBFKBGRXhqAJ+5PId/t5Kstf2x7rgsvW81vj5X4J82Q
 jF8tCzW/wkzpZu8MsoEZDe1s+P/QT/LkNAYaw+ezXJ8PJ8I5pWYcSN/bUUCpKTjv68qJ
 5HFq5yGTSkWvB+zj4f6FdeTiNCIk7RZf0fElhv6wX+jSEPVml3fVl1+1z9PuYO1hiXS4
 eHzE0j+hT0CDTzRCt1WkimyaFVP1z7bhFKmcYEp2myPm65jFHWLQuWZCxO+ewLsn6KMR
 DbdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797663891; x=1798268691;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
 b=It20HnNvjETfpXcTlN18PPi79OgZMs7sHCh3OHh08gQBpH/4MJ3PJ9NezGEG9cA7JB
 s30cp7/QpaZT2YYYyFt6GICvykyS2AAmje0xbNYevHcNfsiBm/aXMSscDZuYa/foj04j
 ETDAlqr5IEOtelvzlkPTT+WS9bj1iGM4Pm5WDnK/ATwx27RbETZQYCo1+YA9Pqo5XKhr
 cWt2fykKMpimlg0GjWdGRWqCH0StINyscVr0VuVTD+CmSWMU9EB9xwKAmpucgZTz2/0B
 OiAjhCLiBG2i0MLg1jhWVIdj/VX1wgta6uxyfyWfBBgoRIv5PdsGt94r4dP6lZ96gWjq
 ue9g==
X-Forwarded-Encrypted: i=1;
 AL+hErHI7qUCzLjZ2y4Pl4IVKtT00E4G3nkZygGG2J1XcP79FhZI1Cmn9NyetdEN/two0qtnFG+qkWK14DLiSsLwg6Np@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHZs8QtyhGGb7HziGRuGsvmqN3Zb5CxS+Yf8XLtBS8exiuLJdGq
 L/DCrozdRTQC+OshM/qz5O2ubzi9N6wVbTWSjQ9N+23p4wNrsxkh4xoyMOIG9IrK6L9B2tQuiVG
 lNE8+4xVsqw==
X-Gm-Gg: AZFdTZeHg44Vt9WTRGXrTj23g0DFb3sndsS1IVnuS0iyZLLUi+LZWNGgjQ4AvCRceyM
 7isOWIAQ6dskJ0xvvTRrx4E6exIqKGJY7+Q1WymLpdYrBcVBsB9qutQ5PqUoJisE/VPs0FQOgKv
 bRDXEiz210zH+S13sWBvsWpAwnG4i9J/0HUEn7/NGCGQi8Jh7FXnJmOSWgNijUVT1kA/pfIAnKk
 ahIRnWu2yhzliW3fqiZbNtjCCX9eISKJNUG21dJR8v9zty2KCmLfJm83lcKppIabTz5ksKnouwe
 5X/XSDJYbo/3VHNUCeXYz/0ISGcjgMQLs+S0wsVe2PKpUw+8jghAI4Z7L8w27k72fVxfUoxPFgG
 7F7naJg82q+B7o4pe6ZghOv7g5PsY+nogoFd0AgGvLlk/bZU8vzCCNAF6ljkfWqp7T5172SpjFv
 tU7eR3Jq56wXy7YB9vQre8ooBnzBoZIeQkW0enVxaP3X0f7ZHDpsgYMGwi+UwBx0eFYCXWT+EKO
 Nr9mxwpB0uOpz+RSp5Wk8RtegWJ10mPXKw36Rcm+Qz3fRcJ+U2Y8VXTzzo80snxFxc24O7IOpG6
 9B1OR3IIa7lhNz6Wanl0dCoznPs5dyvZNsOTSyGDfBxVnON6ulK7zEA3jrLiE+cZA8bK+n64gvW
 zVzFB5AhzDaEs/cPXV+Pri7i1/MtAZM8wQgjinE13Rs2pyoi+op3RJWO06S4fG7Nl41fNGxqVuL
 G0V7XnYZU=
X-Received: by 2002:a05:600c:621b:b0:4bd:92a2:7456 with SMTP id
 5b1f17b1804b1-4bdb28d1e20mr7846245e9.32.1797662355023; 
 Fri, 18 Dec 2026 22:39:15 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce?
 ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a51aadasm5217975ad.57.2026.12.18.22.39.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 22:39:14 -0800 (PST)
Message-ID: <5b0403a9-66a5-4b9c-8d87-3b2b2b69d12e@clyso.com>
Date: Sat, 19 Dec 2026 07:39:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Chao Yu <chao@kernel.org>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
References: <20261218120533.2866891-3-chao@kernel.org>
Content-Language: en-US
In-Reply-To: <20261218120533.2866891-3-chao@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeoV0-000000004fJ-0Wqp
Subject: Re: [f2fs-dev] [PATCH 1/2] ceph: return -EPERM on inconsistent
 encryption context in ceph_atomic_open()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Xiubo Li via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Xiubo Li <xiubo.li@clyso.com>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 Jaegeuk Kim <jaegeuk@kernel.org>, ceph-devel@vger.kernel.org,
 linux-ext4@vger.kernel.org
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQ2hhbwoKT24gRnJpLCBEZWMgMTgsIDIwMjYgYXQgMTI6MDU6MzRQTSArMDAwMCwgQ2hhbyBZ
dSB3cm90ZToKCiA+IEluIGNlcGhfYXRvbWljX29wZW4oKSwgd2hlbiBmc2NyeXB0X2hhc19wZXJt
aXR0ZWRfY29udGV4dCgpIGZhaWxzLCBlcnIgaXMKID4gc3RpbGwgMCwgc28ganVtcGluZyB0byBv
dXRfcmVxIHJldHVybnMgMCB3aXRob3V0IGNhbGxpbmcgZmluaXNoX29wZW4oKSBvcgogPiBmaW5p
c2hfbm9fb3BlbigpLsKgIFRoaXMgdHJpZ2dlcnMgdGhlIFZGUyB3YXJuaW5nCiA+ICItPmF0b21p
Y19vcGVuKCkgbGVmdCBmaWxlLT5mX3BhdGguZGVudHJ5IHVuc2V0ISIgYW5kIHJldHVybnMgLUVJ
TyAKaW5zdGVhZAogPiBvZiAtRVBFUk0uCgpSZXByb2R1Y2VkIG9uIGNlcGgtY2xpZW50IHRlc3Rp
bmcgKDUyMTE3ZDE3NmUzOSwgNy40LjAtcmMyLCBLQVNBTikgd2l0aAphIHZzdGFydCBjbHVzdGVy
LsKgIFRoZSBjaGlsZCBvZiBhbiBlbmNyeXB0ZWQgZGlyZWN0b3J5IGdvdCBhIGRpZmZlcmVudApj
ZXBoLmZzY3J5cHQuYXV0aCB0aHJvdWdoIGxpYmNlcGhmcyAoYW5vdGhlciBtYXN0ZXIga2V5IGlk
ZW50aWZpZXIsIGFuCmVtcHR5IG9uZSwgYSAxLWJ5dGUgb25lLCBvciBhbiB1bmtub3duIGNmYV92
ZXJzaW9uKSwgdGhlbiBhbiB1bmNhY2hlZApvcGVuKCkgZnJvbSB0aGUga2VybmVsIGNsaWVudC7C
oCBUaGUgc2FtZSBoYXBwZW5zIHdpdGggLUVOT01FTSBpbmplY3RlZAooZmFpbHNsYWIpIGludG8g
ZnNjcnlwdF9nZXRfZW5jcnlwdGlvbl9pbmZvKCkgb2YgdGhlIGNoaWxkLgoKV2l0aG91dCB0aGUg
cGF0Y2gsIGV2ZXJ5IG9uZSBvZiB0aGVzZSBnaXZlczoKCiDCoCBjZXBoOiBbLi4uXTogSW5jb25z
aXN0ZW50IGVuY3J5cHRpb24gY29udGV4dCAocGFyZW50IC4uLiBjaGlsZCAuLi4pCiDCoCBjZXBo
OiAtPmF0b21pY19vcGVuKCkgbGVmdCBmaWxlLT5mX3BhdGguZGVudHJ5IHVuc2V0IQogwqAgV0FS
TklORzogZnMvbmFtZWkuYzo0Mzk5IGF0IGF0b21pY19vcGVuKzB4MzJjLzB4NTEwCgphbmQgb3Bl
bigpIGZhaWxzIHdpdGggRUlPLsKgIFRoZSBmc2NyeXB0LmF1dGggY2FzZXMgZmFpbCBsaWtlIHRo
aXMgZm9yCmJvdGggYSByZWd1bGFyIGZpbGUgYW5kIGEgZGlyZWN0b3J5LgoKV2l0aCB0aGUgcGF0
Y2gsIG9wZW4oKSBmYWlscyB3aXRoIEVQRVJNIGFuZCB0aGVyZSBpcyBubyBXQVJOSU5HLiBUaGVy
ZQp3YXMgbm8gS0FTQU4gcmVwb3J0IGluIGFueSBydW4uCi4KClRlc3RlZC1ieTogWGl1Ym8gTGkg
PHhpdWJvLmxpQGNseXNvLmNvbT4KUmV2aWV3ZWQtYnk6IFhpdWJvIExpIDx4aXViby5saUBjbHlz
by5jb20+CgpUaGFua3MsCi0gWGl1Ym8KCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KTGludXgtZjJmcy1kZXZlbCBtYWlsaW5nIGxpc3QKTGludXgtZjJm
cy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQKaHR0cHM6Ly9saXN0cy5zb3VyY2Vmb3JnZS5u
ZXQvbGlzdHMvbGlzdGluZm8vbGludXgtZjJmcy1kZXZlbAo=
